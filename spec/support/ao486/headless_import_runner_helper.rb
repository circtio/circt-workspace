# frozen_string_literal: true

require_relative '../../../examples/ao486/utilities/runners/headless_runner'

module AO486SpecSupport
  module HeadlessImportRunnerHelper
    def build_ao486_import_headless_runner(package, mode:, sim: :compile, work_dir: nil)
      RHDL::Examples::AO486::HeadlessRunner.build_for_parity(
        package: package, mode: mode, sim: sim, headless: true, work_dir: work_dir
      )
    end
  end
end
