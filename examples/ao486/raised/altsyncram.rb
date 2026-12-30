# frozen_string_literal: true

# models/altsyncram.v:3 (fixed configuration)
class Altsyncram < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "altsyncram"
  end

  BYTE_WIDTH_A = 8

  input :address_a, width: 10
  input :address_b, width: 10
  input :clock0
  input :clock1
  input :clocken0
  input :clocken1
  input :clocken2
  input :clocken3
  input :data_a, width: 32
  input :data_b, width: 32
  input :byteena_a, width: 4
  input :byteena_b
  input :wren_a
  input :wren_b
  input :aclr0
  input :aclr1
  input :addressstall_a
  input :addressstall_b
  input :rden_a
  input :rden_b
  output :q_a, width: 32
  output :q_b, width: 32
  output :eccstatus

  wire :q_a_word, width: 32
  wire :q_b_word, width: 32
  wire :address_b_reg_clock0, width: 10
  wire :address_b_reg_clock1, width: 10
  wire :cleared, width: 1024
  wire :write_a
  wire :prior_word_a, width: 32
  wire :next_word_a, width: 32
  wire :mem_write_en

  memory :mem, depth: 1024, width: 32
  sync_write :mem, clock: :clock0, enable: :mem_write_en,
             addr: :address_a, data: :next_word_a

  sequential clock: :clock0, reset: :aclr0, reset_active_low: false,
             reset_values: { cleared: 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, address_b_reg_clock0: 0 } do
    cleared <= mux(write_a, ((cleared & (~(lit(1, width: 1024) << address_a))) | (lit(0, width: 1024) << address_a)), cleared)
    address_b_reg_clock0 <= mux((clocken0 & (~addressstall_b)), address_b, address_b_reg_clock0)
  end

  sequential clock: :clock1, reset: :aclr1, reset_active_low: false,
             reset_values: { address_b_reg_clock1: 0 } do
    address_b_reg_clock1 <= address_b_reg_clock1
  end

  behavior do
    write_a <= ((clocken0 & (~addressstall_a)) & wren_a)
    prior_word_a <= mux(((cleared >> address_a)[0] == lit(1, width: 1)), lit(0, width: 32), mem_read_expr(:mem, address_a, width: 32))
    _next_word_a_1 = cat(
      mux(byteena_a[0], cat(prior_word_a[31..8], data_a[7..0]), prior_word_a)[31..16], data_a[15..8],
      mux(byteena_a[0], cat(prior_word_a[31..8], data_a[7..0]), prior_word_a)[7..0]
    )
    _next_word_a_2 = mux(byteena_a[1], _next_word_a_1, mux(byteena_a[0], cat(prior_word_a[31..8], data_a[7..0]), prior_word_a))
    _next_word_a_3 = mux(byteena_a[2], cat(_next_word_a_2[31..24], data_a[23..16], _next_word_a_2[15..0]), _next_word_a_2)
    next_word_a <= mux(byteena_a[3], cat(data_a[31..24], _next_word_a_3[23..0]), _next_word_a_3)
    mem_write_en <= ((aclr0 != lit(1, width: 1)) & write_a)
    q_a_word <= mux(((clocken2 & (~addressstall_a)) & rden_a), mux(write_a, next_word_a, prior_word_a), lit(0, width: 32))
    _q_b_word_4 = mux(((cleared >> address_b_reg_clock0)[0] == lit(1, width: 1)), lit(0, width: 32), mem_read_expr(:mem, address_b_reg_clock0, width: 32))
    q_b_word <= mux(((clocken3 & (~addressstall_b)) & rden_b), _q_b_word_4, lit(0, width: 32))
    q_a <= q_a_word
    q_b <= q_b_word
    eccstatus <= lit(0, width: 1)
  end
end
