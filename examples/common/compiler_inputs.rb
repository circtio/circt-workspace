# frozen_string_literal: true

require 'rhdl/codegen/circt/host'

module RHDL
  module Examples
    # The workspace only links selected entry points. Track the complete Ruby
    # sources of the frontend, compiler and shared support for cached builds.
    module CompilerInputs
      def self.paths
        sources = %w[dsl codegen workspace].flat_map do |entry|
          file = File.realpath("../../lib/rhdl/#{entry}.rb", __dir__)
          Dir.glob(File.join(File.dirname(file, 2), '**/*.rb'))
        end
        [__FILE__, *sources, *RHDL::Codegen::CIRCT::Host::SOURCES]
      end
    end
  end
end
