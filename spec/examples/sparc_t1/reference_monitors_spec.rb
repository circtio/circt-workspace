# frozen_string_literal: true

require 'spec_helper'
require 'digest'
require 'json'
require 'tmpdir'
require 'open3'
require_relative '../../../examples/sparc_t1/utilities/stage'

RSpec.describe 'OpenSPARC T1 reference monitors' do
  before(:context) do
    @dir = Dir.mktmpdir('t1-monitors')
    @source = SparcT1::Source.new
    @reference = SparcT1::Stage.new(source: @source).build(out_dir: @dir, profile: :reference)
  end

  after(:context) { FileUtils.remove_entry(@dir) if @dir }

  def staged(path)
    File.read(File.join(@dir, 'design/sys/iop', path))
  end

  def probe(code, *files)
    source = File.join(@dir, 'probe.sv')
    File.write(source, code)
    exe = File.join(@dir, 'probe')
    rtl = files.map { |file| File.join(@dir, 'design/sys/iop', file) }
    log, status = Open3.capture2e('iverilog', '-g2012', '-s', 'OpenSPARCT1', '-o', exe,
                                 *@reference.options, *rtl, source)
    expect(status).to be_success, log
    # Icarus prints $error and continues. Check the number of reports in each phase.
    log, = Open3.capture2e('vvp', exe)
    log.split(/^phase \d\n/).drop(1)
  end

  it 'keeps the timed reference separate from the Ruby import adaptations' do
    manifest = JSON.parse(File.read(File.expand_path('../../../examples/sparc_t1/raised/source_manifest.json', __dir__)))
    candidate = manifest.fetch('staged_sha256')
    expect(candidate.keys).to match_array(@source.files + @source.headers)
    sides = candidate.to_h do |path, raised|
      sun = Digest::SHA256.file(@source.abs(path)).hexdigest
      reference = Digest::SHA256.file(File.join(@reference.root, path)).hexdigest
      kind = if reference == sun
               raised == sun ? :unmodified : :import_only
             elsif reference == raised
               :same_adapter
             else
               :different_adapters
             end
      [path, kind]
    end
    # The reference must keep Sun's TLB and I-cache byte for byte. Its
    # register file, L2 and JBI arrays must keep the independent timed path.
    ram = 'design/sys/iop/srams/rtl'
    %w[bw_r_tlb bw_r_icd].each { |name| expect(sides.fetch("#{ram}/#{name}.v")).to eq(:import_only), name }
    %w[bw_r_irf bw_r_l2d_32k bw_rf_16x81].each do |name|
      expect(sides.fetch("#{ram}/#{name}.v")).to eq(:different_adapters), name
    end
    expect(sides.values.tally).to eq(unmodified: 494, import_only: 76, same_adapter: 64, different_adapters: 98)
  end

  it 'keeps all plain CTU and L2 error checks, including the Verilog timing helper and X guards' do
    checks = {
      'ctu/rtl/ctu.v' => 5, 'ctu/rtl/ctu_clsp_clkctrl.v' => 3,
      'ctu/rtl/ctu_clsp_clkgn_1div.v' => 3, 'ctu/rtl/ctu_clsp_clkgn_fstlog.v' => 12,
      'ctu/rtl/ctu_clsp_clkgn_nstep_cnt.v' => 6, 'ctu/rtl/ctu_clsp_creg.v' => 5,
      'sctag/rtl/sctag_mbctl.v' => 1, 'sctag/rtl/sctag_wbctl.v' => 1, 'scdata/rtl/scdata.v' => 3
    }
    checks.each do |path, count|
      actual = staged(path)
      original = @source.read("design/sys/iop/#{path}")
      calls = /\$error\s*\(.*?\);/m
      expect(original.scan(calls).length).to eq(count)
      expect(actual.scan(calls)).to eq(original.scan(calls)), path
    end
    expect(staged('ctu/rtl/ctu.v')).to include('module ctu_sync_pulse_check')
    expect(staged('ctu/rtl/ctu_clsp_clkgn_1div.v')).to include('`define CTU_PATH OpenSPARCT1.ctu')
    expect(staged('ctu/rtl/ctu_clsp_creg.v')).to include("prev_clsp_ctrl_rd_bus_cl !== 64'hx")
    expect(staged('ctu/rtl/ctu_dft_creg.v')).to include('concurrent jtag read and write request')
  end

  it 'retains the Sun JBI error and diagnostic payloads with their original severities' do
    tags = []
    jbi = @source.files.grep(%r{/jbi/}).select { |path| @source.read(path).include?('$dispmon') }
    jbi.each do |path|
      actual = File.read(File.join(@dir, path))
      expect(actual.gsub(%r{//[^\n]*}, '')).not_to include('$dispmon')
      expect(@reference.changes.fetch(path).map { |entry| entry[:reason] }.join).to include('$dispmon')
      @source.read(path).scan(/^[ \t]*\$dispmon\s*\(\s*"(\w+)"\s*,\s*(\d+)\s*,\s*"(.*?)\);/m) do |unit, tag, args|
        tags << tag
        task = { '49' => 'if (OpenSPARCT1.chip8_dispmon_enabled) $error', '0' => '$display' }.fetch(tag)
        expect(actual).to include("#{task}(\"#{unit}: #{args});"), path
      end
    end
    expect(tags.tally).to eq('49' => 53, '0' => 1)
    expect(staged('jbi/jbi_mout/rtl/jbi_j_pack_out_gen.v')).to include('dok <= #1 N;')
  end

  it 'catches an empty JBI FIFO dequeue and full enqueue only outside external JBus reset' do
    enable = staged('rtl/iop.v')[/reg chip8_pwron_done\b.*?wire chip8_dispmon_enabled\b[^;]*;/m]
    expect(enable).not_to be_nil
    files = %w[common/rtl/swrvr_clib.v srams/rtl/bw_r_rf16x160.v
               jbi/common/rtl/jbi_1r1w_16x160.v jbi/jbi_mout/rtl/jbi_sctrdq_fifo.v]
    phases = probe(<<~SV, *files)
      module OpenSPARCT1;
        reg PWRON_RST_L = 0, J_RST_L = 0, clk = 0, enqueue = 0, dequeue = 0;
        wire full, empty;
        #{enable}
        jbi_sctrdq_fifo fifo(.enqueue(enqueue), .dequeue(dequeue), .full(full), .empty(empty),
          .din(138'b0), .clk(clk), .cclk(clk), .tx_en(1'b1), .crst_l(J_RST_L), .rst_l(J_RST_L),
          .arst_l(J_RST_L), .hold(1'b0), .testmux_sel(1'b0), .rst_tri_en(1'b0));
        task tick;
          begin #5 clk=1; #5 clk=0; end
        endtask
        initial begin
          $display("phase 0");
          repeat (4) tick();
          if (empty !== 1) $fatal(1, "FIFO is not empty");
          dequeue=1; tick();
          PWRON_RST_L=1; tick();
          $display("phase 1");
          J_RST_L=1; dequeue=0; tick();
          $display("phase 2");
          dequeue=1; tick();
          $display("phase 3");
          J_RST_L=0; repeat (4) tick();
          $display("phase 4");
          J_RST_L=1; dequeue=0; enqueue=1; repeat (16) tick();
          if (full !== 1) $fatal(1, "FIFO did not fill");
          $display("phase 5");
          tick();
        end
      endmodule
    SV
    expect(phases.map { |lines| lines.scan(/^ERROR:/).size }).to eq([0, 0, 1, 0, 0, 1]), phases.join
    expect(phases[2]).to include('dequeue an empty queue')
    expect(phases[5]).to include('enqueue a full queue')
  end

  it 'reports a miss-buffer overflow before release and makes it an error afterwards, even across a later reset' do
    enable = staged('rtl/iop.v')[/reg chip8_monitor_enabled\b.*?^\s*end\b/m]
    check = staged('sctag/rtl/sctag_mbctl.v')[/always\s*@\(mb_count_c4\s*\).*?(?=\/\/ synopsys simulation_on)/m]
    expect(enable).not_to be_nil
    expect(check).not_to be_nil
    phases = probe(<<~SV)
      module Watch;
        reg [4:0] mb_count_c4 = 0;
        #{check}
      endmodule
      module OpenSPARCT1;
        reg [1:0] J_CLK = 0;
        reg jbus_grst_l = 1;
        #{enable}
        Watch watch();
        initial begin
          $display("phase 0");
          #1 watch.mb_count_c4=17;
          #1 jbus_grst_l=0;
          #1 J_CLK=1;
          #1 watch.mb_count_c4=16;
          #1 jbus_grst_l=1;
          #1 $display("phase 1"); watch.mb_count_c4=17;
          #1 watch.mb_count_c4=16;
          #1 jbus_grst_l=0;
          #1 $display("phase 2"); watch.mb_count_c4=17;
        end
      endmodule
    SV
    expect(phases.map { |lines| lines.scan('MB_COUNT').size }).to eq([1, 1, 1]), phases.join
    expect(phases.map { |lines| lines.scan(/^ERROR:/).size }).to eq([0, 1, 1]), phases.join
  end

  it 'ignores a held X but catches a CTU bus violation after sampling a legal zero' do
    path = staged('ctu/rtl/ctu_clsp_clkgn_1div.v')[/^`define CTU_PATH .+$/]
    check = staged('ctu/rtl/ctu_clsp_creg.v')[/reg \[63:0\]\s+prev_clsp_ctrl_rd_bus_cl;.*?(?=\/\/jtag_clsp_stop_id)/m]
    expect(check).not_to be_nil
    phases = probe(<<~SV)
      #{path}
      module Ctu;
        reg testmode_l = 1, pll_bypass = 0, jbus_clk = 0;
      endmodule
      module OpenSPARCT1;
        Ctu ctu();
        reg chip8_monitor_enabled = 1, rst_l = 1;
        reg [63:0] clsp_ctrl_rd_bus_cl = 1;
        #{check}
        task two_clocks;
          repeat (2) begin #1 ctu.jbus_clk=1; #1 ctu.jbus_clk=0; end
        endtask
        initial begin
          $display("phase 0");
          #1 clsp_ctrl_rd_bus_cl='x;
          #1 clsp_ctrl_rd_bus_cl=1;
          two_clocks();
          $display("phase 1");
          #1 clsp_ctrl_rd_bus_cl=0;
          #1 clsp_ctrl_rd_bus_cl=1;
          two_clocks();
        end
      endmodule
    SV
    expect(phases.map { |lines| lines.scan(/^ERROR:.*CTU_mpath_check_error/).size }).to eq([0, 2]), phases.join
  end
end
