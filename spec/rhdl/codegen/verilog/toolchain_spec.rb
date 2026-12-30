# frozen_string_literal: true

require 'spec_helper'
require 'rhdl/codegen/verilog/sim/verilog_simulator'
require 'rhdl/cli/tasks/utilities/web_apple2_verilator_build'

module VerilatorToolchainFixture
  def builder
    @builder ||= RHDL::Codegen::Verilog::VerilogSimulator.new(
      backend: :verilator, build_dir: @dir, library_basename: 'cpu', top_module: 'cpu'
    )
  end

  def with_verilator(&)
    Dir.mktmpdir('verilator') do |dir|
      @dir = dir
      write_executable(dir)
      install(version)
      with_verilator_path(dir, &)
    end
  end

  def with_verilator_path(dir)
    old = ENV.to_h.slice('PATH', 'VERILATOR_ROOT')
    ENV['PATH'] = [dir, old.fetch('PATH')].join(File::PATH_SEPARATOR)
    ENV.delete('VERILATOR_ROOT')
    yield
  ensure
    ENV['PATH'] = old['PATH']
    ENV['VERILATOR_ROOT'] = old['VERILATOR_ROOT']
  end

  def write_executable(dir)
    path = File.join(dir, 'verilator')
    File.write(path, <<~SH)
      #!/bin/sh
      case "$1" in
        --version) cat "$(dirname "$0")/version";;
        --getenv) dirname "$0";;
        *) exit 91;;
      esac
    SH
    FileUtils.chmod(0o755, path)
    FileUtils.mkdir_p(File.join(dir, 'include'))
  end

  def cached_build
    rtl = File.join(@dir, 'cpu.sv')
    File.write(rtl, 'module cpu; endmodule')
    builder.prepare_build_dirs!
    allow(builder).to receive(:compile_backend) { File.write(builder.shared_library_path, 'compiled') }
    -> { builder.compile_cached(verilog_files: [rtl], wrapper_file: rtl, dependencies: []) }
  end

  def install(tool, header: tool)
    File.write(File.join(@dir, 'version'), "Verilator #{tool} 2026-04-26 rev v5.048\n")
    File.write(File.join(@dir, 'include/verilated_config.h'), %(#define VERILATOR_VERSION "#{header} 2026-04-26"\n))
  end
end

RSpec.describe 'Verilator toolchain' do
  include VerilatorToolchainFixture

  let(:version) { '5.048' }
  around { |example| with_verilator { example.run } }

  it 'agrees with the pinned browser release and accepts official builds' do
    pin = File.read(File.join(RHDL::Workspace.root, 'web/tools/verilator.version')).strip
    expect(pin).to eq(version)
    expect(RHDL::Codegen::Verilog::Toolchain::VERSION).to eq(pin)
    expect { builder.ensure_backend_available! }.not_to raise_error
  end

  it 'rejects stale, newer, prerelease and partial version matches before generating C++' do
    %w[5.032 5.054 5.0480 5.048-devel].each do |wrong|
      install(wrong)
      expect { builder.ensure_backend_available! }.to raise_error(RuntimeError, /5\.048.*#{Regexp.escape(wrong)}/)
      expect { RHDL::CLI::Tasks::WebApple2VerilatorBuild.check_verilator! }.to raise_error(RuntimeError, /5\.048/)
    end
  end

  it 'rejects stale runtime headers before returning a native cache hit' do
    build = cached_build
    expect(build.call).to be(true)
    expect(build.call).to be(false)
    install(version, header: '5.032')
    expect(&build).to raise_error(RuntimeError, /verilated_config.h.*5\.032/)
    expect { RHDL::CLI::Tasks::WebApple2VerilatorBuild.check_verilator! }.to raise_error(RuntimeError, /5\.032/)
  end
end
