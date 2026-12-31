# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomRAS.sv:46 (fixed configuration)
class BoomRas < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomRAS"
  end

  input :clock
  input :io_read_idx, width: 5
  output :io_read_addr, width: 40
  input :io_write_valid
  input :io_write_idx, width: 5
  input :io_write_addr, width: 40

  wire :ras_0, width: 40
  wire :ras_1, width: 40
  wire :ras_2, width: 40
  wire :ras_3, width: 40
  wire :ras_4, width: 40
  wire :ras_5, width: 40
  wire :ras_6, width: 40
  wire :ras_7, width: 40
  wire :ras_8, width: 40
  wire :ras_9, width: 40
  wire :ras_10, width: 40
  wire :ras_11, width: 40
  wire :ras_12, width: 40
  wire :ras_13, width: 40
  wire :ras_14, width: 40
  wire :ras_15, width: 40
  wire :ras_16, width: 40
  wire :ras_17, width: 40
  wire :ras_18, width: 40
  wire :ras_19, width: 40
  wire :ras_20, width: 40
  wire :ras_21, width: 40
  wire :ras_22, width: 40
  wire :ras_23, width: 40
  wire :ras_24, width: 40
  wire :ras_25, width: 40
  wire :ras_26, width: 40
  wire :ras_27, width: 40
  wire :ras_28, width: 40
  wire :ras_29, width: 40
  wire :ras_30, width: 40
  wire :ras_31, width: 40
  wire :io_read_addr_REG
  wire :io_read_addr_REG_1, width: 40
  wire :io_read_addr_REG_2, width: 40
  wire :_GEN, width: 1280

  sequential clock: :clock do
    ras_0 <= mux((io_write_valid & (io_write_idx == lit(0, width: 5))), io_write_addr, ras_0)
    ras_1 <= mux((io_write_valid & (io_write_idx == lit(1, width: 5))), io_write_addr, ras_1)
    ras_2 <= mux((io_write_valid & (io_write_idx == lit(2, width: 5))), io_write_addr, ras_2)
    ras_3 <= mux((io_write_valid & (io_write_idx == lit(3, width: 5))), io_write_addr, ras_3)
    ras_4 <= mux((io_write_valid & (io_write_idx == lit(4, width: 5))), io_write_addr, ras_4)
    ras_5 <= mux((io_write_valid & (io_write_idx == lit(5, width: 5))), io_write_addr, ras_5)
    ras_6 <= mux((io_write_valid & (io_write_idx == lit(6, width: 5))), io_write_addr, ras_6)
    ras_7 <= mux((io_write_valid & (io_write_idx == lit(7, width: 5))), io_write_addr, ras_7)
    ras_8 <= mux((io_write_valid & (io_write_idx == lit(8, width: 5))), io_write_addr, ras_8)
    ras_9 <= mux((io_write_valid & (io_write_idx == lit(9, width: 5))), io_write_addr, ras_9)
    ras_10 <= mux((io_write_valid & (io_write_idx == lit(10, width: 5))), io_write_addr, ras_10)
    ras_11 <= mux((io_write_valid & (io_write_idx == lit(11, width: 5))), io_write_addr, ras_11)
    ras_12 <= mux((io_write_valid & (io_write_idx == lit(12, width: 5))), io_write_addr, ras_12)
    ras_13 <= mux((io_write_valid & (io_write_idx == lit(13, width: 5))), io_write_addr, ras_13)
    ras_14 <= mux((io_write_valid & (io_write_idx == lit(14, width: 5))), io_write_addr, ras_14)
    ras_15 <= mux((io_write_valid & (io_write_idx == lit(15, width: 5))), io_write_addr, ras_15)
    ras_16 <= mux((io_write_valid & (io_write_idx == lit(16, width: 5))), io_write_addr, ras_16)
    ras_17 <= mux((io_write_valid & (io_write_idx == lit(17, width: 5))), io_write_addr, ras_17)
    ras_18 <= mux((io_write_valid & (io_write_idx == lit(18, width: 5))), io_write_addr, ras_18)
    ras_19 <= mux((io_write_valid & (io_write_idx == lit(19, width: 5))), io_write_addr, ras_19)
    ras_20 <= mux((io_write_valid & (io_write_idx == lit(20, width: 5))), io_write_addr, ras_20)
    ras_21 <= mux((io_write_valid & (io_write_idx == lit(21, width: 5))), io_write_addr, ras_21)
    ras_22 <= mux((io_write_valid & (io_write_idx == lit(22, width: 5))), io_write_addr, ras_22)
    ras_23 <= mux((io_write_valid & (io_write_idx == lit(23, width: 5))), io_write_addr, ras_23)
    ras_24 <= mux((io_write_valid & (io_write_idx == lit(24, width: 5))), io_write_addr, ras_24)
    ras_25 <= mux((io_write_valid & (io_write_idx == lit(25, width: 5))), io_write_addr, ras_25)
    ras_26 <= mux((io_write_valid & (io_write_idx == lit(26, width: 5))), io_write_addr, ras_26)
    ras_27 <= mux((io_write_valid & (io_write_idx == lit(27, width: 5))), io_write_addr, ras_27)
    ras_28 <= mux((io_write_valid & (io_write_idx == lit(28, width: 5))), io_write_addr, ras_28)
    ras_29 <= mux((io_write_valid & (io_write_idx == lit(29, width: 5))), io_write_addr, ras_29)
    ras_30 <= mux((io_write_valid & (io_write_idx == lit(30, width: 5))), io_write_addr, ras_30)
    ras_31 <= mux((io_write_valid & reduce_and(io_write_idx)), io_write_addr, ras_31)
    io_read_addr_REG <= (io_write_valid & (io_write_idx == io_read_idx))
    io_read_addr_REG_1 <= io_write_addr
    io_read_addr_REG_2 <= (_GEN >> (io_read_idx.resize(12) * lit(40, width: 12)).resize(12))[39..0]
  end

  behavior do
    _GEN <= cat(
      ras_31, ras_30, ras_29, ras_28, ras_27, ras_26, ras_25, ras_24, ras_23, ras_22, ras_21, ras_20,
      ras_19, ras_18, ras_17, ras_16, ras_15, ras_14, ras_13, ras_12, ras_11, ras_10, ras_9, ras_8,
      ras_7, ras_6, ras_5, ras_4, ras_3, ras_2, ras_1, ras_0
    )
    io_read_addr <= mux(io_read_addr_REG, io_read_addr_REG_1, io_read_addr_REG_2)
  end
end
