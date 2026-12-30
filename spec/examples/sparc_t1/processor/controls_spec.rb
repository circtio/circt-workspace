# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'tmpdir'
require_relative '../../../../examples/sparc_t1/utilities/source'
require_relative '../../../../examples/sparc_t1/utilities/processor'

RSpec.describe SparcT1::Processor, 'processor observability', timeout: 120 do
  let(:source) { SparcT1::Source.new }

  def rtl(dir)
    source.verify!
    selection = source.files.grep(%r{\A(?:lib/|design/sys/iop/(?:common|fpu|pr_macro|sparc|srams|analog/bw_clk)/)})
    selection.map do |path|
      next source.abs(path) unless path.start_with?('design/sys/iop/sparc/')

      original = source.read(path)
      staged = described_class.prepare(path, original, ->(*) {}, profile: :reference)
      next source.abs(path) if staged == original

      File.join(dir, File.basename(path)).tap { |file| File.write(file, staged) }
    end
  end

  it 'taps the Sun pc_cmp writeback instruction rather than a fetch or wake-up event' do
    Dir.mktmpdir('t1-controls') do |dir|
      tb = File.join(dir, 'test.v')
      File.write(tb, <<~VERILOG)
        `timescale 1ps/1ps
        module test;
          reg clk=0, boot=0, v, kill, ecc, trap;
          reg [3:0] threads;
          reg [48:0] pc;
          wire valid;
          wire [1:0] strand;
          wire [47:0] address;
          integer i;
          sparc cpu(.fast_boot(boot), .retire_valid(valid),
                    .retire_strand(strand), .retire_pc(address));
          initial begin
            // Drive the source nets at both sides of the W-stage boundary.
            force cpu.ifu.fcl.clk = clk;
            force cpu.ifu.fcl.inst_vld_m = v;
            force cpu.ifu.fcl.kill_thread_m = kill;
            force cpu.ifu.fcl.exu_ifu_ecc_ce_m = ecc;
            force cpu.ifu.fcl.trap_m = trap;
            force cpu.ifu.fcl.thr_w = threads;
            force cpu.ifu.fdp.pc_w = pc;
            #5 if (cpu.tlu.tdp.tlu_rstvaddr_base !== 34'h3_ffff_c000) $fatal(1,"Sun reset vector");
            boot=1;
            #5 if (cpu.tlu.tdp.tlu_rstvaddr_base !== 34'h10) $fatal(1,"fast reset vector");
            boot=0;
            for (i=0; i<16; i=i+1) begin
              {v,kill,ecc,trap}=i;
              #20 clk=1;
              #5 threads=1 << (i % 4);
              pc=49'h1_1234_5678_9000 + (i << 2);
              #5 if (valid !== (v && !kill && (!ecc || trap)) ||
                     strand !== (i % 4) || address !== pc[47:0]) $fatal(1,"W-stage sample %0d",i);
              #10 clk=0; #20;
            end
            $display("all writeback samples passed");
            $finish;
          end
        endmodule
      VERILOG
      options = source.defines.map { |key, value| "-D#{key}=#{value}" }
      options += source.includes.map { |dir| "-I#{source.abs(dir)}" }
      exe = File.join(dir, 'run')
      # -gno-xtypes keeps Sun's "logic" identifier legal in Verilog-2005.
      output, status = Open3.capture2e('iverilog', '-g2005', '-gno-xtypes', '-s', 'test',
                                       '-o', exe, *options, *rtl(dir), tb)
      expect(status.success?).to be(true), output
      output, status = Open3.capture2e('vvp', exe)
      expect(status.success?).to be(true), output
      expect(output).not_to match(/^\s*(?:ERROR|FATAL):/), output
      expect(output).to include('all writeback samples passed')
    end
  end
end
