# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'
require 'open3'
require 'json'
require 'rhdl/codegen'
require_relative '../../../../examples/sparc64/utilities/integration/import_loader'

RSpec.describe 'SPARC64 vendor memory models' do
  let(:loader) { RHDL::Examples::SPARC64::Integration::ImportLoader }
  let(:models) { File.expand_path('../../../../examples/sparc64/models', __dir__) }

  def simulate(module_name, component, stimulus)
    run_testbench(File.join(models, "#{module_name}.v"), stimulus)
    # The two tracked profiles normally share the same Ruby. Exercise
    # both implementations if a local edit makes them differ.
    dirs = %w[s1_top W1].map { |top| File.join(loader.source_import_dir(top: top), 'models') }
    dirs.uniq { |dir| File.binread(File.join(dir, "#{module_name}.rb")) }.each do |models_dir|
      namespace = loader.load_tree!(import_dir: models_dir)
      design = namespace.const_get(component, false).to_circt_design(top_name: module_name, fresh: true)
      Dir.mktmpdir('sparc-raised') do |dir|
        raised = File.join(dir, "#{module_name}.sv")
        File.write(raised, RHDL::Codegen.verilog_from_mlir(design.mlir))
        run_testbench(raised, stimulus)
      end
    end
  end

  def run_testbench(model, stimulus)
    Dir.mktmpdir('sparc-model') do |dir|
      tb = File.join(dir, 'tb.sv')
      exe = File.join(dir, 'tb')
      File.write(tb, stimulus)
      output, status = Open3.capture2e('iverilog', '-g2012', '-s', 'test', '-o', exe, model, tb)
      expect(status.success?).to be(true), output
      output, status = Open3.capture2e('vvp', exe)
      expect(status.success?).to be(true), output
      expect(output).to include('PASS')
    end
  end

  it 'records state that depends on reset, an edge or a previous write in both tops' do
    %w[s1_top W1].each do |top|
      report = JSON.parse(File.read(File.join(loader.source_import_dir(top: top), 'import_report.json')))
      source = report.fetch('source_import')
      expect(source.fetch('semantics')).to eq('two-state')
      modules = source.fetch('modules')
      expect(modules.fetch('pcx_fifo').fetch('startup_unknown')).to contain_exactly('count', 'rd_ptr', 'wr_ptr')
      expect(modules.fetch('cachedir').fetch('startup_unknown')).to contain_exactly('q_a', 'q_b')
      expect(modules.fetch('cluster_header').fetch('startup_unknown')).to contain_exactly('dbginit_l', 'cluster_grst_l')
      expect(modules.fetch('dff_s').fetch('startup_unknown')).to eq(['q'])
    end
  end

  it 'holds 32 distinct 130-bit packets, admits a simultaneous pop/push, wraps, and clears asynchronously' do
    simulate('pcx_fifo', :PcxFifo, <<~SV)
      module test;
        reg clk=0, reset=0, pop=0, push=0;
        reg [129:0] data=0;
        wire [129:0] q;
        wire empty;
        pcx_fifo fifo(.aclr(reset),.clock(clk),.data(data),.rdreq(pop),.wrreq(push),.empty(empty),.q(q));
        integer i;
        function automatic [129:0] packet(input integer n);
          packet = {n[5:0], 92'habcd, n[31:0]};
        endfunction
        task tick; begin #2 clk=1; #2 clk=0; #2; end endtask
        initial begin
          #1 reset=1; #1 reset=0; #1;
          if (empty !== 1 || q !== 0) $fatal(1, "bad reset");
          pop=1; tick(); pop=0; push=1;
          for(i=1;i<=32;i=i+1) begin
            data=packet(i); tick();
            if (empty !== 0 || q !== packet(1)) $fatal(1, "bad head %d",i);
          end
          pop=1; data=packet(33); tick(); push=0;
          for(i=2;i<=33;i=i+1) begin
            if(empty !== 0 || q !== packet(i)) $fatal(1, "bad packet %d", i);
            tick();
          end
          if(empty !== 1 || q !== 0) $fatal(1, "not empty");
          pop=0; push=1; data=packet(61); tick(); reset=1; #1;
          if(empty !== 1 || q !== 0) $fatal(1, "asynchronous clear");
          $display("PASS"); $finish;
        end
      endmodule
    SV
  end

  it 'uses two synchronous tag ports with independent addresses, old reads, and a shared enable' do
    simulate('cachedir', :Cachedir, <<~SV)
      module test;
        reg clk=0, en=1, wa=1, wb=1;
        reg [7:0] a=8'hff, b=8'h7f;
        reg [28:0] x=29'h1fffffff, y=29'h12345;
        wire [28:0] qa,qb;
        cachedir ram(.clock(clk),.enable(en),
                     .wren_a(wa),.address_a(a),.data_a(x),.q_a(qa),
                     .wren_b(wb),.address_b(b),.data_b(y),.q_b(qb));
        task tick; begin #1 clk=1; #1 clk=0; #1; end endtask
        initial begin
          // The first read returns unwritten memory. Check only after
          // both addresses have been written and sampled again.
          tick(); x=1; y=2; tick();
          if (qa !== 29'h1fffffff || qb !== 29'h12345) $fatal(1, "old read");
          en=0; x=3; y=4; tick();
          if (qa !== 29'h1fffffff || qb !== 29'h12345) $fatal(1, "disabled read");
          wa=0; wb=0; en=1; a=8'h7f; b=8'hff; tick();
          if (qa !== 2 || qb !== 1) $fatal(1, "disabled write");
          $display("PASS"); $finish;
        end
      endmodule
    SV
  end
end
