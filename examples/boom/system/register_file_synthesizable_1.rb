# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/RegisterFileSynthesizable_1.sv:77 (fixed configuration)
class RegisterFileSynthesizable1 < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "RegisterFileSynthesizable_1"
  end

  input :clock
  input :reset
  input :io_read_ports_0_addr, width: 6
  output :io_read_ports_0_data, width: 64
  input :io_read_ports_1_addr, width: 6
  output :io_read_ports_1_data, width: 64
  input :io_read_ports_2_addr, width: 6
  output :io_read_ports_2_data, width: 64
  input :io_read_ports_3_addr, width: 6
  output :io_read_ports_3_data, width: 64
  input :io_write_ports_0_valid
  input :io_write_ports_0_bits_addr, width: 6
  input :io_write_ports_0_bits_data, width: 64
  input :io_write_ports_1_valid
  input :io_write_ports_1_bits_addr, width: 6
  input :io_write_ports_1_bits_data, width: 64

  wire :_regfile_ext_R0_data, width: 64
  wire :_regfile_ext_R1_data, width: 64
  wire :_regfile_ext_R2_data, width: 64
  wire :_regfile_ext_R3_data, width: 64
  wire :read_addrs_0, width: 6
  wire :read_addrs_1, width: 6
  wire :read_addrs_2, width: 6
  wire :read_addrs_3, width: 6
  wire :bypass_ens_0
  wire :bypass_ens_1
  wire :bypass_ens_0_1
  wire :bypass_ens_1_1
  wire :bypass_ens_0_2
  wire :bypass_ens_1_2
  wire :bypass_ens_0_3
  wire :bypass_ens_1_3
  wire :regfile_ext_R0_en
  wire :regfile_ext_R1_en
  wire :regfile_ext_R2_en
  wire :regfile_ext_R3_en

  instance :regfile_ext, Regfile52x64
  port :read_addrs_3 => [:regfile_ext, :R0_addr]
  port :regfile_ext_R0_en => [:regfile_ext, :R0_en]
  port :clock => [:regfile_ext, :R0_clk]
  port [:regfile_ext, :R0_data] => :_regfile_ext_R0_data
  port :read_addrs_2 => [:regfile_ext, :R1_addr]
  port :regfile_ext_R1_en => [:regfile_ext, :R1_en]
  port :clock => [:regfile_ext, :R1_clk]
  port [:regfile_ext, :R1_data] => :_regfile_ext_R1_data
  port :read_addrs_1 => [:regfile_ext, :R2_addr]
  port :regfile_ext_R2_en => [:regfile_ext, :R2_en]
  port :clock => [:regfile_ext, :R2_clk]
  port [:regfile_ext, :R2_data] => :_regfile_ext_R2_data
  port :read_addrs_0 => [:regfile_ext, :R3_addr]
  port :regfile_ext_R3_en => [:regfile_ext, :R3_en]
  port :clock => [:regfile_ext, :R3_clk]
  port [:regfile_ext, :R3_data] => :_regfile_ext_R3_data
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
    read_addrs_3 <= io_read_ports_3_addr
  end

  behavior do
    bypass_ens_0 <= (io_write_ports_0_valid & (io_write_ports_0_bits_addr == read_addrs_0))
    bypass_ens_1 <= (io_write_ports_1_valid & (io_write_ports_1_bits_addr == read_addrs_0))
    bypass_ens_0_1 <= (io_write_ports_0_valid & (io_write_ports_0_bits_addr == read_addrs_1))
    bypass_ens_1_1 <= (io_write_ports_1_valid & (io_write_ports_1_bits_addr == read_addrs_1))
    bypass_ens_0_2 <= (io_write_ports_0_valid & (io_write_ports_0_bits_addr == read_addrs_2))
    bypass_ens_1_2 <= (io_write_ports_1_valid & (io_write_ports_1_bits_addr == read_addrs_2))
    bypass_ens_0_3 <= (io_write_ports_0_valid & (io_write_ports_0_bits_addr == read_addrs_3))
    bypass_ens_1_3 <= (io_write_ports_1_valid & (io_write_ports_1_bits_addr == read_addrs_3))
    _io_read_ports_0_data_1 = (mux(bypass_ens_0, io_write_ports_0_bits_data, lit(0, width: 64)) | mux(bypass_ens_1, io_write_ports_1_bits_data, lit(0, width: 64)))
    io_read_ports_0_data <= mux((bypass_ens_0 | bypass_ens_1), _io_read_ports_0_data_1, _regfile_ext_R3_data)
    _io_read_ports_1_data_2 = (mux(bypass_ens_0_1, io_write_ports_0_bits_data, lit(0, width: 64)) | mux(bypass_ens_1_1, io_write_ports_1_bits_data, lit(0, width: 64)))
    io_read_ports_1_data <= mux((bypass_ens_0_1 | bypass_ens_1_1), _io_read_ports_1_data_2, _regfile_ext_R2_data)
    _io_read_ports_2_data_3 = (mux(bypass_ens_0_2, io_write_ports_0_bits_data, lit(0, width: 64)) | mux(bypass_ens_1_2, io_write_ports_1_bits_data, lit(0, width: 64)))
    io_read_ports_2_data <= mux((bypass_ens_0_2 | bypass_ens_1_2), _io_read_ports_2_data_3, _regfile_ext_R1_data)
    _io_read_ports_3_data_4 = (mux(bypass_ens_0_3, io_write_ports_0_bits_data, lit(0, width: 64)) | mux(bypass_ens_1_3, io_write_ports_1_bits_data, lit(0, width: 64)))
    io_read_ports_3_data <= mux((bypass_ens_0_3 | bypass_ens_1_3), _io_read_ports_3_data_4, _regfile_ext_R0_data)
    regfile_ext_R0_en <= lit(1, width: 1)
    regfile_ext_R1_en <= lit(1, width: 1)
    regfile_ext_R2_en <= lit(1, width: 1)
    regfile_ext_R3_en <= lit(1, width: 1)
  end
end
