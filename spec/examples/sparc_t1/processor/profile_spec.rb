# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../../examples/sparc_t1/utilities/source'
require_relative '../../../../examples/sparc_t1/utilities/processor'

RSpec.describe SparcT1::Processor, 'chip8 processor profile' do
  let(:source) { SparcT1::Source.new }

  def prepare(path, profile: :raised, original: nil)
    file = "design/sys/iop/#{path}"
    changes = []
    body = described_class.prepare(file, original || source.read(file),
                                    ->(kind, reason) { changes << [kind, reason] }, profile: profile)
    [body, changes]
  end

  it 'retains the full functional CPU and FPU scan data path, qualifying only open scan ports' do
    expect(described_class.bindings).to include(
      'dff_s.si' => 0, 'fpu_mul_frac_dp.so' => 0, 'sparc_ifu_swl.so' => 0
    )
    scan = described_class.bindings.except('bw_r_dcd.dcd_fuse_repair_value', 'bw_r_dcd.dcd_fuse_repair_en')
    expect(scan.keys).to all(match(/\.(?:s[dio]|so_[rw01]|\w+_so|(?:short|long)_chain_so_[012])\z/))
    original, = prepare('sparc/ifu/rtl/sparc_ifu_swl.v', profile: :reference)
    expect(original.scan(/\.so\s*\(so\)/).length).to eq(5)
    staged, changes = prepare('sparc/ifu/rtl/sparc_ifu_swl.v')
    expect(staged.scan(/\.so\s*\(so\)/)).to be_empty
    expect(staged.scan(/sparc_ifu_thrfsm\s+thrfsm\d/).length).to eq(4)
    expect(changes).to include([:scan, a_string_including('so')])
  end

  it 'retains the original output expression and makes the SPU driver explicit for Moore' do
    original, = prepare('sparc/spu/rtl/spu_mactl.v', profile: :reference)
    staged, = prepare('sparc/spu/rtl/spu_mactl.v')
    expect(staged).to eq(original.sub('wire spu_lsu_unc_error_w =', 'assign spu_lsu_unc_error_w ='))
  end

  it 'uses case equality for reference-only X diagnostics without changing any data path or assertion action' do
    { '16x128d' => 4, '16x160' => 5, '16x32' => 2, '32x152b' => 5 }.each do |cell, expected|
      path = "srams/rtl/bw_r_rf#{cell}.v"
      original = source.read("design/sys/iop/#{path}")
      reference, changes = prepare(path, profile: :reference)
      expect(changes.count { |kind, _| kind == :monitor }).to eq(expected)
      expect(reference.scan(/===\s*\d+'[bh][xX]+/).size).to eq(expected)
      expect(reference.gsub(/===(?=\s*\d+'[bh][xX]+)/, '==')).to eq(original)
    end
    path = 'srams/rtl/bw_r_rf16x160.v'
    changed = source.read("design/sys/iop/#{path}").sub("rdptr_d1 == 4'bx", "rdptr_d1 == 4'b0")
    expect { prepare(path, profile: :reference, original: changed) }.to raise_error(ArgumentError)
  end

  it 'only converts reviewed invalid select results and records the exact line and literal' do
    original, = prepare('common/rtl/swrvr_clib.v', profile: :reference)
    body, changes = prepare('common/rtl/swrvr_clib.v')
    expect(changes.count { |kind, _| kind == :invalid_result }).to eq(22)
    expect(changes).to include([:invalid_result, a_string_including('580', "1'bx")])
    expect(body).to include('always_latch')
    expect(original).not_to include('always_latch')
    expect(body.lines[579]).to eq(original.lines[579].sub("1'bx", "1'b0"))
    original.lines[579].tap do |line|
      changed = original.sub(line, "if (in1 === 1'bx) dout = in0;\n")
      expect { prepare('common/rtl/swrvr_clib.v', original: changed) }.to raise_error(ArgumentError)
    end
  end

  it 'keeps the writeback state machine after excluding the non-synthesizable assertion' do
    body, changes = prepare('sparc/ifu/rtl/sparc_ifu_thrfsm.v')
    expect(body).not_to include('$error')
    expect(body).to include('if (rst_thread)', 'else if (nuke_thread)')
    expect(changes).to include([:monitor, a_string_including('175')])
  end

  it 'distinguishes invalid TLB readback from persistent matching-row corruption' do
    staged, changes = prepare('srams/rtl/bw_r_tlb.v')
    expect(changes).to include(
      [:invalid_result, a_string_including('1453', 'multiple hits', 'matching rows')],
      [:invalid_result, a_string_including('1455', 'miss', 'multiple hits')]
    )
    expect(staged.lines[1452]).to include("tte_data_ram[k] <= 43'b0")
    expect(staged.lines[1454]).to include("rd_tte_data[42:0] <= 43'b0")
  end

  it 'makes reviewed memory reads sensitive to the array and keeps the original event lists' do
    reads = { 'bw_r_tlb' => [1519, 'tte_tag_ram'], 'bw_r_icd' => [627, 'icdata_ary'],
              'bw_r_idct' => [284, 'ictag_ary'], 'bw_r_dcm' => [384, 'addr_array'] }
    reads.each do |name, (line, memory)|
      path = "srams/rtl/#{name}.v"
      original, = prepare(path, profile: :reference)
      staged, changes = prepare(path)
      expect(original.lines[line - 1]).to include('/*memory or*/')
      expect(staged.lines[line - 1].strip).to eq('always @*')
      expect(changes).to include([:memory, a_string_including(line.to_s, memory)])
    end
  end

  it 'holds the four integer read ports without replacing a different high-phase assignment' do
    path = 'srams/rtl/bw_r_irf.v'
    original, = prepare(path, profile: :reference)
    staged, changes = prepare(path)
    [2323, 2346, 2364, 2386].each do |line|
      expect(staged.lines[line - 1]).to include('always @(negedge clk)')
      expect(changes).to include([:memory, a_string_including(line.to_s, 'high-phase X')])
    end
    altered = original.sub("if (clk) irf_byp_rs1_data_d <= {72{1'bx}};", "if (clk) irf_byp_rs1_data_d <= 72'h1;")
    expect { prepare(path, original: altered) }.to raise_error(ArgumentError, /integer read/)
  end

  it 'records the exclusions for X-enabled JBI reads and cross-clock address collisions' do
    { 65 => [265, 279], 81 => [260, 272] }.each do |width, (read, collision)|
      _, changes = prepare("srams/rtl/bw_rf_16x#{width}.v")
      expect(changes).to include(
        [:invalid_result, a_string_including("Line #{read}", 'unknown read enable')],
        [:invalid_result, a_string_including("Line #{collision}", 'collision')]
      )
    end
  end
end
