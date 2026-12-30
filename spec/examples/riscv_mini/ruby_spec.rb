# frozen_string_literal: true

require 'spec_helper'
require 'open3'
require 'rbconfig'

RSpec.describe 'riscv-mini Ruby interpreter' do
  it 'runs both imported ALUs without gems, Scala, native simulators or compiler tools' do
    env = { 'PATH' => '/nonexistent', 'RHDL_MINIMAL_RUNTIME' => '1', 'RUBYOPT' => nil, 'RUBYLIB' => nil }
    lib = File.expand_path('../../../lib', __dir__)
    hardware = File.expand_path('../../../examples/riscv_mini/hardware', __dir__)
    program = <<~'RUBY'
      %w[area simple].each do |config|
        require File.join(ARGV.fetch(0), config, "alu_#{config}")
        alu = Object.const_get("Alu#{config.capitalize}").new
        alu.set_input(:io_A, 0x8000_0001)
        alu.set_input(:io_B, 1)
        values = (0..11).map do |op|
          alu.set_input(:io_alu_op, op)
          alu.propagate
          alu.get_output(:io_out)
        end
        puts values.join(',')
      end
    RUBY
    out, err, status = Open3.capture3(env, RbConfig.ruby, '--disable-gems', "-I#{lib}", '-rcirct/dsl',
                                    '-e', program, hardware)
    expect(status).to be_success, err
    # Signed and unsigned comparisons and right shifts disagree on bit 31.
    expected = [0x8000_0002, 0x8000_0000, 1, 0x8000_0001, 0x8000_0000, 1,
                2, 0, 0x4000_0000, 0xc000_0000, 0x8000_0001, 1]
    expect(out.lines.map { |line| line.split(',').map(&:to_i) }).to eq([expected, expected])
  end
end
