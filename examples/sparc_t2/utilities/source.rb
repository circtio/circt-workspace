# frozen_string_literal: true

module SparcT2
  ROOT = File.expand_path('..', __dir__)
  REVISION = '62b33458c0e9503285c7c334b8eed7696592e571'
  LIST = 'design/fpga/rtl/fpga_rtl_synth.flist'
  TOP = 'design/fpga/rtl/t2.v'
  SOURCES = %w[design libs].freeze
  NOTICE = "Translated from Sun OpenSPARC T2 1.3 by circtio on 2026-12-31. Functional clock model, scan disabled."
  UNIT_FILE = 'design/sys/iop/spc/pku/rtl/pku_pck_ctl.v'
  BLOCK = 'pku_pck_ctl'
  MODEL = 't2'
  module_function

  # The release ties tcu_core_running to thread zero. Expose that existing
  # TCU input and observe the picker and the PCX thread tags at both bridges.
  def board(source, monitors: false)
    text = source.sub('module t2(', 'module t2(enabled, picked, tag0, tag1, ')
    wiring = <<~VERILOG
      input [7:0] enabled;
      output [7:0] picked;
      output [2:0] tag0, tag1;
      wire [7:0] tcu_core_running = enabled;
    VERILOG
    if monitors
      { 'spc spc' => 'picked', 'spc2wbm spc2wbm0' => 'tag0', 'spc2wbm spc2wbm1' => 'tag1' }.each do |inst, signal|
        raise "Missing #{inst}" unless text.sub!("#{inst}(", "#{inst}(.monitor(#{signal}), ")
      end
    else
      wiring += <<~VERILOG
        assign picked = spc.pku_pick_p;
        assign tag0 = spc2wbm0.spc2wbm_thread;
        assign tag1 = spc2wbm1.spc2wbm_thread;
      VERILOG
    end
    raise 'Unexpected T2 top' unless text.sub!(/wire \[7:0\]\s+tcu_core_running = 8'b1;/, wiring)
    text
  end

  # Both pck0 and pck1 use this module. Replace only the scan spares and
  # physical clock/flop macros. Keep the original priority and LRU equations.
  def stage(source)
    text = File.read(File.join(source, UNIT_FILE))
    body = text.split('endmodule').first
    first = body.sub!(/pku_pck_ctl_l1clkhdr_ctl_macro clkgen .*?assign nsready/m, 'assign nsready')
    reg = body.sub!(/pku_pck_ctl_msff_ctl_macro__width_8 lruf .*?assign lru\[/m, <<~SV.chomp)
      reg [7:0] state = 0;
      always @(posedge l2clk or posedge spc_aclk)
        if (spc_aclk) state <= 0;
        else if (pick_en || tcu_pce_ov) state <= real_nlru_in;
      assign lru_out = state;
      assign lru[
    SV
    raise 'Unexpected T2 picker' unless first && reg && body.sub!(/supply0.*/m, "assign scan_out = lru_out[0];\nendmodule\n")

    body
  end

  COMMAND = 'sparc-t2'
  SUMMARY = 'OpenSPARC T2 FPGA core, two four-strand pickers and Wishbone memory'
  CASES = { 'one' => [5, 1], 'both_groups' => [3, 0x11], 'eight' => [7, 0xff] }.freeze
  # Exercise each strand alone, both groups independently and asymmetric
  # subsets, including groups with different numbers of ready strands.
  MASKS = [1, 2, 4, 8, 16, 32, 64, 128, 3, 0x0f, 0xf0, 0x11, 0x81, 0xe1, 0x16, 0xaa, 0x55, 0xff].freeze
  SWEEP = [1, 2, 3, 5, 7, 15, 31].product(MASKS).freeze

  def install(source, rtl)
    FileUtils.cp(rtl, File.join(source, UNIT_FILE))
  end

  def sources(source)
    files = File.readlines(File.join(source, LIST), chomp: true).grep(%r{^\$DV_ROOT/}).map do |line|
      line.delete_prefix('$DV_ROOT/').strip
    end
    raise 'Incomplete T2 synthesis inventory' unless files.uniq.size == 231 && files.include?(UNIT_FILE) && files.include?(TOP)

    files
  end

  def build_args(source, dir)
    top = File.join(dir, 't2.v')
    File.write(top, board(File.read(File.join(source, TOP))))
    files = sources(source).map { |name| name == TOP ? top : name }

    %w[--language 1364-2005 -DLIB -DFPGA -DINITLATZERO -Ilibs -Idesign/fpga/opencores -Idesign/fpga/rtl] + files
  end

  def validate(events, n, mask)
    sum = n * (n + 1) / 2
    writes = Hash.new { |h, k| h[k] = [] }
    events.grep(/^TRACE \d+ W /).each do |record|
      _, _, _, tid, addr, data = record.split
      writes[Integer(tid)] << [Integer(addr, 16), Integer(data, 16)]
    end
    enabled = (0...8).select { |tid| mask[tid] == 1 }
    expected = enabled.to_h do |tid|
      base = 0x1000 + tid * 8
      [tid, [[base, sum + tid], [base + 64, sum + tid + 1]]]
    end
    unless writes == expected
      raise "Wrong T2 store sequence: #{writes.inspect}"
    end
    done = /\ADONE (\d+) ([0-9a-f]+) (\d+)\z/.match(events.last.to_s)
    raise 'Missing or incorrect T2 completion' unless done && done[2].to_i(16) == mask
    picks = events.grep(/^PICK /).map { |line| Integer(line.split.last, 16) }
    unless picks.reduce(0, :|) == mask && picks.all? { |p| [p & 15, p >> 4].all? { |g| (g & (g - 1)).zero? } }
      raise 'Invalid T2 strand selection'
    end
    dual = picks.count { |p| (p & 15).positive? && p > 15 }
    raise 'Incorrect dual-pick count' unless done[3].to_i == dual
    raise 'No simultaneous thread picks' if mask > 15 && (mask & 15).positive? && dual.zero?
  end

  # Directly evaluate one picker in the reference Ruby simulator. Settle the
  # combinational paths through ready, raw pick and accepted pick before capture.
  class Group
    def initialize(component)
      @dut = component.new('pick')
    end

    def step(ready:, speculative: 0, valid: 15, cancel: false)
      @dut.set_input(:l2clk, 0)
      @dut.set_input(:swl_ready_p, ready)
      @dut.set_input(:swl_spec_ready_p, speculative)
      @dut.set_input(:ifu_buf0_valid_p, valid)
      3.times { @dut.propagate }
      pick = @dut.get_output(:pku_raw_pick_p)
      @dut.set_input(:pku_pick_p, cancel ? 0 : pick)
      3.times { @dut.propagate }
      @dut.set_input(:l2clk, 1)
      3.times { @dut.propagate }
      pick
    end
  end

  def demo(component)
    groups = [Group.new(component), Group.new(component)]
    puts 'Cycle   strands 0-3   strands 4-7   (one-hot selections)'
    8.times do |cycle|
      masks = groups.map { |group| group.step(ready: 15) }
      puts format('%5d          %04b          %04b', cycle, *masks)
    end
  end

  def check(source, rtl, dir)
    translated = File.join(dir, 'ruby_picker.sv')
    text = File.read(rtl)
    raise 'Missing exported picker module' unless text.sub!(/^module pku_pck_ctl\(/, 'module ruby_picker(')

    File.write(translated, text)
    image = File.join(dir, 'picker.vvp')
    bench = File.join(ROOT, 'simulation/picker_tb.sv')
    inputs = [bench, translated, UNIT_FILE, 'design/sys/iop/ccx/rtl/ccx_arc_ctl.v',
              'libs/cl/cl_sc1/cl_sc1.v', 'libs/cl/cl_u1/cl_u1.v']
    raise 'Icarus failed to build the picker comparison' unless system(
      'iverilog', '-g2012', '-DFPGA', '-DLIB', '-DINITLATZERO', '-s', 'picker_tb', '-o', image, *inputs, chdir: source
    )
    raise 'T2 picker comparison failed' unless system('vvp', image)

    check_arrays(source, dir)
  end

  # Isolate the two instruction SRAMs and register file from the complete
  # tree so their high-phase timing is inexpensive to test in CI.
  def check_arrays(source, dir)
    cells = File.join(dir, 'arrays')
    Dir.mkdir(cells)
    tests = {
      'n2_icd_lft_sb_array' => %w[n2_icd_sp_16p5kb_cust.v fill_tb],
      'n2_icd_rgt_sb_array' => %w[n2_icd_sp_16p5kb_cust.v fill_tb -DRIGHT_HALF],
      'exu_irf_array' => %w[n2_irf_mp_128x72_cust.v irf_tb]
    }
    tests.each_key { |name| FileUtils.cp(File.join(ROOT, 'system', "#{name}.rb"), cells) }
    scope = RHDL::Codegen::Source::ComponentTree.load(cells)
    files = sources(source).to_h { |path| [File.basename(path), path] }
    tests.each do |name, (filename, bench, *flags)|
      cell = scope.const_get(CIRCT::Raise.camelize(name), false)
      design = cell.to_circt_design(top_name: name, fresh: true)
      design.executable!
      text = RHDL::Codegen.verilog(design)
      raise "Missing exported #{name}" unless text.sub!(/^module #{name}\(/, 'module ruby_array(')

      translated = File.join(dir, "#{name}.sv")
      File.write(translated, text)
      image = File.join(dir, "#{name}.vvp")
      test = File.join(ROOT, 'simulation', "#{bench}.sv")
      raise "Cannot build #{name} check" unless system(
        'iverilog', '-g2012', '-DFPGA', '-DLIB', "-DORIGINAL=#{name}", *flags, '-s', bench,
        '-o', image, test, files.fetch(filename), translated, chdir: source
      )
      raise "T2 #{name} comparison failed" unless system('vvp', image)
    end
  end
end

require_relative 'system'
