# frozen_string_literal: true

# models/altdpram.v:3 (fixed configuration)
class Altdpram1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential
  include RHDL::DSL::Memory

  def self.verilog_module_name
    "altdpram_1"
  end

  input :inclock
  input :outclock
  input :data, width: 20
  input :rdaddress, width: 7
  input :wraddress, width: 7
  input :wren
  output :q, width: 20
  input :aclr
  input :byteena
  input :inclocken
  input :outclocken
  input :rdaddressstall
  input :rden
  input :sclr
  input :wraddressstall

  wire :read_word, width: 20
  wire :write_data_reg, width: 20
  wire :write_address_reg, width: 7
  wire :write_enable_reg
  wire :write_byteena_reg
  wire :cleared, width: 128
  wire :effective_aclr
  wire :effective_sclr
  wire :effective_inclocken
  wire :effective_outclocken
  wire :effective_rdaddressstall
  wire :effective_wraddressstall
  wire :effective_rden
  wire :effective_byteena
  wire :effective_write_address, width: 7
  wire :advance
  wire :commit_write
  wire :prior_word, width: 20
  wire :next_word, width: 20
  wire :mem_write_en

  memory :mem, depth: 128, width: 20
  sync_write :mem, clock: :inclock, enable: :mem_write_en,
             addr: :effective_write_address, data: :next_word

  sequential clock: :inclock, reset: :aclr, reset_active_low: false,
             reset_values: { cleared: 0xffffffffffffffffffffffffffffffff, write_data_reg: 0, write_address_reg: 0, write_enable_reg: 0, write_byteena_reg: 1 } do
    _cleared_1 = ((cleared & (~(lit(1, width: 128) << effective_write_address))) | (lit(0, width: 128) << effective_write_address))
    cleared <= mux(effective_sclr, lit(0xffffffffffffffffffffffffffffffff, width: 128), mux(advance, mux(write_enable_reg, _cleared_1, cleared), cleared))
    write_data_reg <= mux(effective_sclr, lit(0, width: 20), mux(advance, data, write_data_reg))
    write_address_reg <= mux(effective_sclr, lit(0, width: 7), mux(advance, wraddress, write_address_reg))
    write_enable_reg <= mux(effective_sclr, lit(0, width: 1), mux(advance, wren, write_enable_reg))
    write_byteena_reg <= mux(effective_sclr, lit(1, width: 1), mux(advance, effective_byteena, write_byteena_reg))
  end

  behavior do
    effective_aclr <= (aclr == lit(1, width: 1))
    effective_sclr <= (sclr == lit(1, width: 1))
    effective_inclocken <= (~(inclocken == lit(0, width: 1)))
    effective_outclocken <= (~(outclocken == lit(0, width: 1)))
    effective_rdaddressstall <= (rdaddressstall == lit(1, width: 1))
    effective_wraddressstall <= (wraddressstall == lit(1, width: 1))
    effective_rden <= (~(rden == lit(0, width: 1)))
    effective_write_address <= write_address_reg
    effective_byteena <= (~(byteena == lit(0, width: 1)))
    advance <= (effective_inclocken & (~effective_wraddressstall))
    commit_write <= (advance & write_enable_reg)
    prior_word <= mux(((cleared >> effective_write_address)[0] == lit(1, width: 1)), lit(0, width: 20), mem_read_expr(:mem, effective_write_address, width: 20))
    next_word <= write_data_reg
    mem_write_en <= (((~effective_aclr) & (~effective_sclr)) & commit_write)
    _read_word_2 = mux(((cleared >> rdaddress)[0] == lit(1, width: 1)), lit(0, width: 20), mem_read_expr(:mem, rdaddress, width: 20))
    read_word <= mux(((effective_outclocken & (~effective_rdaddressstall)) & effective_rden), mux((commit_write & (rdaddress == effective_write_address)), next_word, _read_word_2), lit(0, width: 20))
    q <= read_word
  end
end
