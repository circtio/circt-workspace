# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'tmpdir'
require_relative '../../../../examples/sparc_t1/utilities/stage'

RSpec.describe 'OpenSPARC chip8 startup SRAM monitors' do
  let(:files) { [65, 81].map { |width| "design/sys/iop/srams/rtl/bw_rf_16x#{width}.v" } }

  def simulate(dir, sources)
    output, status = Open3.capture2e('iverilog', '-g2012', '-s', 'OpenSPARCT1', '-o', 'sim',
                                    *sources, 'bench.sv', chdir: dir)
    raise output unless status.success?

    log, status = Open3.capture2e('vvp', 'sim', chdir: dir)
    raise log unless status.success? && log.include?('done')

    # Icarus returns success even on $error. Count the actual reports.
    log.split(/^phase \d\n/).drop(1).map do |phase|
      phase.scan(/^ERROR: .*?(sram_conflict|sram_margin)/).flatten.sort
    end
  end

  it 'defers exactly the startup conflicts and margins until Sun enables errors, retaining every later check' do
    source = SparcT1::Source.new
    allow(source).to receive_messages(files: files, headers: [])
    Dir.mktmpdir do |dir|
      bundle = SparcT1::Stage.new(source: source).build(out_dir: File.join(dir, 'stage'), profile: :reference)
      File.write(File.join(dir, 'bench.sv'), <<~SV)
        module OpenSPARCT1;
          reg jbus_grst_l = 0, J_RST_L = 0, rd = 0, wr = 0;
          reg [4:0] margin = 0;
          bw_rf_16x65 q(.rd_clk(rd), .wr_clk(wr), .csn_rd(1'b0), .csn_wr(1'b0), .rd_a(4'h0), .wr_a(4'h0),
            .margin(margin), .scan_en(1'b0), .testmux_sel(1'b0), .hold(1'b0), .di(65'd0), .si(1'b0));
          bw_rf_16x81 #(1,1,1,0) r(.rd_clk(rd), .wr_clk(wr), .csn_rd(1'b1), .csn_wr(1'b1),
            .rd_a(4'h0), .wr_a(4'h0), .margin(margin), .scan_en(1'b0), .testmux_sel(1'b0),
            .hold(1'b0), .di(81'd0), .si(1'b0));
          task collide;
            begin
              // Mimic zero-initialized flops, including both 300 ps delayed monitors.
              force q.csn_rd_ff = 0; force q.csn_wr_ff = 0;
              force q.csn_rd_ff_del = 0; force q.csn_wr_ff_del = 0;
              force q.rd_a_ff = 0; force q.wr_a_ff = 0;
              force q.rd_a_ff_del = 0; force q.wr_a_ff_del = 0;
              force q.wr_clk_del = 0; force q.rd_clk_del = 0;
              #1 rd = 1; #300 force q.rd_clk_del = 1;
              #50 rd = 0; #300 force q.rd_clk_del = 0;
              force q.csn_wr_ff = 1;
              #1;
            end
          endtask
          initial begin
            $display("phase 0"); collide();
            J_RST_L = 1; $display("phase 1"); collide();
            jbus_grst_l = 1; #1; $display("phase 2"); collide();
            jbus_grst_l = 0; #1; $display("phase 3"); collide();
            $display("done"); $finish;
          end
        endmodule
      SV
      standalone = files.map { |file| File.join(bundle.root, file) }
      raw = simulate(dir, standalone)
      expect(raw.uniq).to eq([%w[sram_conflict sram_conflict sram_conflict sram_margin sram_margin]])
      expect(simulate(dir, ["-I#{bundle.root}", bundle.path])).to eq([[], [], *raw.last(2)])
      monitors = bundle.changes.values.flatten.select { |change| change[:kind] == 'monitor' }
      expect(monitors.length).to eq(5)
    end
  end
end
