# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# os2wb/l1ddir.v:1 (fixed configuration)
class L1ddir < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "l1ddir"
  end

  input :clk
  input :reset
  input :index, width: 7
  input :way, width: 2
  input :tag, width: 29
  input :strobe
  input :query
  input :allocate
  input :deallocate
  input :dualdealloc
  input :invalidate
  output :hit0, width: 3
  output :hit1, width: 3
  output :ready

  wire :tag_d, width: 29
  wire :addr0, width: 7
  wire :addr1, width: 6
  wire :we0, width: 4
  wire :we1, width: 4
  wire :re, width: 4
  wire :di, width: 29
  wire :dualdealloc_d
  wire :do0_0, width: 29
  wire :do1_0, width: 29
  wire :do2_0, width: 29
  wire :do3_0, width: 29
  wire :do0_1, width: 29
  wire :do1_1, width: 29
  wire :do2_1, width: 29
  wire :do3_1, width: 29
  wire :query_d
  wire :deallocate_d
  wire :query_d1
  wire :deallocate_d1
  wire :hitvect0, width: 4
  wire :hitvect1, width: 4
  wire :state, width: 3
  wire :dcache0_enable
  wire :dcache0_wren_a
  wire :dcache0_address_a, width: 8
  wire :dcache0_wren_b
  wire :dcache0_address_b, width: 8
  wire :dcache0_data_b, width: 29
  wire :dcache1_enable
  wire :dcache1_wren_a
  wire :dcache1_address_a, width: 8
  wire :dcache1_wren_b
  wire :dcache1_address_b, width: 8
  wire :dcache1_data_b, width: 29
  wire :dcache2_enable
  wire :dcache2_wren_a
  wire :dcache2_address_a, width: 8
  wire :dcache2_wren_b
  wire :dcache2_address_b, width: 8
  wire :dcache2_data_b, width: 29
  wire :dcache3_enable
  wire :dcache3_wren_a
  wire :dcache3_address_a, width: 8
  wire :dcache3_wren_b
  wire :dcache3_address_b, width: 8
  wire :dcache3_data_b, width: 29

  instance :dcache0, Cachedir
  port :clk => [:dcache0, :clock]
  port :dcache0_enable => [:dcache0, :enable]
  port :dcache0_wren_a => [:dcache0, :wren_a]
  port :dcache0_address_a => [:dcache0, :address_a]
  port :di => [:dcache0, :data_a]
  port [:dcache0, :q_a] => :do0_0
  port :dcache0_wren_b => [:dcache0, :wren_b]
  port :dcache0_address_b => [:dcache0, :address_b]
  port :dcache0_data_b => [:dcache0, :data_b]
  port [:dcache0, :q_b] => :do0_1

  instance :dcache1, Cachedir
  port :clk => [:dcache1, :clock]
  port :dcache1_enable => [:dcache1, :enable]
  port :dcache1_wren_a => [:dcache1, :wren_a]
  port :dcache1_address_a => [:dcache1, :address_a]
  port :di => [:dcache1, :data_a]
  port [:dcache1, :q_a] => :do1_0
  port :dcache1_wren_b => [:dcache1, :wren_b]
  port :dcache1_address_b => [:dcache1, :address_b]
  port :dcache1_data_b => [:dcache1, :data_b]
  port [:dcache1, :q_b] => :do1_1

  instance :dcache2, Cachedir
  port :clk => [:dcache2, :clock]
  port :dcache2_enable => [:dcache2, :enable]
  port :dcache2_wren_a => [:dcache2, :wren_a]
  port :dcache2_address_a => [:dcache2, :address_a]
  port :di => [:dcache2, :data_a]
  port [:dcache2, :q_a] => :do2_0
  port :dcache2_wren_b => [:dcache2, :wren_b]
  port :dcache2_address_b => [:dcache2, :address_b]
  port :dcache2_data_b => [:dcache2, :data_b]
  port [:dcache2, :q_b] => :do2_1

  instance :dcache3, Cachedir
  port :clk => [:dcache3, :clock]
  port :dcache3_enable => [:dcache3, :enable]
  port :dcache3_wren_a => [:dcache3, :wren_a]
  port :dcache3_address_a => [:dcache3, :address_a]
  port :di => [:dcache3, :data_a]
  port [:dcache3, :q_a] => :do3_0
  port :dcache3_wren_b => [:dcache3, :wren_b]
  port :dcache3_address_b => [:dcache3, :address_b]
  port :dcache3_data_b => [:dcache3, :data_b]
  port [:dcache3, :q_b] => :do3_1

  sequential clock: :clk do
    tag_d <= mux(strobe, mux((query | deallocate), tag, tag_d), tag_d)
    dualdealloc_d <= mux(strobe, mux((query | deallocate), dualdealloc, dualdealloc_d), dualdealloc_d)
  end

  sequential clock: :clk do
    query_d <= (query & strobe)
    deallocate_d <= (deallocate & strobe)
    query_d1 <= query_d
    deallocate_d1 <= deallocate_d
  end

  sequential clock: :clk, reset: :reset, reset_active_low: false,
             reset_values: { state: 0, ready: 0 } do
    _addr0_1 = mux(deallocate, mux(dualdealloc, cat(index[6..1], lit(0, width: 1)), index), mux(query, index, addr0))
    _addr0_2 = case_expr(state, {
      0 => lit(0, width: 7),
      1 => (addr0.resize(32) + lit(2, width: 32)).resize(32).resize(7),
      2 => mux(strobe, mux(invalidate, index, mux(allocate, index, _addr0_1)), addr0)
    }, default: addr0, width: 7)
    addr0 <= mux(reset, addr0, _addr0_2)
    _addr1_3 = mux(invalidate, addr1, mux(allocate, addr1, mux(deallocate, mux(dualdealloc, index[6..1], addr1), addr1)))
    _addr1_4 = case_expr(state, {
      0 => lit(0, width: 6),
      1 => (addr1.resize(32) + lit(1, width: 32)).resize(32).resize(6),
      2 => mux(strobe, _addr1_3, addr1)
    }, default: addr1, width: 6)
    addr1 <= mux(reset, addr1, _addr1_4)
    _di_5 = case_expr(state, {
      0 => lit(0x10000000, width: 29),
      1 => di,
      2 => mux(strobe, mux(invalidate, lit(0x10000000, width: 29), mux(allocate, tag, di)), di),
      3 => di,
      4 => lit(0x10000000, width: 29)
    }, default: di, width: 29)
    di <= mux(reset, di, _di_5)
    _we0_6 = case_expr(way, {
      0 => lit(1, width: 4),
      1 => lit(2, width: 4),
      2 => lit(4, width: 4)
    }, default: lit(8, width: 4), width: 4)
    _we0_7 = case_expr(state, {
      0 => lit(15, width: 4),
      1 => mux((addr0 == lit(126, width: 7)), lit(0, width: 4), we0),
      2 => mux(strobe, mux(invalidate, lit(15, width: 4), mux(allocate, _we0_6, lit(0, width: 4))), we0),
      3 => we0,
      4 => hitvect0
    }, default: we0, width: 4)
    we0 <= mux(reset, we0, _we0_7)
    _we1_8 = case_expr(state, {
      0 => lit(15, width: 4),
      1 => mux((addr0 == lit(126, width: 7)), lit(0, width: 4), we1),
      2 => mux(strobe, lit(0, width: 4), we1),
      3 => we1,
      4 => mux(dualdealloc_d, hitvect1, lit(0, width: 4))
    }, default: we1, width: 4)
    we1 <= mux(reset, we1, _we1_8)
    _state_9 = mux(strobe, mux(invalidate, state, mux(allocate, state, mux(deallocate, lit(3, width: 3), state))), state)
    state <= case_expr(state, {
      0 => lit(1, width: 3),
      1 => mux((addr0 == lit(126, width: 7)), lit(2, width: 3), state),
      2 => _state_9,
      3 => lit(4, width: 3),
      4 => lit(2, width: 3)
    }, default: state, width: 3)
    ready <= case_expr(state, {
      0 => ready,
      1 => mux((addr0 == lit(126, width: 7)), lit(1, width: 1), ready)
    }, default: ready, width: 1)
    _re_10 = mux(allocate, re, mux(deallocate, lit(15, width: 4), mux(query, lit(15, width: 4), lit(0, width: 4))))
    _re_11 = case_expr(state, {
      0 => re,
      1 => re,
      2 => mux(strobe, mux(invalidate, re, _re_10), re),
      3 => re,
      4 => lit(0, width: 4)
    }, default: re, width: 4)
    re <= mux(reset, re, _re_11)
  end

  sequential clock: :clk do
    _hit0_12 = case_expr(hitvect0, {
      1 => lit(4, width: 3),
      2 => lit(5, width: 3),
      4 => lit(6, width: 3),
      8 => lit(7, width: 3)
    }, default: lit(0, width: 3), width: 3)
    hit0 <= mux((query_d1 | deallocate_d1), _hit0_12, mux(strobe, lit(0, width: 3), hit0))
    _hit1_13 = case_expr(hitvect1, {
      1 => lit(4, width: 3),
      2 => lit(5, width: 3),
      4 => lit(6, width: 3),
      8 => lit(7, width: 3)
    }, default: lit(0, width: 3), width: 3)
    hit1 <= mux((query_d1 | deallocate_d1), mux((dualdealloc_d & deallocate_d1), _hit1_13, lit(0, width: 3)), mux(strobe, lit(0, width: 3), hit1))
  end

  behavior do
    hitvect0 <= cat((do3_0 == tag_d), (do2_0 == tag_d), (do1_0 == tag_d), (do0_0 == tag_d))
    hitvect1 <= cat((do3_1 == tag_d), (do2_1 == tag_d), (do1_1 == tag_d), (do0_1 == tag_d))
    dcache0_enable <= ((we0[0] | we1[0]) | re[0])
    dcache0_wren_a <= we0[0]
    dcache0_address_a <= cat(lit(0, width: 1), addr0)
    dcache0_wren_b <= we1[0]
    dcache0_address_b <= cat(lit(0, width: 1), addr1, lit(1, width: 1))
    dcache0_data_b <= lit(0x10000000, width: 29)
    dcache1_enable <= ((we0[1] | we1[1]) | re[1])
    dcache1_wren_a <= we0[1]
    dcache1_address_a <= cat(lit(0, width: 1), addr0)
    dcache1_wren_b <= we1[1]
    dcache1_address_b <= cat(lit(0, width: 1), addr1, lit(1, width: 1))
    dcache1_data_b <= lit(0x10000000, width: 29)
    dcache2_enable <= ((we0[2] | we1[2]) | re[2])
    dcache2_wren_a <= we0[2]
    dcache2_address_a <= cat(lit(0, width: 1), addr0)
    dcache2_wren_b <= we1[2]
    dcache2_address_b <= cat(lit(0, width: 1), addr1, lit(1, width: 1))
    dcache2_data_b <= lit(0x10000000, width: 29)
    dcache3_enable <= ((we0[3] | we1[3]) | re[3])
    dcache3_wren_a <= we0[3]
    dcache3_address_a <= cat(lit(0, width: 1), addr0)
    dcache3_wren_b <= we1[3]
    dcache3_address_b <= cat(lit(0, width: 1), addr1, lit(1, width: 1))
    dcache3_data_b <= lit(0x10000000, width: 29)
  end
end
