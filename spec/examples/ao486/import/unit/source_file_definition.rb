# frozen_string_literal: true

require 'spec_helper'
require_relative 'coverage_manifest'
require_relative '../../../../support/ao486/source_file_driver'

module RHDL
  module Examples
    module AO486
      module Unit
        module SourceFileDefinition
          module_function

          def define!(source_relative_path:, module_names:)
            normalized_source = source_relative_path.to_s
            normalized_modules = Array(module_names).map(&:to_s).sort.freeze
            expected_modules = RHDL::Examples::AO486::Unit::COVERED_SOURCE_FILES.fetch(normalized_source)

            raise ArgumentError, "Coverage mismatch for #{normalized_source}" unless normalized_modules == expected_modules

            RSpec.describe "AO486 CPU unit #{normalized_source}",
                           :ao486,
                           :ao486_unit,
                           source_relative_path: normalized_source do
              metadata[:ao486_unit_modules] = normalized_modules

              SourceFileDriver.install_examples(
                self,
                source_relative_path: normalized_source,
                module_names: normalized_modules
              )
            end
          end
        end
      end
    end
  end
end
