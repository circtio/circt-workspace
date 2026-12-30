# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# os2wb/l1dir.v:1 (fixed configuration)
class L1dir < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "l1dir"
  end

  input :clk
  input :reset
  input :cpu
  input :strobe
  input :way, width: 2
  input :address, width: 40
  input :load
  input :ifill
  input :store
  input :cas
  input :swap
  input :strload
  input :strstore
  input :cacheable
  input :prefetch
  input :invalidate
  input :blockstore
  output :inval_vect0, width: 112
  output :inval_vect1, width: 112
  output :othercachehit, width: 2
  output :othercpuhit, width: 2
  output :wayval0, width: 2
  output :wayval1, width: 2
  output :ready

  wire :rdy, width: 4
  wire :dquery0
  wire :dquery1
  wire :dalloc0
  wire :dalloc1
  wire :ddealloc0
  wire :ddealloc1
  wire :iquery0
  wire :iquery1
  wire :ialloc0
  wire :ialloc1
  wire :idealloc0
  wire :idealloc1
  wire :cpu0_dhit0, width: 3
  wire :cpu0_dhit1, width: 3
  wire :cpu1_dhit0, width: 3
  wire :cpu1_dhit1, width: 3
  wire :cpu0_ihit, width: 3
  wire :cpu1_ihit, width: 3
  wire :invalidate_d
  wire :invalidate_i
  wire :ifill_d
  wire :load_d
  wire :cacheable_d
  wire :cpu_d
  wire :address_d, width: 40
  wire :strobe_d
  wire :strobe_d1
  wire :strobe_d2
  wire :ILA_DATA, width: 150
  wire :cpu0_ddir_index, width: 7
  wire :cpu0_ddir_tag, width: 29
  wire :cpu0_ddir_invalidate
  wire :cpu0_ddir_ready
  wire :cpu1_ddir_index, width: 7
  wire :cpu1_ddir_tag, width: 29
  wire :cpu1_ddir_invalidate
  wire :cpu1_ddir_ready
  wire :cpu0_idir_index, width: 7
  wire :cpu0_idir_tag, width: 28
  wire :cpu0_idir_invalidate
  wire :cpu0_idir_ready
  wire :cpu1_idir_index, width: 7
  wire :cpu1_idir_tag, width: 28
  wire :cpu1_idir_invalidate
  wire :cpu1_idir_ready
  wire :st2_inst_storage_enable
  wire :inval_vect0_3_0, width: 4
  wire :inval_vect0_7_4, width: 4
  wire :inval_vect0_34_32, width: 3
  wire :inval_vect0_37_35, width: 3
  wire :inval_vect0_59_56, width: 4
  wire :inval_vect0_63_60, width: 4
  wire :inval_vect0_90_88, width: 3
  wire :inval_vect0_93_91, width: 3
  wire :inval_vect1_34_32, width: 3
  wire :inval_vect1_37_35, width: 3
  wire :inval_vect1_90_88, width: 3
  wire :inval_vect1_93_91, width: 3
  wire :othercachehit_0_0
  wire :othercachehit_1_1
  wire :othercpuhit_0_0
  wire :othercpuhit_1_1
  wire :ILA_DATA_69_62, width: 8
  wire :ILA_DATA_75_70, width: 6
  wire :ILA_DATA_83_76, width: 8
  wire :ILA_DATA_89_84, width: 6
  wire :ILA_DATA_97_90, width: 8
  wire :ILA_DATA_103_98, width: 6
  wire :ILA_DATA_111_104, width: 8
  wire :ILA_DATA_117_112, width: 6

  instance :cpu0_ddir, L1ddir
  port :clk => [:cpu0_ddir, :clk]
  port :reset => [:cpu0_ddir, :reset]
  port :cpu0_ddir_index => [:cpu0_ddir, :index]
  port :way => [:cpu0_ddir, :way]
  port :cpu0_ddir_tag => [:cpu0_ddir, :tag]
  port :strobe => [:cpu0_ddir, :strobe]
  port :dquery0 => [:cpu0_ddir, :query]
  port :dalloc0 => [:cpu0_ddir, :allocate]
  port :ddealloc0 => [:cpu0_ddir, :deallocate]
  port :ifill => [:cpu0_ddir, :dualdealloc]
  port :cpu0_ddir_invalidate => [:cpu0_ddir, :invalidate]
  port [:cpu0_ddir, :hit0] => :cpu0_dhit0
  port [:cpu0_ddir, :hit1] => :cpu0_dhit1
  port [:cpu0_ddir, :ready] => :cpu0_ddir_ready

  instance :cpu1_ddir, L1ddir
  port :clk => [:cpu1_ddir, :clk]
  port :reset => [:cpu1_ddir, :reset]
  port :cpu1_ddir_index => [:cpu1_ddir, :index]
  port :way => [:cpu1_ddir, :way]
  port :cpu1_ddir_tag => [:cpu1_ddir, :tag]
  port :strobe => [:cpu1_ddir, :strobe]
  port :dquery1 => [:cpu1_ddir, :query]
  port :dalloc1 => [:cpu1_ddir, :allocate]
  port :ddealloc1 => [:cpu1_ddir, :deallocate]
  port :ifill => [:cpu1_ddir, :dualdealloc]
  port :cpu1_ddir_invalidate => [:cpu1_ddir, :invalidate]
  port [:cpu1_ddir, :hit0] => :cpu1_dhit0
  port [:cpu1_ddir, :hit1] => :cpu1_dhit1
  port [:cpu1_ddir, :ready] => :cpu1_ddir_ready

  instance :cpu0_idir, L1idir
  port :clk => [:cpu0_idir, :clk]
  port :reset => [:cpu0_idir, :reset]
  port :cpu0_idir_index => [:cpu0_idir, :index]
  port :way => [:cpu0_idir, :way]
  port :cpu0_idir_tag => [:cpu0_idir, :tag]
  port :strobe => [:cpu0_idir, :strobe]
  port :iquery0 => [:cpu0_idir, :query]
  port :ialloc0 => [:cpu0_idir, :allocate]
  port :idealloc0 => [:cpu0_idir, :deallocate]
  port :cpu0_idir_invalidate => [:cpu0_idir, :invalidate]
  port [:cpu0_idir, :hit] => :cpu0_ihit
  port [:cpu0_idir, :ready] => :cpu0_idir_ready

  instance :cpu1_idir, L1idir
  port :clk => [:cpu1_idir, :clk]
  port :reset => [:cpu1_idir, :reset]
  port :cpu1_idir_index => [:cpu1_idir, :index]
  port :way => [:cpu1_idir, :way]
  port :cpu1_idir_tag => [:cpu1_idir, :tag]
  port :strobe => [:cpu1_idir, :strobe]
  port :iquery1 => [:cpu1_idir, :query]
  port :ialloc1 => [:cpu1_idir, :allocate]
  port :idealloc1 => [:cpu1_idir, :deallocate]
  port :cpu1_idir_invalidate => [:cpu1_idir, :invalidate]
  port [:cpu1_idir, :hit] => :cpu1_ihit
  port [:cpu1_idir, :ready] => :cpu1_idir_ready

  instance :st2_inst, St2
  port :clk => [:st2_inst, :acq_clk]
  port :ILA_DATA => [:st2_inst, :acq_data_in]
  port :ILA_DATA => [:st2_inst, :acq_trigger_in]
  port :st2_inst_storage_enable => [:st2_inst, :storage_enable]

  sequential clock: :clk do
    strobe_d <= strobe
    strobe_d1 <= strobe_d
    strobe_d2 <= strobe_d1
  end

  sequential clock: :clk do
    ifill_d <= mux(strobe, ifill, ifill_d)
    load_d <= mux(strobe, load, load_d)
    cacheable_d <= mux(strobe, cacheable, cacheable_d)
    cpu_d <= mux(strobe, cpu, cpu_d)
    address_d <= mux(strobe, address, address_d)
  end

  behavior do
    dquery0 <= (((~cpu) & store) & (~blockstore))
    dquery1 <= ((cpu & store) & (~blockstore))
    dalloc0 <= (((((~cpu) & cacheable) & (~invalidate)) & load) & (~prefetch))
    dalloc1 <= ((((cpu & cacheable) & (~invalidate)) & load) & (~prefetch))
    _ddealloc0_1 = ((~cpu) & ((((((ifill & (~prefetch)) & (~invalidate)) | cas) | swap) | strstore) | (store & blockstore)))
    _ddealloc0_2 = ((((load & cacheable) & (~prefetch)) & (~invalidate)) | ((ifill & (~prefetch)) & (~invalidate)))
    ddealloc0 <= (_ddealloc0_1 | (cpu & (((((_ddealloc0_2 | store) | cas) | swap) | strload) | strstore)))
    _ddealloc1_3 = (cpu & ((((((ifill & (~prefetch)) & (~invalidate)) | cas) | swap) | strstore) | (store & blockstore)))
    ddealloc1 <= (_ddealloc1_3 | ((~cpu) & (((((_ddealloc0_2 | store) | cas) | swap) | strload) | strstore)))
    iquery0 <= lit(0, width: 1)
    iquery1 <= lit(0, width: 1)
    ialloc0 <= ((((~cpu) & cacheable) & (~invalidate)) & ifill)
    ialloc1 <= (((cpu & cacheable) & (~invalidate)) & ifill)
    _idealloc0_4 = ((~cpu) & (((((((load & cacheable) & (~prefetch)) & (~invalidate)) | store) | cas) | swap) | strstore))
    idealloc0 <= (_idealloc0_4 | (cpu & (((((_ddealloc0_2 | store) | cas) | swap) | strload) | strstore)))
    _idealloc1_5 = (cpu & (((((((load & cacheable) & (~prefetch)) & (~invalidate)) | store) | cas) | swap) | strstore))
    idealloc1 <= (_idealloc1_5 | ((~cpu) & (((((_ddealloc0_2 | store) | cas) | swap) | strload) | strstore)))
    invalidate_d <= (invalidate & load)
    invalidate_i <= (invalidate & ifill)
    _ready_6 = mux(((((~cpu0_ddir_ready) | (~cpu1_ddir_ready)) | (~cpu0_idir_ready)) | (~cpu1_idir_ready)), lit(0, width: 32), lit(1, width: 32))
    ready <= _ready_6.resize(1)
    wayval0 <= (((cpu0_dhit0[1..0] | cpu1_dhit0[1..0]) | cpu0_ihit[1..0]) | cpu1_ihit[1..0])
    wayval1 <= (cpu0_dhit1[1..0] | cpu1_dhit1[1..0])
    cpu0_ddir_index <= address[10..4]
    cpu0_ddir_tag <= address[39..11]
    cpu0_ddir_invalidate <= (invalidate_d & (~cpu))
    cpu1_ddir_index <= address[10..4]
    cpu1_ddir_tag <= address[39..11]
    cpu1_ddir_invalidate <= (invalidate_d & cpu)
    cpu0_idir_index <= address[11..5]
    cpu0_idir_tag <= address[39..12]
    cpu0_idir_invalidate <= (invalidate_i & (~cpu))
    cpu1_idir_index <= address[11..5]
    cpu1_idir_tag <= address[39..12]
    cpu1_idir_invalidate <= (invalidate_i & cpu)
    st2_inst_storage_enable <= (((strobe | strobe_d) | strobe_d1) | strobe_d2)
    inval_vect0_3_0 <= cat(
      wayval0, (cpu0_ihit[2] & (~address_d[5])),
      (cpu0_dhit0[2] & (address_d[5..4] == lit(0, width: 2)))
    )
    inval_vect0_7_4 <= cat(
      wayval0, (cpu1_ihit[2] & (~address_d[5])),
      (cpu1_dhit0[2] & (address_d[5..4] == lit(0, width: 2)))
    )
    inval_vect0_34_32 <= cat(wayval0, (cpu0_dhit0[2] & (address_d[5..4] == lit(1, width: 2))))
    inval_vect0_37_35 <= cat(wayval0, (cpu1_dhit0[2] & (address_d[5..4] == lit(1, width: 2))))
    inval_vect0_59_56 <= cat(
      wayval0, (cpu0_ihit[2] & address_d[5]), (cpu0_dhit0[2] & (address_d[5..4] == lit(2, width: 2)))
    )
    inval_vect0_63_60 <= cat(
      wayval0, (cpu1_ihit[2] & address_d[5]), (cpu1_dhit0[2] & (address_d[5..4] == lit(2, width: 2)))
    )
    inval_vect0_90_88 <= cat(wayval0, (cpu0_dhit0[2] & (address_d[5..4] == lit(3, width: 2))))
    inval_vect0_93_91 <= cat(wayval0, (cpu1_dhit0[2] & (address_d[5..4] == lit(3, width: 2))))
    inval_vect0 <= cat(
      lit(0, width: 18), inval_vect0_93_91, inval_vect0_90_88, lit(0, width: 24), inval_vect0_63_60,
      inval_vect0_59_56, lit(0, width: 18), inval_vect0_37_35, inval_vect0_34_32, lit(0, width: 24),
      inval_vect0_7_4, inval_vect0_3_0
    )
    inval_vect1_34_32 <= cat(wayval1, (cpu0_dhit1[2] & (address_d[5].resize(32) == lit(0, width: 32))))
    inval_vect1_37_35 <= cat(wayval1, (cpu1_dhit1[2] & (address_d[5].resize(32) == lit(0, width: 32))))
    inval_vect1_90_88 <= cat(wayval1, (cpu0_dhit1[2] & (address_d[5].resize(32) == lit(1, width: 32))))
    inval_vect1_93_91 <= cat(wayval1, (cpu1_dhit1[2] & (address_d[5].resize(32) == lit(1, width: 32))))
    inval_vect1 <= cat(
      lit(0, width: 18), inval_vect1_93_91, inval_vect1_90_88, lit(0, width: 24), lit(0, width: 4),
      lit(0, width: 4), lit(0, width: 18), inval_vect1_37_35, inval_vect1_34_32, lit(0, width: 24),
      lit(0, width: 4), lit(0, width: 4)
    )
    _othercachehit_0_0_7 = (((((~cpu_d) & ifill_d) & cpu0_dhit0[2]) | ((cpu_d & ifill_d) & cpu1_dhit0[2])) | ((((~cpu_d) & load_d) & cacheable_d) & cpu0_ihit[2]))
    othercachehit_0_0 <= (_othercachehit_0_0_7 | (((cpu_d & load_d) & cacheable_d) & cpu1_ihit[2]))
    othercachehit_1_1 <= ((((~cpu_d) & ifill_d) & cpu0_dhit1[2]) | ((cpu_d & ifill_d) & cpu1_dhit1[2]))
    othercachehit <= cat(othercachehit_1_1, othercachehit_0_0)
    othercpuhit_0_0 <= (((~cpu_d) & (cpu1_dhit0[2] | cpu1_ihit[2])) | (cpu_d & (cpu0_dhit0[2] | cpu0_ihit[2])))
    othercpuhit_1_1 <= ((((~cpu_d) & ifill_d) & cpu1_dhit1[2]) | ((cpu_d & ifill_d) & cpu0_dhit1[2]))
    othercpuhit <= cat(othercpuhit_1_1, othercpuhit_0_0)
    self.ILA_DATA_69_62 <= cat(inval_vect0_7_4, inval_vect0_3_0)
    self.ILA_DATA_75_70 <= cat(inval_vect0_37_35, inval_vect0_34_32)
    self.ILA_DATA_83_76 <= cat(inval_vect0_63_60, inval_vect0_59_56)
    self.ILA_DATA_89_84 <= cat(inval_vect0_93_91, inval_vect0_90_88)
    self.ILA_DATA_97_90 <= lit(0, width: 8)
    self.ILA_DATA_103_98 <= cat(inval_vect1_37_35, inval_vect1_34_32)
    self.ILA_DATA_111_104 <= lit(0, width: 8)
    self.ILA_DATA_117_112 <= cat(inval_vect1_93_91, inval_vect1_90_88)
    self.ILA_DATA <= cat(
      lit(0, width: 20), idealloc1, idealloc0, ialloc1, ialloc0, iquery1, iquery0, ddealloc1,
      ddealloc0, dalloc1, dalloc0, dquery1, dquery0, self.ILA_DATA_117_112, self.ILA_DATA_111_104,
      self.ILA_DATA_103_98, self.ILA_DATA_97_90, self.ILA_DATA_89_84, self.ILA_DATA_83_76,
      self.ILA_DATA_75_70, self.ILA_DATA_69_62, wayval1, wayval0, othercpuhit, othercachehit,
      blockstore, invalidate, prefetch, cacheable, strstore, strload, swap, cas, store, ifill, load,
      strobe, way, address
    )
    rdy <= cat(cpu1_idir_ready, cpu0_idir_ready, cpu1_ddir_ready, cpu0_ddir_ready)
  end
end
