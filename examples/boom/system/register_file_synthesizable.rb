# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RegisterFileSynthesizable.sv:77 (fixed configuration)
class RegisterFileSynthesizable < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RegisterFileSynthesizable"
  end

  input :clock
  input :reset
  input :io_read_ports_0_addr, width: 6
  output :io_read_ports_0_data, width: 65
  input :io_read_ports_1_addr, width: 6
  output :io_read_ports_1_data, width: 65
  input :io_read_ports_2_addr, width: 6
  output :io_read_ports_2_data, width: 65
  input :io_write_ports_0_valid
  input :io_write_ports_0_bits_addr, width: 6
  input :io_write_ports_0_bits_data, width: 65
  input :io_write_ports_1_valid
  input :io_write_ports_1_bits_addr, width: 6
  input :io_write_ports_1_bits_data, width: 65

  wire :read_addrs_0, width: 6
  wire :read_addrs_1, width: 6
  wire :read_addrs_2, width: 6
  wire :regfile_ext_R0_en
  wire :regfile_ext_R1_en
  wire :regfile_ext_R2_en

  instance :regfile_ext, Regfile48x65
  port :read_addrs_2 => [:regfile_ext, :R0_addr]
  port :regfile_ext_R0_en => [:regfile_ext, :R0_en]
  port :clock => [:regfile_ext, :R0_clk]
  port [:regfile_ext, :R0_data] => :io_read_ports_2_data
  port :read_addrs_1 => [:regfile_ext, :R1_addr]
  port :regfile_ext_R1_en => [:regfile_ext, :R1_en]
  port :clock => [:regfile_ext, :R1_clk]
  port [:regfile_ext, :R1_data] => :io_read_ports_1_data
  port :read_addrs_0 => [:regfile_ext, :R2_addr]
  port :regfile_ext_R2_en => [:regfile_ext, :R2_en]
  port :clock => [:regfile_ext, :R2_clk]
  port [:regfile_ext, :R2_data] => :io_read_ports_0_data
  port :io_write_ports_1_bits_addr => [:regfile_ext, :W0_addr]
  port :io_write_ports_1_valid => [:regfile_ext, :W0_en]
  port :clock => [:regfile_ext, :W0_clk]
  port :io_write_ports_1_bits_data => [:regfile_ext, :W0_data]
  port :io_write_ports_0_bits_addr => [:regfile_ext, :W1_addr]
  port :io_write_ports_0_valid => [:regfile_ext, :W1_en]
  port :clock => [:regfile_ext, :W1_clk]
  port :io_write_ports_0_bits_data => [:regfile_ext, :W1_data]

  sequential clock: :clock do
    read_addrs_0 <= io_read_ports_0_addr
    read_addrs_1 <= io_read_ports_1_addr
    read_addrs_2 <= io_read_ports_2_addr
  end

  behavior do
    regfile_ext_R0_en <= lit(1, width: 1)
    regfile_ext_R1_en <= lit(1, width: 1)
    regfile_ext_R2_en <= lit(1, width: 1)
  end
end
