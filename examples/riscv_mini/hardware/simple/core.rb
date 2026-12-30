# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/Core.scala:25:7
class Core < RHDL::Sim::Component
  def self.verilog_module_name = "Core"

  input :clock
  input :reset
  class IoFields < RHDL::Sim::Bundle
    field :host_fromhost_valid, direction: :input
    field :host_fromhost_bits, width: 32, direction: :input
    field :host_tohost, width: 32, direction: :output
    field :icache_abort, direction: :output
    field :icache_req_valid, direction: :output
    field :icache_req_bits_addr, width: 32, direction: :output
    field :icache_req_bits_data, width: 32, direction: :output
    field :icache_req_bits_mask, width: 4, direction: :output
    field :icache_resp_valid, direction: :input
    field :icache_resp_bits_data, width: 32, direction: :input
    field :dcache_abort, direction: :output
    field :dcache_req_valid, direction: :output
    field :dcache_req_bits_addr, width: 32, direction: :output
    field :dcache_req_bits_data, width: 32, direction: :output
    field :dcache_req_bits_mask, width: 4, direction: :output
    field :dcache_resp_valid, direction: :input
    field :dcache_resp_bits_data, width: 32, direction: :input
  end
  output_bundle :io, IoFields, flipped: false

  wire :dpath_clock
  wire :dpath_reset
  wire :dpath_io_host_fromhost_valid
  wire :dpath_io_host_fromhost_bits, width: 32
  wire :dpath_io_host_tohost, width: 32
  wire :dpath_io_icache_abort
  wire :dpath_io_icache_req_valid
  wire :dpath_io_icache_req_bits_addr, width: 32
  wire :dpath_io_icache_req_bits_data, width: 32
  wire :dpath_io_icache_req_bits_mask, width: 4
  wire :dpath_io_icache_resp_valid
  wire :dpath_io_icache_resp_bits_data, width: 32
  wire :dpath_io_dcache_abort
  wire :dpath_io_dcache_req_valid
  wire :dpath_io_dcache_req_bits_addr, width: 32
  wire :dpath_io_dcache_req_bits_data, width: 32
  wire :dpath_io_dcache_req_bits_mask, width: 4
  wire :dpath_io_dcache_resp_valid
  wire :dpath_io_dcache_resp_bits_data, width: 32
  wire :dpath_io_ctrl_inst, width: 32
  wire :dpath_io_ctrl_pc_sel, width: 2
  wire :dpath_io_ctrl_inst_kill
  wire :dpath_io_ctrl_A_sel
  wire :dpath_io_ctrl_B_sel
  wire :dpath_io_ctrl_imm_sel, width: 3
  wire :dpath_io_ctrl_alu_op, width: 4
  wire :dpath_io_ctrl_br_type, width: 3
  wire :dpath_io_ctrl_st_type, width: 2
  wire :dpath_io_ctrl_ld_type, width: 3
  wire :dpath_io_ctrl_wb_sel, width: 2
  wire :dpath_io_ctrl_wb_en
  wire :dpath_io_ctrl_csr_cmd, width: 3
  wire :dpath_io_ctrl_illegal
  wire :ctrl_clock
  wire :ctrl_reset
  wire :ctrl_io_inst, width: 32
  wire :ctrl_io_pc_sel, width: 2
  wire :ctrl_io_inst_kill
  wire :ctrl_io_A_sel
  wire :ctrl_io_B_sel
  wire :ctrl_io_imm_sel, width: 3
  wire :ctrl_io_alu_op, width: 4
  wire :ctrl_io_br_type, width: 3
  wire :ctrl_io_st_type, width: 2
  wire :ctrl_io_ld_type, width: 3
  wire :ctrl_io_wb_sel, width: 2
  wire :ctrl_io_wb_en
  wire :ctrl_io_csr_cmd, width: 3
  wire :ctrl_io_illegal

  instance :dpath, Datapath
  port :dpath_clock => [:dpath, :clock]
  port :dpath_reset => [:dpath, :reset]
  port :dpath_io_host_fromhost_valid => [:dpath, :io_host_fromhost_valid]
  port :dpath_io_host_fromhost_bits => [:dpath, :io_host_fromhost_bits]
  port [:dpath, :io_host_tohost] => :dpath_io_host_tohost
  port [:dpath, :io_icache_abort] => :dpath_io_icache_abort
  port [:dpath, :io_icache_req_valid] => :dpath_io_icache_req_valid
  port [:dpath, :io_icache_req_bits_addr] => :dpath_io_icache_req_bits_addr
  port [:dpath, :io_icache_req_bits_data] => :dpath_io_icache_req_bits_data
  port [:dpath, :io_icache_req_bits_mask] => :dpath_io_icache_req_bits_mask
  port :dpath_io_icache_resp_valid => [:dpath, :io_icache_resp_valid]
  port :dpath_io_icache_resp_bits_data => [:dpath, :io_icache_resp_bits_data]
  port [:dpath, :io_dcache_abort] => :dpath_io_dcache_abort
  port [:dpath, :io_dcache_req_valid] => :dpath_io_dcache_req_valid
  port [:dpath, :io_dcache_req_bits_addr] => :dpath_io_dcache_req_bits_addr
  port [:dpath, :io_dcache_req_bits_data] => :dpath_io_dcache_req_bits_data
  port [:dpath, :io_dcache_req_bits_mask] => :dpath_io_dcache_req_bits_mask
  port :dpath_io_dcache_resp_valid => [:dpath, :io_dcache_resp_valid]
  port :dpath_io_dcache_resp_bits_data => [:dpath, :io_dcache_resp_bits_data]
  port [:dpath, :io_ctrl_inst] => :dpath_io_ctrl_inst
  port :dpath_io_ctrl_pc_sel => [:dpath, :io_ctrl_pc_sel]
  port :dpath_io_ctrl_inst_kill => [:dpath, :io_ctrl_inst_kill]
  port :dpath_io_ctrl_A_sel => [:dpath, :io_ctrl_A_sel]
  port :dpath_io_ctrl_B_sel => [:dpath, :io_ctrl_B_sel]
  port :dpath_io_ctrl_imm_sel => [:dpath, :io_ctrl_imm_sel]
  port :dpath_io_ctrl_alu_op => [:dpath, :io_ctrl_alu_op]
  port :dpath_io_ctrl_br_type => [:dpath, :io_ctrl_br_type]
  port :dpath_io_ctrl_st_type => [:dpath, :io_ctrl_st_type]
  port :dpath_io_ctrl_ld_type => [:dpath, :io_ctrl_ld_type]
  port :dpath_io_ctrl_wb_sel => [:dpath, :io_ctrl_wb_sel]
  port :dpath_io_ctrl_wb_en => [:dpath, :io_ctrl_wb_en]
  port :dpath_io_ctrl_csr_cmd => [:dpath, :io_ctrl_csr_cmd]
  port :dpath_io_ctrl_illegal => [:dpath, :io_ctrl_illegal]

  instance :ctrl, Control
  port :ctrl_clock => [:ctrl, :clock]
  port :ctrl_reset => [:ctrl, :reset]
  port :ctrl_io_inst => [:ctrl, :io_inst]
  port [:ctrl, :io_pc_sel] => :ctrl_io_pc_sel
  port [:ctrl, :io_inst_kill] => :ctrl_io_inst_kill
  port [:ctrl, :io_A_sel] => :ctrl_io_A_sel
  port [:ctrl, :io_B_sel] => :ctrl_io_B_sel
  port [:ctrl, :io_imm_sel] => :ctrl_io_imm_sel
  port [:ctrl, :io_alu_op] => :ctrl_io_alu_op
  port [:ctrl, :io_br_type] => :ctrl_io_br_type
  port [:ctrl, :io_st_type] => :ctrl_io_st_type
  port [:ctrl, :io_ld_type] => :ctrl_io_ld_type
  port [:ctrl, :io_wb_sel] => :ctrl_io_wb_sel
  port [:ctrl, :io_wb_en] => :ctrl_io_wb_en
  port [:ctrl, :io_csr_cmd] => :ctrl_io_csr_cmd
  port [:ctrl, :io_illegal] => :ctrl_io_illegal

  behavior do
    dpath_clock <= clock
    dpath_reset <= reset
    ctrl_clock <= clock
    ctrl_reset <= reset
    io_host_tohost <= dpath_io_host_tohost
    dpath_io_host_fromhost_valid <= io_host_fromhost_valid
    dpath_io_host_fromhost_bits <= io_host_fromhost_bits
    io_icache_abort <= dpath_io_icache_abort
    io_icache_req_valid <= dpath_io_icache_req_valid
    io_icache_req_bits_addr <= dpath_io_icache_req_bits_addr
    io_icache_req_bits_data <= dpath_io_icache_req_bits_data
    io_icache_req_bits_mask <= dpath_io_icache_req_bits_mask
    dpath_io_icache_resp_valid <= io_icache_resp_valid
    dpath_io_icache_resp_bits_data <= io_icache_resp_bits_data
    io_dcache_abort <= dpath_io_dcache_abort
    io_dcache_req_valid <= dpath_io_dcache_req_valid
    io_dcache_req_bits_addr <= dpath_io_dcache_req_bits_addr
    io_dcache_req_bits_data <= dpath_io_dcache_req_bits_data
    io_dcache_req_bits_mask <= dpath_io_dcache_req_bits_mask
    dpath_io_dcache_resp_valid <= io_dcache_resp_valid
    dpath_io_dcache_resp_bits_data <= io_dcache_resp_bits_data
    ctrl_io_inst <= dpath_io_ctrl_inst
    dpath_io_ctrl_pc_sel <= ctrl_io_pc_sel
    dpath_io_ctrl_inst_kill <= ctrl_io_inst_kill
    dpath_io_ctrl_A_sel <= ctrl_io_A_sel
    dpath_io_ctrl_B_sel <= ctrl_io_B_sel
    dpath_io_ctrl_imm_sel <= ctrl_io_imm_sel
    dpath_io_ctrl_alu_op <= ctrl_io_alu_op
    dpath_io_ctrl_br_type <= ctrl_io_br_type
    dpath_io_ctrl_st_type <= ctrl_io_st_type
    dpath_io_ctrl_ld_type <= ctrl_io_ld_type
    dpath_io_ctrl_wb_sel <= ctrl_io_wb_sel
    dpath_io_ctrl_wb_en <= ctrl_io_wb_en
    dpath_io_ctrl_csr_cmd <= ctrl_io_csr_cmd
    dpath_io_ctrl_illegal <= ctrl_io_illegal
  end
end
