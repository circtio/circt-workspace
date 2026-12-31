# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomDuplicatedDataArray.sv:46 (fixed configuration)
class BoomDuplicatedDataArray < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomDuplicatedDataArray"
  end

  input :clock
  input :io_read_0_valid
  input :io_read_0_bits_way_en, width: 4
  input :io_read_0_bits_addr, width: 12
  input :io_write_valid
  input :io_write_bits_way_en, width: 4
  input :io_write_bits_addr, width: 12
  input :io_write_bits_data, width: 64
  output :io_resp_0_0, width: 64
  output :io_resp_0_1, width: 64
  output :io_resp_0_2, width: 64
  output :io_resp_0_3, width: 64

  wire :_array_3_0_0_R0_data, width: 64
  wire :_array_2_0_0_R0_data, width: 64
  wire :_array_1_0_0_R0_data, width: 64
  wire :_array_0_0_0_R0_data, width: 64
  wire :io_resp_0_0_REG, width: 64
  wire :io_resp_0_1_REG, width: 64
  wire :io_resp_0_2_REG, width: 64
  wire :io_resp_0_3_REG, width: 64
  wire :array_0_0_0_R0_addr, width: 9
  wire :array_0_0_0_R0_en
  wire :array_0_0_0_W0_addr, width: 9
  wire :array_0_0_0_W0_en
  wire :array_1_0_0_R0_addr, width: 9
  wire :array_1_0_0_R0_en
  wire :array_1_0_0_W0_addr, width: 9
  wire :array_1_0_0_W0_en
  wire :array_2_0_0_R0_addr, width: 9
  wire :array_2_0_0_R0_en
  wire :array_2_0_0_W0_addr, width: 9
  wire :array_2_0_0_W0_en
  wire :array_3_0_0_R0_addr, width: 9
  wire :array_3_0_0_R0_en
  wire :array_3_0_0_W0_addr, width: 9
  wire :array_3_0_0_W0_en

  instance :array_0_0_0, Array000
  port :array_0_0_0_R0_addr => [:array_0_0_0, :R0_addr]
  port :array_0_0_0_R0_en => [:array_0_0_0, :R0_en]
  port :clock => [:array_0_0_0, :R0_clk]
  port [:array_0_0_0, :R0_data] => :_array_0_0_0_R0_data
  port :array_0_0_0_W0_addr => [:array_0_0_0, :W0_addr]
  port :array_0_0_0_W0_en => [:array_0_0_0, :W0_en]
  port :clock => [:array_0_0_0, :W0_clk]
  port :io_write_bits_data => [:array_0_0_0, :W0_data]

  instance :array_1_0_0, Array100
  port :array_1_0_0_R0_addr => [:array_1_0_0, :R0_addr]
  port :array_1_0_0_R0_en => [:array_1_0_0, :R0_en]
  port :clock => [:array_1_0_0, :R0_clk]
  port [:array_1_0_0, :R0_data] => :_array_1_0_0_R0_data
  port :array_1_0_0_W0_addr => [:array_1_0_0, :W0_addr]
  port :array_1_0_0_W0_en => [:array_1_0_0, :W0_en]
  port :clock => [:array_1_0_0, :W0_clk]
  port :io_write_bits_data => [:array_1_0_0, :W0_data]

  instance :array_2_0_0, Array200
  port :array_2_0_0_R0_addr => [:array_2_0_0, :R0_addr]
  port :array_2_0_0_R0_en => [:array_2_0_0, :R0_en]
  port :clock => [:array_2_0_0, :R0_clk]
  port [:array_2_0_0, :R0_data] => :_array_2_0_0_R0_data
  port :array_2_0_0_W0_addr => [:array_2_0_0, :W0_addr]
  port :array_2_0_0_W0_en => [:array_2_0_0, :W0_en]
  port :clock => [:array_2_0_0, :W0_clk]
  port :io_write_bits_data => [:array_2_0_0, :W0_data]

  instance :array_3_0_0, Array300
  port :array_3_0_0_R0_addr => [:array_3_0_0, :R0_addr]
  port :array_3_0_0_R0_en => [:array_3_0_0, :R0_en]
  port :clock => [:array_3_0_0, :R0_clk]
  port [:array_3_0_0, :R0_data] => :_array_3_0_0_R0_data
  port :array_3_0_0_W0_addr => [:array_3_0_0, :W0_addr]
  port :array_3_0_0_W0_en => [:array_3_0_0, :W0_en]
  port :clock => [:array_3_0_0, :W0_clk]
  port :io_write_bits_data => [:array_3_0_0, :W0_data]

  sequential clock: :clock do
    io_resp_0_0_REG <= _array_0_0_0_R0_data
    io_resp_0_1_REG <= _array_1_0_0_R0_data
    io_resp_0_2_REG <= _array_2_0_0_R0_data
    io_resp_0_3_REG <= _array_3_0_0_R0_data
  end

  behavior do
    io_resp_0_0 <= io_resp_0_0_REG
    io_resp_0_1 <= io_resp_0_1_REG
    io_resp_0_2 <= io_resp_0_2_REG
    io_resp_0_3 <= io_resp_0_3_REG
    array_0_0_0_R0_addr <= io_read_0_bits_addr[11..3]
    array_0_0_0_R0_en <= (io_read_0_bits_way_en[0] & io_read_0_valid)
    array_0_0_0_W0_addr <= io_write_bits_addr[11..3]
    array_0_0_0_W0_en <= (io_write_bits_way_en[0] & io_write_valid)
    array_1_0_0_R0_addr <= io_read_0_bits_addr[11..3]
    array_1_0_0_R0_en <= (io_read_0_bits_way_en[1] & io_read_0_valid)
    array_1_0_0_W0_addr <= io_write_bits_addr[11..3]
    array_1_0_0_W0_en <= (io_write_bits_way_en[1] & io_write_valid)
    array_2_0_0_R0_addr <= io_read_0_bits_addr[11..3]
    array_2_0_0_R0_en <= (io_read_0_bits_way_en[2] & io_read_0_valid)
    array_2_0_0_W0_addr <= io_write_bits_addr[11..3]
    array_2_0_0_W0_en <= (io_write_bits_way_en[2] & io_write_valid)
    array_3_0_0_R0_addr <= io_read_0_bits_addr[11..3]
    array_3_0_0_R0_en <= (io_read_0_bits_way_en[3] & io_read_0_valid)
    array_3_0_0_W0_addr <= io_write_bits_addr[11..3]
    array_3_0_0_W0_en <= (io_write_bits_way_en[3] & io_write_valid)
  end
end
