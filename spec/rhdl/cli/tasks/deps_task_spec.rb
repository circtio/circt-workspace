# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/cli'
require 'rhdl/codegen/verilog/toolchain'

RSpec.describe RHDL::CLI::Tasks::DepsTask do
  def stub_dependency_environment(task, firtool: true, arcilator: true, circt_verilog: true, llc: true)
    allow(RHDL::Codegen::CIRCT::Host).to receive(:executable)
    allow(task).to receive(:circt_host_missing).and_return([])
    allow(task).to receive(:command_available?).and_return(false)
    allow(task).to receive(:command_available?).with('ruby').and_return(true)
    allow(task).to receive(:command_available?).with('bundler').and_return(true)
    allow(task).to receive(:detect_platform).and_return(:linux)
    allow(task).to receive(:command_available?).with('iverilog').and_return(true)
    sdk = RHDL::Codegen::Verilog::Toolchain
    allow(sdk).to receive(:check!).and_return(sdk::Installation.new("Verilator #{sdk::VERSION}", '/opt/verilator'))
    allow(task).to receive(:command_available?).with('dot').and_return(true)
    allow(task).to receive(:command_available?).with('bun').and_return(true)
    allow(task).to receive(:command_available?).with('firtool').and_return(firtool)
    allow(task).to receive(:command_available?).with('arcilator').and_return(arcilator)
    allow(task).to receive(:command_available?).with('circt-verilog').and_return(circt_verilog)
    allow(task).to receive(:command_available?).with('llc').and_return(llc)

    allow(task).to receive(:command_healthy?).and_return(false)
    allow(task).to receive(:command_healthy?).with('firtool', 'firtool --version').and_return(firtool)
    allow(task).to receive(:command_healthy?).with('arcilator', 'arcilator --version').and_return(arcilator)
    allow(task).to receive(:command_healthy?).with('circt-verilog', 'circt-verilog --version').and_return(circt_verilog)
    allow(task).to receive(:command_healthy?).with('circt-opt', 'circt-opt --version').and_return(true)
    allow(task).to receive(:command_healthy?).with('llc', 'llc --version').and_return(llc)

    allow(task).to receive(:command_output_first_line).and_return('installed')
    allow(task).to receive(:command_output_first_line).with('firtool --version').and_return(described_class::CIRCT_RELEASE)

    allow(task).to receive(:`).and_call_original
    allow(task).to receive(:`).with('iverilog -V 2>&1').and_return("Icarus Verilog version 11.0 (stable)\n")
    allow(task).to receive(:`).with('firtool --version 2>&1').and_return("#{described_class::CIRCT_RELEASE}\n")
    allow(task).to receive(:`).with('dot -V 2>&1').and_return("dot - graphviz version 2.43.0\n")
    allow(task).to receive(:`).with('bun --version 2>&1').and_return("1.3.0\n")
  end

  describe 'initialization' do
    it 'can be instantiated with no options' do
      expect { described_class.new }.not_to raise_error
    end

    it 'can be instantiated with check option' do
      expect { described_class.new(check: true) }.not_to raise_error
    end

    it 'can be instantiated with check_gpu option' do
      expect { described_class.new(check_gpu: true) }.not_to raise_error
    end
  end

  describe '#run' do
    context 'with check_gpu option' do
      it 'dispatches to gpu toolchain check' do
        task = described_class.new(check_gpu: true)
        allow(task).to receive(:check_gpu_status).and_return(true)

        task.run
        expect(task).to have_received(:check_gpu_status).with(strict: false)
      end

      it 'passes strict flag through to gpu toolchain check' do
        task = described_class.new(check_gpu: true, strict_gpu: true)
        allow(task).to receive(:check_gpu_status).and_return(true)

        task.run
        expect(task).to have_received(:check_gpu_status).with(strict: true)
      end
    end

    context 'with check option' do
      let(:task) { described_class.new(check: true) }
      before { stub_dependency_environment(task) }

      it 'displays dependency status' do
        expect { task.run }.to output(/Test Dependencies Status/).to_stdout
      end

      it 'shows ruby in dependency check' do
        expect { task.run }.to output(/ruby/).to_stdout
      end

      it 'shows bundler in dependency check' do
        expect { task.run }.to output(/bundler/).to_stdout
      end

      it 'shows optional dependencies' do
        expect { task.run }.to output(/iverilog/).to_stdout
      end

      it 'shows verilator in dependency check' do
        expect { task.run }.to output(/verilator/).to_stdout
      end

      it 'shows arcilator tools in dependency check' do
        expect { task.run }.to output(/firtool/).to_stdout
      end

      it 'shows circt-verilog in dependency check' do
        expect { task.run }.to output(/circt-verilog/).to_stdout
      end

      it 'shows ghdl in dependency check' do
        expect { task.run }.to output(/ghdl/).to_stdout
      end

      it 'shows ghdl-synth capability in dependency check' do
        expect { task.run }.to output(/ghdl-synth/).to_stdout
      end

      it 'shows arcilator in dependency check' do
        expect { task.run }.to output(/arcilator/).to_stdout
      end

      it 'shows mlir-opt in dependency check' do
        expect { task.run }.to output(/mlir-opt/).to_stdout
      end

      it 'shows spirv-cross in dependency check' do
        expect { task.run }.to output(/spirv-cross/).to_stdout
      end
    end

    context 'without check option (install)' do
      let(:task) { described_class.new }

      before do
        stub_dependency_environment(task)
      end

      it 'displays platform information' do
        expect { task.run }.to output(/Platform:/).to_stdout
      end

      it 'checks for iverilog availability' do
        expect { task.run }.to output(/iverilog/).to_stdout
      end

      it 'checks for verilator availability' do
        expect { task.run }.to output(/verilator/).to_stdout
      end

      it 'builds both host variants even with an existing pinned toolchain' do
        host = RHDL::Codegen::CIRCT::Host
        expect(host).to receive(:executable).with(no_args)
        expect(host).to receive(:executable).with('materialize-initializers')
        task.install_circt
      end

      it 'installs the CIRCT toolchain when just circt-opt is missing' do
        allow(task).to receive(:command_healthy?).with('circt-opt', 'circt-opt --version').and_return(false, true)
        expect(task).to receive(:install_arcilator)
        task.run
      end

      context 'when arcilator tools are missing' do
        before do
          stub_dependency_environment(task, firtool: false, arcilator: false, circt_verilog: false, llc: false)
          allow(task).to receive(:command_available?).with('firtool').and_return(false, true)
          allow(task).to receive(:command_available?).with('arcilator').and_return(false, true)
          allow(task).to receive(:command_available?).with('circt-verilog').and_return(false, true)
          allow(task).to receive(:command_available?).with('llc').and_return(false, true)
          allow(task).to receive(:command_healthy?).with('firtool', 'firtool --version').and_return(false, true)
          allow(task).to receive(:command_healthy?).with('arcilator', 'arcilator --version').and_return(false, true)
          allow(task).to receive(:command_healthy?).with('circt-verilog', 'circt-verilog --version').and_return(false, true)
          allow(task).to receive(:command_healthy?).with('llc', 'llc --version').and_return(false, true)
          allow(task).to receive(:command_output_first_line).with('firtool --version').and_return(described_class::CIRCT_RELEASE)
          allow(task).to receive(:install_arcilator)
        end

        it 'attempts to install missing arcilator tools' do
          task.run
          expect(task).to have_received(:install_arcilator)
        end

        it 'reports successful arcilator installation after install attempt' do
          expect { task.run }.to output(/arcilator tools installed successfully/).to_stdout
        end
      end
    end
  end

  describe '#install_verilator' do
    let(:task) { described_class.new }
    let(:sdk) { RHDL::Codegen::Verilog::Toolchain }
    let(:bin) { File.join(Dir.home, '.local/opt', "verilator-#{sdk::VERSION}", 'bin') }

    around do |example|
      keys = %w[HOME PATH VERILATOR_ROOT VERILATOR_BIN]
      original = ENV.to_h.slice(*keys)
      Dir.mktmpdir do |home|
        ENV['HOME'] = home
        example.run
      end
    ensure
      keys.each { |key| ENV[key] = original[key] }
    end

    it 'keeps an already compatible toolchain and its environment' do
      path = ENV.fetch('PATH')
      allow(sdk).to receive(:check!).and_return(sdk::Installation.new("Verilator #{sdk::VERSION}", '/opt/verilator'))
      expect(task).not_to receive(:system)
      expect { task.install_verilator }.to output(/OK.*verilator/).to_stdout
      expect(ENV.fetch('PATH')).to eq(path)
    end

    it 'prefers a verified local installation over an incompatible PATH and root' do
      ENV['VERILATOR_ROOT'] = ENV['VERILATOR_BIN'] = '/old'
      FileUtils.mkdir_p(bin)
      File.write(File.join(bin, 'verilator'), '#!/bin/sh')
      FileUtils.chmod(0o755, File.join(bin, 'verilator'))
      allow(sdk).to receive(:check!) do
        raise 'old version' unless ENV.fetch('PATH').split(File::PATH_SEPARATOR).first == bin

        expect(ENV.values_at('VERILATOR_ROOT', 'VERILATOR_BIN')).to eq([nil, nil])
        sdk::Installation.new("Verilator #{sdk::VERSION}", '/opt/verilator')
      end
      expect(task).not_to receive(:system)
      expect { task.install_verilator }.to output(/export PATH/).to_stdout
    end

    it 'checks the release hash before extracting or installing anything' do
      allow(sdk).to receive(:check!).and_raise(LoadError, 'missing')
      expect(task).to receive(:system).with('curl', any_args, '-o', anything, exception: true) do |*args|
        File.write(args[-2], 'corrupted')
        true
      end
      expect { task.install_verilator(:macos) }.to raise_error(/SHA256 mismatch/)
      expect(File).not_to exist(bin)
    end
  end

  describe '#check_status' do
    let(:task) { described_class.new(check: true) }
    before { stub_dependency_environment(task) }

    it 'displays header' do
      expect { task.check_status }.to output(/Test Dependencies Status/).to_stdout
    end

    {
      'OK' => %w[ruby bundler iverilog verilator firtool arcilator circt-verilog circt-opt],
      'OPTIONAL' => %w[mlir-opt spirv-cross ghdl ghdl-synth]
    }.each do |status, commands|
      commands.each do |command|
        it "shows #{command} as #{status}" do
          expect { task.check_status }.to output(/^\[#{status}\]\s+#{command}\s/).to_stdout
        end
      end
    end

    it 'distinguishes missing required tools from optional ones' do
      allow(task).to receive(:command_healthy?).with('firtool', 'firtool --version').and_return(false)
      expect { task.check_status }.to output(/^\[MISSING\]\s+firtool\s/).to_stdout
    end

    it 'reports an incompatible Verilator and how to install the pin' do
      allow(RHDL::Codegen::Verilog::Toolchain).to receive(:check!).and_raise('Expected Verilator 5.048, found 5.032')
      output = capture_stdout { task.check_status }
      expect(output).not_to match(/\[OK\].*verilator/i)
      expect(output).to include('5.048', '5.032', 'deps:verilator')
    end

    it 'shows whether the optional verification tools are available' do
      allow(task).to receive(:command_available?).with('FileCheck').and_return(true)
      allow(task).to receive(:command_healthy?).with('circt-bmc', 'circt-bmc --version').and_return(false)
      output = capture_stdout { task.check_status }
      expect(output).to match(/\[OK\]\s+FileCheck\s/)
      expect(output).to match(/\[OPTIONAL\]\s+circt-bmc\s/)
    end

    it 'shows the correct install command hint' do
      output = capture_stdout { task.check_status }
      expect(output).to include("bundle exec rake deps")
    end
  end

  describe '#check_gpu_status' do
    let(:task) { described_class.new(check_gpu: true) }

    it 'reports success when ArcToGPU prerequisites are ready' do
      allow(task).to receive(:arcilator_gpu_runner_status).and_return(
        ready: true,
        missing_tools: [],
        missing_capabilities: [],
        gpu_option_tokens: ['--arc-to-gpu']
      )

      output = capture_stdout { expect(task.check_gpu_status).to be(true) }
      expect(output).to include('ArcToGPU runner prerequisites are satisfied')
    end

    it 'raises in strict mode when ArcToGPU prerequisites are missing' do
      allow(task).to receive(:arcilator_gpu_runner_status).and_return(
        ready: false,
        missing_tools: ['spirv-cross'],
        missing_capabilities: ['ArcToGPU arcilator lowering flag'],
        gpu_option_tokens: []
      )

      expect { task.check_gpu_status(strict: true) }.to raise_error(/ArcToGPU toolchain check failed/)
    end
  end

  describe '#install' do
    let(:task) { described_class.new }

    before do
      stub_dependency_environment(task)
    end

    it 'displays installer header' do
      expect { task.install }.to output(/Test Dependencies Installer/).to_stdout
    end

    it 'detects platform' do
      expect { task.install }.to output(/Platform:/).to_stdout
    end

    it 'completes dependency check' do
      expect { task.install }.to output(/Dependency check complete/).to_stdout
    end
  end

  it 'detects an installed but incompatible CIRCT release before attempting compilation' do
    task = described_class.new
    allow(task).to receive(:command_available?).with('circt-opt').and_return(true)
    status = double(success?: true)
    allow(task).to receive(:run_command_with_timeout).with('circt-opt --version').and_return(
      ['CIRCT firtool-1.62.0', status], ["CIRCT #{described_class::CIRCT_RELEASE}-30-gb8898a3b4", status]
    )
    expect(task.send(:command_healthy?, 'circt-opt', 'circt-opt --version')).to be(false)
    expect(task.send(:command_healthy?, 'circt-opt', 'circt-opt --version')).to be(true)
  end

  describe 'private methods' do
    let(:task) { described_class.new }

    it 'uses native Apple Silicon tools and requires a source installation on Intel Macs' do
      allow(task).to receive(:host_arch).and_return(:arm64)
      asset = 'circt-full-shared-macos-arm64.tar.gz'
      expect(task.send(:circt_release_asset_name_for, :macos)).to eq([asset, nil])
      expect(described_class::CIRCT_SHA256.fetch(asset)).to eq('de13d0a16d45d5c39f4222d8db560a10c37f9ad0155f8e343ca8b60a7ce81472')
      allow(task).to receive(:host_arch).and_return(:x64)
      expect(task.send(:circt_release_asset_name_for, :macos).first).to be_nil
      expect { task.send(:install_arcilator, :macos) }.to output(/Intel.*source/).to_stdout
    end

    it 'detects missing LLVM and verification tools in a previously installed archive' do
      Dir.mktmpdir do |root|
        host = RHDL::Codegen::CIRCT::Host
        allow(host).to receive(:prefix).and_return(root)
        allow(host).to receive(:missing_files).with(root).and_return([])
        expect(task.send(:circt_host_missing)).to contain_exactly('FileCheck', 'circt-bmc', 'opt', 'llc')
        FileUtils.mkdir_p(File.join(root, 'bin'))
        %w[FileCheck circt-bmc opt llc].each do |tool|
          file = File.join(root, 'bin', tool)
          File.write(file, '')
          FileUtils.chmod(0o755, file)
        end
        expect(task.send(:circt_host_missing)).to be_empty
      end
    end

    describe '#install_arcilator' do
      let(:asset) { 'circt-full-shared-linux-x64.tar.gz' }
      let(:url) { "https://github.com/llvm/circt/releases/download/firtool-1.162.0/#{asset}" }

      around do |example|
        original = ENV.to_h.slice('HOME', 'PATH', 'LD_LIBRARY_PATH')
        Dir.mktmpdir do |home|
          ENV['HOME'] = home
          example.run
        end
      ensure
        %w[HOME PATH LD_LIBRARY_PATH].each { |key| ENV[key] = original[key] }
      end

      before do
        allow(task).to receive(:host_arch).and_return(:x64)
        expect(task).to receive(:system).with('curl', any_args, url, '-o', anything) do |*args|
          File.write(args.last, 'test archive')
          true
        end
      end

      it 'installs the pinned CIRCT tools and matching LLVM binaries together' do
        tools = %w[firtool arcilator circt-verilog circt-opt opt llc mlir-opt circt-translate llvm-link lli FileCheck circt-bmc]
        stub_const("#{described_class}::CIRCT_SHA256", { asset => Digest::SHA256.hexdigest('test archive') })
        expect(task).to receive(:system).with('tar', '-xzf', anything, '-C', anything) do |*args|
          root = File.join(args.last, 'circt-obfuscator-1.162.0')
          FileUtils.mkdir_p(File.join(root, 'bin'))
          FileUtils.mkdir_p(File.join(root, 'lib'))
          tools.each { |name| File.write(File.join(root, 'bin', name), name) }
          host = RHDL::Codegen::CIRCT::Host
          host::HEADERS.each do |header|
            file = File.join(root, 'include', header)
            FileUtils.mkdir_p(File.dirname(file))
            File.write(file, header)
          end
          host::LIBRARIES.each { |name| File.write(File.join(root, 'lib', "lib#{name}.so"), name) }
          true
        end

        task.send(:install_arcilator, :linux)
        bin = File.join(Dir.home, '.local', 'bin')
        expect(ENV['PATH'].split(File::PATH_SEPARATOR).first).to eq(bin)
        tools.each { |name| expect(File.executable?(File.join(bin, name))).to be(true) }
        expect(RHDL::Codegen::CIRCT::Host.missing_files(File.dirname(bin))).to be_empty
      end

      it 'rejects a mismatched archive before extraction' do
        expect(task).not_to receive(:system).with('tar', any_args)
        expect { task.send(:install_arcilator, :linux) }.to raise_error(/SHA256/)
      end
    end

    describe '#detect_platform' do
      it 'returns a symbol' do
        platform = task.send(:detect_platform)
        expect(platform).to be_a(Symbol)
      end

      it 'returns a known platform type' do
        platform = task.send(:detect_platform)
        expect([:linux, :macos, :windows, :unknown]).to include(platform)
      end
    end
  end

  private

  def capture_stdout
    original_stdout = $stdout
    $stdout = StringIO.new
    yield
    $stdout.string
  ensure
    $stdout = original_stdout
  end
end
