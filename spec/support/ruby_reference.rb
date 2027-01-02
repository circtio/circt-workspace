# frozen_string_literal: true

# Comparison tests need an independent evaluator even when a full SDK
# installation uses the Rust graph interpreter for hardware by default.
module RubyReference
  def self.build(generator, **parameters)
    definition = generator.elaborate(**parameters)
    generator.from_definition(definition, backend: :ruby)
  end
end
