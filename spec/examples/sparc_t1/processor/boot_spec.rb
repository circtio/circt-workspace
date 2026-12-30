# frozen_string_literal: true

require 'spec_helper'
require_relative 'parity'

RSpec.describe 'OpenSPARC T1 isolated core boot', :slow, timeout: 600 do
  include SparcT1::ProcessorParity

  # Observe Sun's writeback stage directly, independently of the extra
  # ports on the import. Apply the fast vector as a simulator force on the
  # original, the same way Sun's diagnostics set tlu_rstvaddr_base.
  let(:original_probes) do
    <<~VERILOG
      initial if ($test$plusargs("fast")) force dut.tlu.tdp.tlu_rstvaddr_base=34'h10;
      reg valid;
      always @(posedge dut.ifu.fcl.clk)
        valid <= dut.ifu.fcl.inst_vld_m && !dut.ifu.fcl.kill_thread_m &&
                 !(dut.ifu.fcl.exu_ifu_ecc_ce_m && dut.ifu.fcl.inst_vld_m && !dut.ifu.fcl.trap_m);
      wire [1:0] strand = dut.ifu.fcl.sas_thrid_w;
      wire [47:0] pc = dut.ifu.fdp.pc_w[47:0];
    VERILOG
  end

  let(:generated_ports) do
    <<~VERILOG
      .phase_10ps(phase), .fast_boot(fast),
      .retire_pc(pc), .retire_pa(physical_pc), .retire_valid(valid), .retire_strand(strand),
    VERILOG
  end

  def bench(generated:)
    <<~VERILOG
      reg clk=0, phase=0, async_l=1, sync_l=1, ready=0, observe=0;
      reg fast, red, check_line=0;
      wire [4:0] target = fast ? 5'h01 : 5'h10;
      wire [39:0] base = fast ? 40'h40020 : 40'hfff0000020;
      reg [4:0] grant=0, prev_req=0;
      reg [144:0] packet=0;
      wire [4:0] req;
      wire [123:0] data;
      wire atomic;
      wire [39:0] physical_pc;
      #{generated ? 'wire valid; wire [1:0] strand; wire [47:0] pc;' : original_probes}
      // The reset handler executes with translation disabled.
      #{'assign physical_pc = pc[39:0];' unless generated}
      sparc dut(
        #{generated_ports if generated}
        .spc_pcx_req_pq(req), .spc_pcx_atom_pq(atomic), .spc_pcx_data_pa(data),
        .pcx_spc_grant_px(grant), .cpx_spc_data_rdy_cx2(ready), .cpx_spc_data_cx2(packet),
        .const_cpuid(4'd6), .const_maskid(8'h00), .ctu_tck(1'b0), .ctu_sscan_se(1'b0), .ctu_sscan_snap(1'b0),
        .ctu_sscan_tid(4'b0), .ctu_tst_mbist_enable(1'b0), .efc_spc_fuse_clk1(1'b0), .efc_spc_fuse_clk2(1'b0),
        .efc_spc_ifuse_ashift(1'b0), .efc_spc_ifuse_dshift(1'b0), .efc_spc_ifuse_data(1'b0),
        .efc_spc_dfuse_ashift(1'b0), .efc_spc_dfuse_dshift(1'b0), .efc_spc_dfuse_data(1'b0),
        .ctu_tst_macrotest(1'b0), .ctu_tst_scan_disable(1'b1), .ctu_tst_short_chain(1'b0), .global_shift_enable(1'b0),
        .ctu_tst_scanmode(1'b0), .spc_scanin0(1'b0), .spc_scanin1(1'b0), .cluster_cken(1'b1),
        .gclk(clk), .cmp_grst_l(sync_l), .cmp_arst_l(async_l), .ctu_tst_pre_grst_l(async_l),
        .adbginit_l(async_l), .gdbginit_l(sync_l));

      integer cycle=0, i;
      task tick; begin
        #30 clk=1; #10 phase=1; #10 phase=0;
        #30 clk=0; #10 phase=1; #10 phase=0;
        cycle=cycle+1;
        if (observe) begin
          if (req !== 0 && req !== target) $fatal(1, "unexpected IFILL destination");
          if (data[123] !== (|prev_req)) $fatal(1, "PCX request/data alignment");
          if (valid && physical_pc !== pc[39:0])
            $fatal(1, "physical reset PC %h diverged from %h at cycle %d", physical_pc, pc, cycle);
          $display("sample %d %h %b %h %b %h %h", cycle, req, atomic, data[123]?data:124'b0,
                   valid, valid?strand:2'b0, valid?pc:48'b0);
        end
        grant=prev_req; prev_req=req;
      end endtask

      // The eight words in red_pcr_pic:chip8_mini's Power_On_Reset
      // construct .RED_SEC0.check (0x2dde30) in %g1 and jump through it.
      wire [255:0] reset_words = {32'h05000000,32'h03000b77,32'h8410a000,32'h82106230,
                                  32'h8528b020,32'h82104002,32'h81c04000,32'h01000000};
      // mov 3,%g1 / loop: subcc %g1,1,%g1 / bne loop / nop (delay)
      // ba . / nop (delay) / nop / nop
      wire [255:0] rom = red && !check_line ? reset_words :
        {32'h82102003,32'h82a06001,32'h12bfffff,32'h01000000,32'h10800000,{3{32'h01000000}}};
      // The normal vector uses the I/O port and four-byte IFILLs. The
      // fast vector returns the full line as two non-cacheable CPX beats.
      integer available=0;
      reg [1:0] owner;
      reg [2:0] word_index;
      initial begin
        fast=$test$plusargs("fast");
        red=$test$plusargs("fast_red");
        #1 async_l=0; sync_l=0; repeat(10) tick();
        async_l=1; repeat(8) tick(); sync_l=1; repeat(70) tick();
        observe=1;
        for (i=0; i<(fast && !red ? 4 : 1); i=i+1) begin
          ready=1; packet[144:140]=5'b10111; packet[16]=1;
          packet[12:8]=24+i; packet[5:0]=1;
          tick(); ready=0; packet=0; repeat(2) tick();
        end
        repeat(260) begin
          tick();
          if (data[123]) begin
            if (red && data[103:69] == (40'h2dde30 >> 5)) check_line=1;
            if (cycle <= available+1 || data[122:118] !== 5'b10000 || data[117] !== 1 ||
                data[116:114] !== 6 || (!check_line && data[103:69] !== base[39:5]) ||
                (check_line && data[103:69] !== (40'h2dde30 >> 5)) || data[65:64] !== 0)
              $fatal(1, "unexpected PCX packet %h", data);
            owner=data[113:112]; word_index=data[68:66]; available=cycle+4;
          end
          packet=0;
          ready=(cycle==available || (fast && cycle==available+1));
          if (ready) begin
            packet[144:140]=5'b10001; packet[136]=1; packet[135:134]=owner;
            if (!fast) begin
              packet[139]=1; packet[130]=1;
              packet[127:0]={4{rom[255-word_index*32 -: 32]}};
            end else if (cycle==available) begin
              packet[139]=1;
              packet[127:0]=rom[255:128];
            end else begin
              packet[129]=1;
              packet[127:0]=rom[127:0];
            end
          end
        end
        $finish;
      end
    VERILOG
  end

  def verify_boot(trace, base:, strands:, red: false)
    pcs = Array.new(4) { [] }
    trace.each do |sample|
      valid, strand, pc = sample.split.last(3)
      pcs[strand.hex] << pc.hex if valid == '1'
    end
    prefix = if red
               (base..base + 28).step(4).to_a + [0x2dde30, 0x2dde34, 0x2dde30]
             else
               ([0] + ([4, 8, 12] * 3) + [16, 20]).map { |offset| base + offset }
             end
    pcs.take(strands).each { |values| expect(values.first(prefix.length)).to eq(prefix) }
    expect(pcs.drop(strands).flatten).to be_empty
  end

  it 'boots the Sun I/O vector and all four fast-boot strands, comparing every PCX cycle and retirement' do
    paths = @source.files.grep(%r{\A(?:lib/|design/sys/iop/(?:common|pr_macro|sparc|srams|analog/bw_clk)/)})
    modes = %w[normal fast fast_red]
    original = simulate_source(paths, bench(generated: false), modes: modes)
    verify_boot(original.fetch('normal'), base: 0xffff_f000_0020, strands: 1)
    verify_boot(original.fetch('fast'), base: 0x40020, strands: 4)
    verify_boot(original.fetch('fast_red'), base: 0x40020, strands: 1, red: true)

    # Icarus cannot elaborate the packed assignment pattern in the MBIST ROM.
    options = RHDL::Codegen::CIRCT::Tooling::DEFAULT_FIRTOOL_LOWERING_OPTIONS
    generated = raise_verilog('sparc', paths, extra_args: ["--lowering-options=#{options},disallowPackedArrays"])
    expect(simulate(['-g2012', generated], bench(generated: true), modes: modes)).to eq(original)
  end
end
