# frozen_string_literal: true

require 'tmpdir'
require_relative '../../../examples/ao486/utilities/runners/runtime_design'
require_relative '../../../examples/ao486/utilities/runners/verilator_runner'

module AO486SpecSupport
  # The two legs share only the input RTL project and the board pin contract.
  # Never pass generated SV or hardware MLIR to the reference compiler.
  module ParityPackage
    def self.load
      RHDL::Examples::AO486::RuntimeDesign.load
    end

    def self.reference
      @binary ||= begin
        root = Dir.mktmpdir('ao486-reference')
        owner = Process.pid
        at_exit { FileUtils.remove_entry(root) if Process.pid == owner && File.directory?(root) }
        RHDL::Examples::AO486::VerilatorRunner.build_from_staged_verilog(work_dir: root).binary_path
      end
      RHDL::Examples::AO486::VerilatorRunner.new(headless: true, parity_binary: @binary)
    end
  end
end
