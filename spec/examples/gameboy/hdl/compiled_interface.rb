# frozen_string_literal: true

# A single immutable design provides both the hierarchy and the backend view.
# Exercise the actual exported pins without allocating a Ruby simulator per pin.
RSpec.shared_context 'compiled Game Boy interface' do |component|
  before(:context) { @component_design = component.to_circt_design(fresh: true) }

  let(:ir) { @component_design.flat }
  let(:port_names) { ir.ports.map { |port| port.name.to_sym } }

  it 'elaborates through typed Ruby and FIRRTL' do
    expect_typed_ruby_design(@component_design)
  end

  it 'preserves public port names, directions and widths after flattening' do
    top = @component_design.definitions.fetch(@component_design.top_name)
    signature = ->(port) { [port.name.to_s, port.direction, port.width] }
    expect(ir.ports.map(&signature)).to match_array(top.ports.map(&signature))
  end
end
