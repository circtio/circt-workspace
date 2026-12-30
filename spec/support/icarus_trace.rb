# frozen_string_literal: true

require 'open3'

module IcarusTrace
  module_function

  # A separate Icarus process samples the four-state original and the fresh
  # Ruby -> FIRRTL -> Verilog design with exactly the same input words.
  def sample(dir, top, files, ports, rows, parameters: {}, clocks: [:clk], include_dirs: [], both_phases: false)
    ins, outs = ports
    signals = []
    links = []
    [ins, outs].each_with_index do |group, index|
      group.each do |name, width|
        signals << "#{index.zero? ? 'reg' : 'wire'} [#{width - 1}:0] v_#{name};"
        if index.zero?
          signals << "wire [#{width - 1}:0] w_#{name} = v_#{name};"
          links << ".#{name}(w_#{name})"
        else
          links << ".#{name}(v_#{name})"
        end
      end
    end
    links.concat(clocks.map { |clock| ".#{clock}(clk)" })
    overrides = parameters.map { |name, value| ".#{name}(#{value.inspect})" }
    params = overrides.empty? ? '' : "#(#{overrides.join(', ')})"
    File.write(File.join(dir, 'vectors.hex'), rows.map { |row| row.map { |n| n.to_s(16) }.join(' ') }.join("\n") + "\n")
    display = %($display("out %b", {#{outs.keys.map { |k| "v_#{k}" }.join(', ')}});)
    File.write(File.join(dir, 'driver.sv'), <<~SV)
      module driver;
        reg clk;
        integer fd, i;
        #{signals.join("\n  ")}
        #{top} #{params} dut(#{links.join(', ')});
        initial begin
          clk = 0;
          fd = $fopen("vectors.hex", "r");
          for (i=0; i<#{rows.length}; i=i+1) begin
            if ($fscanf(fd, "#{(['%h'] * ins.size).join(' ')}", #{ins.keys.map { |k| "v_#{k}" }.join(', ')}) != #{ins.size})
              $fatal(1, "invalid stimulus");
            #3;
            #{display if both_phases}
            clk = 1; #3;
            #{display}
            clk = 0; #2;
          end
          $finish;
        end
      endmodule
    SV
    flags = include_dirs.map { |path| "-I#{path}" }
    _, err, result = Open3.capture3('iverilog', '-g2012', '-s', 'driver', '-o', 'sim', *flags,
                                    *files, 'driver.sv', chdir: dir)
    raise "iverilog: #{err}" unless result.success?
    text, err, result = Open3.capture3('vvp', 'sim', chdir: dir)
    raise "vvp: #{err} #{text.lines.last}" unless result.success?
    trace = text.scan(/^out ([01xz]+)$/).flatten
    count = both_phases ? rows.size * 2 : rows.size
    raise "#{top} produced #{trace.size} samples, expected #{count}" unless trace.size == count
    raise "#{top} changed output widths" unless trace.all? { |bits| bits.length == outs.values.sum }

    trace
  end
end
