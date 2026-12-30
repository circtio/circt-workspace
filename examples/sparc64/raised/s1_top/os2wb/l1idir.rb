# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# os2wb/l1idir.v:1 (fixed configuration)
class L1idir < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "l1idir"
  end

  input :clk
  input :reset
  input :index, width: 7
  input :way, width: 2
  input :tag, width: 28
  input :strobe
  input :query
  input :allocate
  input :deallocate
  input :invalidate
  output :hit, width: 3
  output :ready

  wire :tag_d, width: 28
  wire :addr, width: 7
  wire :we, width: 4
  wire :re, width: 4
  wire :di, width: 29
  wire :do0, width: 29
  wire :do1, width: 29
  wire :do2, width: 29
  wire :do3, width: 29
  wire :query_d
  wire :deallocate_d
  wire :query_d1
  wire :deallocate_d1
  wire :hitvect, width: 4
  wire :state, width: 3
  wire :icache01_enable
  wire :icache01_wren_a
  wire :icache01_address_a, width: 8
  wire :icache01_wren_b
  wire :icache01_address_b, width: 8
  wire :icache23_enable
  wire :icache23_wren_a
  wire :icache23_address_a, width: 8
  wire :icache23_wren_b
  wire :icache23_address_b, width: 8

  instance :icache01, Cachedir
  port :clk => [:icache01, :clock]
  port :icache01_enable => [:icache01, :enable]
  port :icache01_wren_a => [:icache01, :wren_a]
  port :icache01_address_a => [:icache01, :address_a]
  port :di => [:icache01, :data_a]
  port [:icache01, :q_a] => :do0
  port :icache01_wren_b => [:icache01, :wren_b]
  port :icache01_address_b => [:icache01, :address_b]
  port :di => [:icache01, :data_b]
  port [:icache01, :q_b] => :do1

  instance :icache23, Cachedir
  port :clk => [:icache23, :clock]
  port :icache23_enable => [:icache23, :enable]
  port :icache23_wren_a => [:icache23, :wren_a]
  port :icache23_address_a => [:icache23, :address_a]
  port :di => [:icache23, :data_a]
  port [:icache23, :q_a] => :do2
  port :icache23_wren_b => [:icache23, :wren_b]
  port :icache23_address_b => [:icache23, :address_b]
  port :di => [:icache23, :data_b]
  port [:icache23, :q_b] => :do3

  sequential clock: :clk do
    tag_d <= mux(strobe, mux((query | deallocate), tag, tag_d), tag_d)
  end

  sequential clock: :clk do
    query_d <= (query & strobe)
    deallocate_d <= (deallocate & strobe)
    query_d1 <= query_d
    deallocate_d1 <= deallocate_d
  end

  sequential clock: :clk, reset: :reset, reset_active_low: false,
             reset_values: { state: 0, ready: 0 } do
    _addr_1 = mux(strobe, mux(invalidate, index, mux(allocate, index, mux(deallocate, index, mux(query, index, addr)))), addr)
    _addr_2 = case_expr(state, {
      0 => lit(0, width: 7),
      1 => (addr.resize(32) + lit(1, width: 32)).resize(32).resize(7),
      2 => _addr_1
    }, default: addr, width: 7)
    addr <= mux(reset, addr, _addr_2)
    _di_3 = mux(strobe, mux(invalidate, lit(0x10000000, width: 29), mux(allocate, cat(tag, lit(0, width: 1)), di)), di)
    _di_4 = case_expr(state, {
      0 => lit(0x10000000, width: 29),
      1 => di,
      2 => _di_3,
      3 => di,
      4 => lit(0x10000000, width: 29)
    }, default: di, width: 29)
    di <= mux(reset, di, _di_4)
    _we_5 = case_expr(way, {
      0 => lit(1, width: 4),
      1 => lit(2, width: 4),
      2 => lit(4, width: 4)
    }, default: lit(8, width: 4), width: 4)
    _we_6 = case_expr(state, {
      0 => lit(15, width: 4),
      1 => mux((addr == lit(127, width: 7)), lit(0, width: 4), we),
      2 => mux(strobe, mux(invalidate, lit(15, width: 4), mux(allocate, _we_5, lit(0, width: 4))), we),
      3 => we,
      4 => hitvect
    }, default: we, width: 4)
    we <= mux(reset, we, _we_6)
    _state_7 = mux(strobe, mux(invalidate, state, mux(allocate, state, mux(deallocate, lit(3, width: 3), state))), state)
    state <= case_expr(state, {
      0 => lit(1, width: 3),
      1 => mux((addr == lit(127, width: 7)), lit(2, width: 3), state),
      2 => _state_7,
      3 => lit(4, width: 3),
      4 => lit(2, width: 3)
    }, default: state, width: 3)
    ready <= case_expr(state, {
      0 => ready,
      1 => mux((addr == lit(127, width: 7)), lit(1, width: 1), ready)
    }, default: ready, width: 1)
    _re_8 = mux(allocate, re, mux(deallocate, lit(15, width: 4), mux(query, lit(15, width: 4), lit(0, width: 4))))
    _re_9 = case_expr(state, {
      0 => re,
      1 => re,
      2 => mux(strobe, mux(invalidate, re, _re_8), re),
      3 => re,
      4 => lit(0, width: 4)
    }, default: re, width: 4)
    re <= mux(reset, re, _re_9)
  end

  sequential clock: :clk do
    _hit_10 = case_expr(hitvect, {
      1 => lit(4, width: 3),
      2 => lit(5, width: 3),
      4 => lit(6, width: 3),
      8 => lit(7, width: 3)
    }, default: lit(0, width: 3), width: 3)
    hit <= mux((query_d1 | deallocate_d1), _hit_10, mux(strobe, lit(0, width: 3), hit))
  end

  behavior do
    hitvect <= cat((do3[28..1] == tag_d), (do2[28..1] == tag_d), (do1[28..1] == tag_d), (do0[28..1] == tag_d))
    icache01_enable <= (((we[0] | re[0]) | we[1]) | re[1])
    icache01_wren_a <= we[0]
    icache01_address_a <= cat(lit(0, width: 1), addr)
    icache01_wren_b <= we[1]
    icache01_address_b <= cat(lit(1, width: 1), addr)
    icache23_enable <= (((we[2] | re[2]) | we[3]) | re[3])
    icache23_wren_a <= we[2]
    icache23_address_a <= cat(lit(0, width: 1), addr)
    icache23_wren_b <= we[3]
    icache23_address_b <= cat(lit(1, width: 1), addr)
  end
end
