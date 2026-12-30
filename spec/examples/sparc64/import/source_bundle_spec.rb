# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require_relative '../../../../examples/sparc64/utilities/integration/staged_verilog_bundle'
require_relative 'unit/coverage_manifest'

RSpec.describe RHDL::Examples::SPARC64::Import::SystemImporter, 'source-aware SPARC64' do
  let(:sparc) { RHDL::Examples::SPARC64 }
  let(:reference) { described_class::DEFAULT_REFERENCE_ROOT }
  let(:patches) { sparc::Integration::ImportPatchSet::MINIMAL_PATCH_DIR }

  around do |example|
    Dir.mktmpdir('sparc-source') do |dir|
      @dir = dir
      example.run
    end
  end

  def stage(top)
    importer = described_class.new(top: top, patches_dir: patches, progress: ->(_) {})
    importer.write_import_source_bundle(workspace: @dir)
  end

  it 'keeps the CPU source loops and all 190 W1 inventory files, with explicit peripheral ports', timeout: 120 do
    bundle = stage('W1')
    provenance = JSON.parse(File.read(bundle.fetch(:manifest_path)))
    inventory = sparc::Unit::COVERED_SOURCE_FILES
    expect(inventory.keys - provenance.fetch('files').keys).to be_empty
    expect(inventory.values.flatten - bundle.fetch(:staged_source_paths_by_module).keys).to be_empty
    expect(provenance.fetch('profile')).to eq('W1_wishbone')
    expect(provenance.fetch('bindings').size).to eq(103)
    expect(provenance.fetch('bindings')).to include('dff_s.si' => 0, 'lsu_dcache_lfsr.so' => 0,
                                                  'bw_r_dcd.dcd_fuse_repair_en' => 0)
    expect(provenance.fetch('bindings')).not_to have_key('sparc.spc_pcx_data_pa')
    expect(provenance.fetch('models').keys).to contain_exactly('pcx_fifo', 'cachedir', 'st2')
    expect(bundle.fetch(:tool_args)).to include('-DFPGA_SYN=1', '-DNO_SCAN=1', '-DCMP_CLK_PERIOD=1333')
    expect(bundle.fetch(:tool_args)).not_to include('--ignore-unknown-modules')
    files = bundle.fetch(:staged_source_paths_by_module)
    arbiter = File.read(files.fetch('wb_conbus_arb'))
    expect(arbiter).to include('always@(posedge clk or posedge rst)', 'state <= grant0;', 'state <= next_state;')
    expect(arbiter).not_to include('state <= #1')
    expect(provenance.fetch('cycle_delays').map { |site| site.values_at('file', 'line') }).to contain_exactly(
      ['T1-common/common/cluster_header.v', 56], ['WB/wb_conbus_arb.v', 89], ['WB/wb_conbus_arb.v', 90]
    )
    expect(File.read(File.join(reference, 'WB/wb_conbus_arb.v')).scan('state <= #1').size).to eq(2)
    expect(File.read(files.fetch('W1'))).to include('s1_top cpu (', 'wb_conbus_top wishbone (', 'input wb_clk_i')
    expect(File.read(files.fetch('W1'))).not_to include('dram_wb dram_wb_inst', 'inout')
    expect(File.read(files.fetch('sparc_tlu_penc64'))).to include('for (i=0;i<64;i=i+1)')
    expect(File.read(files.fetch('lsu_dc_parity_gen'))).to include('for (j = WIDTH * i;')
    expect(File.read(files.fetch('bw_r_tlb'))).to include('tte_tag_ram2[n]')
    expect(File.read(files.fetch('bw_r_irf'))).to include('`ifdef FPGA_SYN_1THREAD')
    expect(File.read(files.fetch('os2wb_dual'))).to include("`define TEST_DRAM        0")
  end

  it 'preserves both control edges and includes the asynchronously read TLB array', timeout: 120 do
    bundle = stage('s1_top')
    file = 'T1-common/srams/bw_r_tlb_fpga.v'
    raw = File.read(File.join(reference, file))
    staged = File.read(File.join(bundle.fetch(:staged_root), file))
    expect(bundle.fetch(:provenance).fetch('event_controls').map { |item| item.values_at('file', 'lines') })
      .to eq([[file, [375, 378]], [file, [829, 830]]])
    expect(staged.lines.length).to eq(raw.lines.length)
    expect(staged.lines[828].strip).to eq('always @*')
    expect(staged).to include('tag[58:0] = tte_tag_ram2[n]')
    source = File.join(@dir, 'phase.v')
    binary = File.join(@dir, 'phase')
    samples = [raw, staged].each_with_index.map do |body, i|
      <<~CELL
        module sample#{i}(input clk, rst_tri_en, output y);
          #{body.lines[374..377].join}
          assign y = rst_tri_en_lat;
        endmodule
      CELL
    end
    File.write(source, <<~VERILOG)
      #{samples.join}
      module test;
        reg clk = 0, gate = 0;
        wire a,b;
        sample0 original(clk, gate, a);
        sample1 candidate(clk, gate, b);
        initial begin
          #1 clk=1; #1 gate=1; #1 if ({a,b} !== 2'b00) $fatal;
          #1 clk=0; #1 gate=0; #1 if ({a,b} !== 2'b11) $fatal;
          #1 clk=1; #1 if ({a,b} !== 2'b00) $fatal;
        end
      endmodule
    VERILOG
    system('iverilog', '-g2012', '-o', binary, source, exception: true)
    system('vvp', binary, exception: true)
  end

  it 'maintains a separate original-scheduling S1 reference and records the isolated forwarding patch', timeout: 120 do
    bundle = stage('s1_top')
    profile = sparc::Integration::StagedVerilogBundle.new(cache_root: File.join(@dir, 'cache'),
                                                        fast_boot: true).build
    expect(profile.top_module).to eq('s1_top')
    expect(File.read(profile.top_file)).to include('os2wb/s1_top.v')
    expect(profile.source_files).to all(satisfy { |file| File.file?(file) })
    expect(profile.source_files.grep(/hierarchy_stubs/)).to be_empty
    rel = 'T1-common/srams/bw_r_rf32x152b.v'
    original = File.join(reference, rel)
    raw = File.join(profile.staged_root, rel)
    patched = File.join(bundle.fetch(:staged_root), rel)
    expect(File.read(raw)).to include('dfq_mem[wr_adr] = din')
    expect(File.read(patched)).to include('wr_vld && wr_adr == rd_adr')
    metadata = bundle.fetch(:provenance).fetch('files').fetch(rel)
    expect(metadata['source_sha256']).to eq(Digest::SHA256.file(original).hexdigest)
    expect(metadata['staged_sha256']).to eq(Digest::SHA256.file(patched).hexdigest)
    expect(metadata['source_sha256']).not_to eq(metadata['staged_sha256'])
    expect(metadata.fetch('line_map')).to include([1, 1])
    clock = 'T1-common/common/cluster_header.v'
    original = File.binread(File.join(profile.staged_root, clock))
    normalized = File.binread(File.join(bundle.fetch(:staged_root), clock))
    expect(original.lines.fetch(55)).to eq("assign #10 rclk = gclk;\n")
    expect(normalized).to eq(original.sub(/^assign #10 rclk = gclk;/, 'assign rclk = gclk;'))
    expect(bundle.fetch(:provenance).fetch('cycle_delays')).to contain_exactly(
      include('file' => clock, 'line' => 56, 'before' => 'assign #10 rclk = gclk;', 'after' => 'assign rclk = gclk;',
              'source_sha256' => Digest::SHA256.hexdigest(original), 'staged_sha256' => Digest::SHA256.hexdigest(normalized))
    )
    expect { sparc::Import::SourceProfile.new.prepare(clock, original.sub('#10', '#11')) }
      .to raise_error(ArgumentError, /Unreviewed/)

    patched_root = bundle.fetch(:staged_root)
    expect(File.read(File.join(profile.staged_root, 'os2wb/s1_top.v')).scan('.spc_sscan_so(spc_sscan_so)').size).to eq(2)
    expect(File.read(File.join(patched_root, 'os2wb/s1_top.v')).scan('.spc_sscan_so()').size).to eq(2)
    expect(File.read(File.join(patched_root, 'os2wb/l1dir.v'))).to include("assign ILA_DATA[149:130] = 20'b0;")
    patches = bundle.fetch(:provenance).fetch('two_state_tie_offs')
    expect(patches.size).to eq(46)
    patches.each do |entry|
      path, line, before, after, reason = entry.values_at('file', 'line', 'before', 'after', 'reason')
      expect(reason).not_to be_empty
      expect(File.readlines(File.join(profile.staged_root, path)).fetch(line - 1)).to include(before)
      expect(File.readlines(File.join(patched_root, path)).fetch(line - 1)).to include(after)
    end
    expect(File.read(File.join(patched_root, rel))).to include("if ((rd_en == 1'bx)")
  end

  it 'rejects changes to reviewed X sites, including new X-dependent comparisons' do
    file = 'T1-CPU/lsu/lsu_qctl1.v'
    source = File.binread(File.join(reference, file)).gsub("\r\n", "\n")
    altered = source.sub("2'bxx", "2'bxx == ld3_unfilled_wy[1:0]")
    expect { sparc::Import::SourceProfile.new.prepare(file, altered) }
      .to raise_error(ArgumentError, /unreviewed.*lsu_qctl1/i)
  end

  it 'matches the original Verilator read/write scheduling on the 152-bit fill queue', timeout: 180 do
    skip 'Verilator not installed' unless HdlToolchain.verilator_available?
    rel = 'T1-common/srams/bw_r_rf32x152b.v'
    rtl = File.join(@dir, 'rtl')
    FileUtils.mkdir_p(File.dirname(File.join(rtl, rel)))
    FileUtils.cp(File.join(reference, rel), File.join(rtl, rel))
    sparc::Import::SourceBundle.new(reference_root: reference, active_root: reference, patches: [])
                               .send(:apply_forwarding, rtl)
    test = File.join(@dir, 'test.sv')
    File.write(test, <<~SV)
      #{File.read(File.join(reference, rel)).gsub('bw_r_rf32x152b', 'original_dfq')}
      #{File.read(File.join(rtl, rel))}
      module test;
        bit clk, write_enable, read_enable, tri_en, reset_l;
        bit [4:0] wr, rd;
        bit [151:0] data;
        wire [151:0] ref_out, sim_out;
        original_dfq reference(ref_out,,read_enable,rd,write_enable,wr,data,0,0,0,clk,tri_en,reset_l);
        bw_r_rf32x152b model(sim_out,,read_enable,rd,write_enable,wr,data,0,0,0,clk,tri_en,reset_l);

        task automatic check(input [151:0] expected);
          #1 clk=1; #1 clk=0; #1;
          if (ref_out !== expected || sim_out !== ref_out)
            $fatal(1, "wanted %h, reference %h, profile %h", expected, ref_out, sim_out);
        endtask
        initial begin
          read_enable=1; write_enable=1; reset_l=1;
          wr=31; rd=31; data={152{1'b1}}; check(data);
          wr=0; data=17; check({152{1'b1}});
          rd=0; data=18; check(18);
          write_enable=0; data=19; check(18);
          write_enable=1; reset_l=0; check(18);
          reset_l=1; tri_en=1; check(18);
          tri_en=0; read_enable=0; check(18);
          read_enable=1; write_enable=0; check(19);
          $display("PASS"); $finish;
        end
      endmodule
    SV
    build = File.join(@dir, 'obj')
    log, status = Open3.capture2e('verilator', '--binary', '--timing', '-DFPGA_SYN', '-Wno-fatal',
                                 '--top-module', 'test', '--Mdir', build, test)
    expect(status.success?).to be(true), log
    log, status = Open3.capture2e(File.join(build, 'Vtest'))
    expect(status.success?).to be(true), log
    expect(log).to include('PASS')
  end
end
