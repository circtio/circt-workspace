# frozen_string_literal: true

module A2O
  ROOT = File.expand_path('..', __dir__)
  COMMAND = 'a2o'
  SUMMARY = 'IBM A2O with the LiteX Wishbone bridge, rename tags and completion age comparators'
  REVISION = 'd8d9fb6a9967ee51398db03f10dea8f6fbd662be'
  SOURCES = %w[dev/verilog].freeze
  NOTICE = 'Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.'
  BLOCK = 'A2oTags'
  MODEL = 'a2owb'
  AGE = 'dev/verilog/trilib/tri_agecmp.v'
  INC = 'dev/verilog/work/iuq_cpl_ctrl_inc.v'
  BRIDGE = 'dev/verilog/a2o_litex/a2l2wb.v'
  CASES = { 'short' => [5], 'wrap' => [37] }.freeze
  SWEEP = (1..63).map { |n| [n] }.freeze
  module_function

  # Capture the data and byte enables one edge after their power token.
  # In the original posedge block a blocking update of std_tkn_q can
  # race the continuous assignment of std_d. Verilator 5.048 sampled
  # stale byte enables for the first store. Use the previous token for
  # both runs. No core datapath or instruction is changed here.
  def prepare(source)
    path = File.join(source, BRIDGE)
    bridge = File.read(path)
    %w[0 ac_an_st_data_pwr_token].each do |rhs|
      raise 'Unexpected A2L2 store-token FF' unless bridge.sub!("std_tkn_q = #{rhs};", "std_tkn_q <= #{rhs};")
    end
    File.write(path, bridge)
    observe_completions(source)
  end

  # Route each CP2 instruction's valid bit, 20-bit word address and 7-bit
  # tag to a read-only board pin. Avoid depending on Verilator's private
  # C++ class names or on how the compiler flattens the tag latches.
  def observe_completions(source)
    { 'a2owb' => 'c0', 'c' => 'iuq0', 'iuq' => 'iuq_cpl_top0',
      'iuq_cpl_top' => 'iuq_cpl0', 'iuq_cpl' => nil }.each do |name, child|
      dir = name == MODEL ? 'a2o_litex' : 'work'
      path = File.join(source, 'dev/verilog', dir, "#{name}.v")
      text = File.binread(path)
      pins = 'output [27:0] completion0, output [27:0] completion1,'
      raise "Missing #{name} ports" unless text.sub!(/(module #{name} *\()/, "\\1\n   #{pins}")

      if child
        monitor = '.completion0(completion0), .completion1(completion1),'
        raise "Missing #{child}" unless text.sub!("#{child}(", "#{child}(\n      #{monitor}")
      else
        taps = (0..1).map do |i|
          "assign completion#{i} = {cp2_i#{i}_completed, cp2_i#{i}_ifar, iu_lq_i#{i}_completed_itag};"
        end
        raise 'Missing completion unit' unless text.sub!(/^endmodule/, [*taps, 'endmodule'].join("\n"))
      end
      File.binwrite(path, text)
    end
  end

  def stage(source)
    age = File.read(File.join(source, AGE))
    inc = File.read(File.join(source, INC))
    # Instantiate both rename lanes with the ITAG_SIZE_ENC and CPL_Q_DEPTH
    # selected by dev/verilog/a2o_litex/tri_a2o.vh.
    raise 'Wrong age tag size' unless age.sub!(/parameter +SIZE = 8;/, 'localparam SIZE = 7;')
    raise 'Unknown incrementer header' unless inc.sub!('`include "tri_a2o.vh"', '')
    raise 'Wrong incrementer width' unless inc.sub!(/parameter +SIZE = 7;/, 'localparam SIZE = 7;')
    raise 'Wrong wrap limit' unless inc.sub!(/parameter +WRAP = 40;/, 'localparam WRAP = 31;')

    [age, inc, <<~SV].join("\n")
      module A2oTags(input [6:0] first, input [6:0] second, input [1:0] valid,
                     output [6:0] next_first, output [6:0] next_second, output newer);
        iuq_cpl_ctrl_inc lane0(.inc(valid), .i(first), .o(next_first));
        iuq_cpl_ctrl_inc lane1(.inc(valid), .i(second), .o(next_second));
        tri_agecmp age(.a(first), .b(second), .a_newer_b(newer));
      endmodule
    SV
  end

  # IBM passes parameters by name. Guard the fixed elaboration so an
  # incompatible hardware configuration cannot silently reuse it.
  def install(source, rtl)
    text = File.read(rtl)
    { AGE => ['tri_agecmp', 'SIZE=7', 'SIZE != 7'],
      INC => ['iuq_cpl_ctrl_inc', 'SIZE=7, parameter WRAP=31', 'SIZE != 7 || WRAP != 31'] }.each do |path, config|
      name, parameters, invalid = config
      body = text[/^module #{name}\(.*?^endmodule/m] or raise "Missing #{name}"
      body.sub!("module #{name}(", "module #{name} #(parameter #{parameters})(")
      body.sub!(/^endmodule/, "  generate if (#{invalid}) begin : bad_tags
    unsupported_a2o_tag_configuration wrong_size();
  end endgenerate\nendmodule")
      File.write(File.join(source, path), body + "\n")
    end
  end

  def build_args(_source, _dir)
    %w[--language 1364-2001 -Wno-ASCRANGE -Idev/verilog/a2o_litex -Idev/verilog/work
       -Idev/verilog/trilib -Idev/verilog/unisims dev/verilog/a2o_litex/a2owb.v]
  end

  def validate(events, n)
    sum = n * (n + 1) / 2
    memory = events.grep(/^TRACE \d+ (?:W |R 1000 )/).map { |line| line.split.drop(2) }
    expected = [['W', '1000', sum.to_s(16)], ['R', '1000', sum.to_s(16)], ['W', '1040', (sum + 1).to_s(16)]]
    raise "Unexpected A2O memory sequence: #{memory.inspect}" unless memory == expected

    # All architecturally completed instructions, including loop exits.
    # More than one copy of the final b . can retire before the write drains.
    words = (0..11).to_a + [12, 13, 14] * n + [15, 16, 17, 18]
    completed = events.grep(/^TRACE \d+ C[01] /)
    raise 'Incomplete A2O instruction stream' if completed.size < words.size

    pairs = 0
    previous = nil
    completed.each_with_index do |event, i|
      _, cycle, lane, pc, tag = event.split
      raise "Wrong instruction at completion #{i}" unless Integer(pc, 16) == 4 * words.fetch(i, 19)
      expected_tag = (i & 31) | ((i & 32) << 1)
      raise "Wrong tag at completion #{i}" unless Integer(tag, 16) == expected_tag

      if cycle == previous
        raise 'Invalid second completion lane' unless lane == 'C1'
        pairs += 1
      elsif lane != 'C0'
        raise 'Invalid first completion lane'
      end
      previous = cycle
    end
    done = /\ADONE (\d+) (\d+) (\d+)\z/.match(events.last.to_s)
    unless done && done[2].to_i == completed.size && done[3].to_i == pairs && pairs.positive?
      raise 'Incorrect A2O completion counts'
    end
  end

  def tags(component, first, second, valid)
    component.set_input(:first, first)
    component.set_input(:second, second)
    component.set_input(:valid, valid)
    3.times { component.propagate }
    %i[next_first next_second newer].map { |pin| component.get_output(pin) }
  end

  def demo(component)
    dut = component.new('rename')
    first, second = 28, 29
    puts 'Tag pair    Dispatch mask    Next pair    First newer or equal?'
    [3, 1, 3, 0, 2, 3].each do |mask|
      a, b, newer = tags(dut, first, second, mask)
      puts format('%02d %02d                  %02b        %02d %02d               %d', first, second, mask, a, b, newer)
      first, second = mask.zero? ? [b, a] : [a, b]
    end
  end

  def check(source, rtl, dir)
    # Give the Ruby modules their own names so both implementations
    # elaborate together and the testbench can drive identical pins.
    renamed = File.read(rtl).gsub(/\b(tri_agecmp|iuq_cpl_ctrl_inc)\b/, 'ruby_\1')
    copy = File.join(dir, 'tags.sv')
    File.write(copy, renamed)
    bench = File.join(ROOT, 'simulation/tags_tb.sv')
    image = File.join(dir, 'tags.vvp')
    raise 'Cannot build tag comparison' unless system(
      'iverilog', '-g2012', '-Idev/verilog/a2o_litex', '-Idev/verilog/trilib',
      '-s', 'tags_tb', '-o', image, bench, copy, AGE, INC, chdir: source
    )
    raise 'A2O tag comparison failed' unless system('vvp', image)
  end
end

require_relative 'system'
