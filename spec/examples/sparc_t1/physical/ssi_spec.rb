# frozen_string_literal: true

require_relative 'support'
require_relative '../../../../examples/sparc_t1/utilities/stage'

RSpec.describe 'OpenSPARC T1 SSI boot traffic', timeout: 60 do
  include T1PhysicalSupport

  let(:source) { SparcT1::Source.new }
  let(:sif) { 'design/sys/iop/jbi/jbi_ssi/rtl/jbi_ssi_sif.v' }
  let(:cells) do
    source.files.grep(%r{/pads/(?:pad_common|pad_misc)/|/bw_io_dtlhstl_rcv\.v|/swrvr_clib\.v|lib/u1/u1.behV|/ctu_clsp_clkgn_ssiclk\.v})
  end
  let(:bridge) { File.read(File.join(__dir__, 'ssi_bridge.sv')) }

  def reference
    # Replace the commercial PLI assertion, preserving the original data
    # paths and four-state values throughout reset, transmission and ACK.
    controller = source.read(sif).sub(/\$dispmon .*?;/, 'if (rst_l) $fatal(1,"invalid SSI state");')
    ["`timescale 1ps/1ps", '`begin_keywords "1364-2005"', *cells.map { |name| source.read(name) },
     controller, '`end_keywords', bridge].join("\n")
  end

  def raised(parent)
    dir = File.join(parent, 'stage')
    bundle = SparcT1::Stage.new(source: source).build(out_dir: dir, profile: :raised)
    path = File.join(dir, 'serial.sv')
    includes = (cells + [sif]).map { |name| %(`include "#{name}") }
    File.write(path, ["`timescale 1ps/1ps", *includes, "`define STAGED", bridge].join("\n"))
    report = CIRCT::Import.from_source(path, frontend: :verilog, top: 'SerialBridge', source_root: dir,
                                     include_dirs: bundle.include_dirs, defines: bundle.defines, bindings: bundle.bindings)
    expect(report.success?).to be(true), report.diagnostics.map(&:message).join("\n")
    classes = CIRCT::Raise.to_components(report, strict: true).components
    design = classes.fetch('SerialBridge').to_circt_design(top_name: 'SerialBridge', fresh: true)
    expect(design.source_map.values.uniq).to eq([:generated])
    RHDL::Codegen.verilog(design)
  end

  def build_rom(dir)
    cpp = File.join(dir, 'rom.cpp')
    exe = File.join(dir, 'rom')
    File.write(cpp, <<~'CPP')
      #include "simulation/physical/ssi.hpp"
      #include <iostream>
      int main() {
        sparc_t1::physical::Ssi rom;
        for (unsigned i=0; i<8; ++i) rom.write_byte(0xfff0000120ULL+i, 0xa0+i);
        unsigned bit;
        try {
          while (std::cin >> bit) std::cout << rom.edge(bit) << std::endl;
        } catch (const std::runtime_error& e) {
          std::cerr << e.what() << std::endl;
          return 1;
        }
        return rom.reads()==4 && rom.writes()==1 ? 0 : 1;
      }
    CPP
    command('c++', '-std=c++17', '-I', T1PhysicalSupport::ROOT, cpp, '-o', exe)
    exe
  end

  def serial_transfer(dir, rtl, rom)
    path = File.join(dir, 'model.sv')
    exe = File.join(dir, 'tb')
    File.write(path, rtl)
    includes = source.includes.map { |name| "-I#{source.abs(name)}" }
    command('iverilog', '-g2012', *includes, '-s', 'tb', '-o', exe, path, File.join(__dir__, 'ssi_exchange.sv'))
    trace = +''
    output = +''
    Open3.popen2e('vvp', exe) do |miso, pins, sim|
      Open3.popen2e(rom) do |mosi, response, device|
        pins.each_line do |line|
          if (bit = line[/\AMOSI ([01])$/, 1])
            mosi.puts(bit)
            answer = response.gets
            expect(answer).to match(/\A[01]\n\z/)
            trace << bit << answer
            miso.write(answer)
          else
            output << line
          end
        end
        mosi.close
        expect(sim.value).to be_success, output
        expect(device.value).to be_success
      end
    end
    expect(output.lines).to include("ok\n")
    trace
  end

  it 'exchanges identical boot ROM bits through Sun and raised JBI, clock divider and HSTL pads' do
    Dir.mktmpdir('t1-serial') do |dir|
      rom = build_rom(dir)
      original = serial_transfer(dir, reference, rom)
      expect(serial_transfer(dir, raised(dir), rom)).to eq(original)
    end
  end
end
