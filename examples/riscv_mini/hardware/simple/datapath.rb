# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/Datapath.scala:33:7
class Datapath < RHDL::Sim::SequentialComponent
  def self.verilog_module_name = "Datapath"

  include RHDL::DSL::Sequential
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
    field :ctrl_inst, width: 32, direction: :output
    field :ctrl_pc_sel, width: 2, direction: :input
    field :ctrl_inst_kill, direction: :input
    field :ctrl_A_sel, direction: :input
    field :ctrl_B_sel, direction: :input
    field :ctrl_imm_sel, width: 3, direction: :input
    field :ctrl_alu_op, width: 4, direction: :input
    field :ctrl_br_type, width: 3, direction: :input
    field :ctrl_st_type, width: 2, direction: :input
    field :ctrl_ld_type, width: 3, direction: :input
    field :ctrl_wb_sel, width: 2, direction: :input
    field :ctrl_wb_en, direction: :input
    field :ctrl_csr_cmd, width: 3, direction: :input
    field :ctrl_illegal, direction: :input
  end
  output_bundle :io, IoFields, flipped: false

  wire :csr_clock
  wire :csr_reset
  wire :csr_io_stall
  wire :csr_io_cmd, width: 3
  wire :csr_io_in, width: 32
  wire :csr_io_out, width: 32
  wire :csr_io_pc, width: 32
  wire :csr_io_addr, width: 32
  wire :csr_io_inst, width: 32
  wire :csr_io_illegal
  wire :csr_io_st_type, width: 2
  wire :csr_io_ld_type, width: 3
  wire :csr_io_pc_check
  wire :csr_io_expt
  wire :csr_io_evec, width: 32
  wire :csr_io_epc, width: 32
  wire :csr_io_host_fromhost_valid
  wire :csr_io_host_fromhost_bits, width: 32
  wire :csr_io_host_tohost, width: 32
  wire :regFile_clock
  wire :regFile_reset
  wire :regFile_io_raddr1, width: 5
  wire :regFile_io_raddr2, width: 5
  wire :regFile_io_rdata1, width: 32
  wire :regFile_io_rdata2, width: 32
  wire :regFile_io_wen
  wire :regFile_io_waddr, width: 5
  wire :regFile_io_wdata, width: 32
  wire :alu_clock
  wire :alu_reset
  wire :alu_io_A, width: 32
  wire :alu_io_B, width: 32
  wire :alu_io_alu_op, width: 4
  wire :alu_io_out, width: 32
  wire :alu_io_sum, width: 32
  wire :immGen_clock
  wire :immGen_reset
  wire :immGen_io_inst, width: 32
  wire :immGen_io_sel, width: 3
  wire :immGen_io_out, width: 32
  wire :brCond_clock
  wire :brCond_reset
  wire :brCond_io_rs1, width: 32
  wire :brCond_io_rs2, width: 32
  wire :brCond_io_br_type, width: 3
  wire :brCond_io_taken
  wire :_fe_reg_WIRE_inst, width: 32
  wire :_fe_reg_WIRE_pc, width: 32
  wire :fe_reg_inst, width: 32
  wire :fe_reg_pc, width: 32
  wire :_ew_reg_WIRE_inst, width: 32
  wire :_ew_reg_WIRE_pc, width: 32
  wire :_ew_reg_WIRE_alu, width: 32
  wire :_ew_reg_WIRE_csr_in, width: 32
  wire :ew_reg_inst, width: 32
  wire :ew_reg_pc, width: 32
  wire :ew_reg_alu, width: 32
  wire :ew_reg_csr_in, width: 32
  wire :st_type, width: 2
  wire :ld_type, width: 3
  wire :wb_sel, width: 2
  wire :wb_en
  wire :csr_cmd, width: 3
  wire :illegal
  wire :pc_check
  wire :started
  wire :stall
  wire :pc, width: 33
  wire :_next_pc_T_9, width: 33
  wire :_next_pc_T_11, width: 33
  wire :next_pc, width: 33
  wire :inst, width: 32
  wire :rd_addr, width: 5
  wire :rs1_addr, width: 5
  wire :rs2_addr, width: 5
  wire :wb_rd_addr, width: 5
  wire :rs1hazard
  wire :rs2hazard
  wire :rs1, width: 32
  wire :rs2, width: 32
  wire :daddr, width: 35
  wire :woffset, width: 8
  wire :_io_dcache_req_bits_mask_T, width: 2
  wire :_io_dcache_req_bits_mask_T_8, width: 5
  wire :_io_dcache_req_bits_mask_T_10, width: 5
  wire :ew_reg_inst_next_1, width: 32
  wire :ew_reg_pc_next_1, width: 32
  wire :ew_reg_alu_next_1, width: 32
  wire :ew_reg_csr_in_next_1, width: 32
  wire :st_type_next_1, width: 2
  wire :ld_type_next_1, width: 3
  wire :wb_sel_next_1, width: 2
  wire :wb_en_next_1
  wire :csr_cmd_next_1, width: 3
  wire :illegal_next_1
  wire :pc_check_next_1
  wire :ew_reg_inst_next_2, width: 32
  wire :ew_reg_csr_in_next_2, width: 32
  wire :st_type_next_2, width: 2
  wire :ld_type_next_2, width: 3
  wire :wb_en_next_2
  wire :csr_cmd_next_2, width: 3
  wire :illegal_next_2
  wire :pc_check_next_2
  wire :loffset, width: 8
  wire :lshift, width: 32
  wire :_load_T_10, width: 33
  wire :_load_T_12, width: 33
  wire :_load_T_14, width: 33
  wire :load, width: 33
  wire :_regWrite_T_8, width: 33
  wire :regWrite, width: 33

  instance :csr, Csr
  port :csr_clock => [:csr, :clock]
  port :csr_reset => [:csr, :reset]
  port :csr_io_stall => [:csr, :io_stall]
  port :csr_io_cmd => [:csr, :io_cmd]
  port :csr_io_in => [:csr, :io_in]
  port [:csr, :io_out] => :csr_io_out
  port :csr_io_pc => [:csr, :io_pc]
  port :csr_io_addr => [:csr, :io_addr]
  port :csr_io_inst => [:csr, :io_inst]
  port :csr_io_illegal => [:csr, :io_illegal]
  port :csr_io_st_type => [:csr, :io_st_type]
  port :csr_io_ld_type => [:csr, :io_ld_type]
  port :csr_io_pc_check => [:csr, :io_pc_check]
  port [:csr, :io_expt] => :csr_io_expt
  port [:csr, :io_evec] => :csr_io_evec
  port [:csr, :io_epc] => :csr_io_epc
  port :csr_io_host_fromhost_valid => [:csr, :io_host_fromhost_valid]
  port :csr_io_host_fromhost_bits => [:csr, :io_host_fromhost_bits]
  port [:csr, :io_host_tohost] => :csr_io_host_tohost

  instance :regFile, RegFile
  port :regFile_clock => [:regFile, :clock]
  port :regFile_reset => [:regFile, :reset]
  port :regFile_io_raddr1 => [:regFile, :io_raddr1]
  port :regFile_io_raddr2 => [:regFile, :io_raddr2]
  port [:regFile, :io_rdata1] => :regFile_io_rdata1
  port [:regFile, :io_rdata2] => :regFile_io_rdata2
  port :regFile_io_wen => [:regFile, :io_wen]
  port :regFile_io_waddr => [:regFile, :io_waddr]
  port :regFile_io_wdata => [:regFile, :io_wdata]

  instance :alu, AluSimple
  port :alu_clock => [:alu, :clock]
  port :alu_reset => [:alu, :reset]
  port :alu_io_A => [:alu, :io_A]
  port :alu_io_B => [:alu, :io_B]
  port :alu_io_alu_op => [:alu, :io_alu_op]
  port [:alu, :io_out] => :alu_io_out
  port [:alu, :io_sum] => :alu_io_sum

  instance :immGen, ImmGenWire
  port :immGen_clock => [:immGen, :clock]
  port :immGen_reset => [:immGen, :reset]
  port :immGen_io_inst => [:immGen, :io_inst]
  port :immGen_io_sel => [:immGen, :io_sel]
  port [:immGen, :io_out] => :immGen_io_out

  instance :brCond, BrCondSimple
  port :brCond_clock => [:brCond, :clock]
  port :brCond_reset => [:brCond, :reset]
  port :brCond_io_rs1 => [:brCond, :io_rs1]
  port :brCond_io_rs2 => [:brCond, :io_rs2]
  port :brCond_io_br_type => [:brCond, :io_br_type]
  port [:brCond, :io_taken] => :brCond_io_taken

  sequential clock: :clock do
    fe_reg_inst <= mux(reset, _fe_reg_WIRE_inst, mux((stall == lit(0, width: 1)), inst, fe_reg_inst))
    fe_reg_pc <= mux(reset, _fe_reg_WIRE_pc, mux((stall == lit(0, width: 1)), pc[31..0], fe_reg_pc))
    ew_reg_inst <= mux(reset, _ew_reg_WIRE_inst, ew_reg_inst_next_2)
    ew_reg_pc <= mux(reset, _ew_reg_WIRE_pc, mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), ew_reg_pc, ew_reg_pc_next_1))
    ew_reg_alu <= mux(reset, _ew_reg_WIRE_alu, mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), ew_reg_alu, ew_reg_alu_next_1))
    ew_reg_csr_in <= mux(reset, _ew_reg_WIRE_csr_in, ew_reg_csr_in_next_2)
    st_type <= st_type_next_2
    ld_type <= ld_type_next_2
    wb_sel <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), wb_sel, wb_sel_next_1)
    wb_en <= wb_en_next_2
    csr_cmd <= csr_cmd_next_2
    illegal <= illegal_next_2
    pc_check <= pc_check_next_2
    started <= reset
    pc <= mux(reset, cat(lit(0, width: 1), (lit(512, width: 33) - lit(4, width: 33))[31..0]), next_pc)
  end

  behavior do
    stall <= ((io_icache_resp_valid == lit(0, width: 1)) | (io_dcache_resp_valid == lit(0, width: 1)))
    _next_pc_T_9 <= mux(((io_ctrl_pc_sel == lit(1, width: 2)) | brCond_io_taken), (cat(lit(0, width: 1), (alu_io_sum >> lit(1, width: 1))) << lit(1, width: 1)), mux((io_ctrl_pc_sel == lit(2, width: 2)), pc, (pc + lit(4, width: 33))[32..0]))
    _next_pc_T_11 <= mux(csr_io_expt, cat(lit(0, width: 1), csr_io_evec), mux((io_ctrl_pc_sel == lit(3, width: 2)), cat(lit(0, width: 1), csr_io_epc), _next_pc_T_9))
    next_pc <= mux(stall, pc, _next_pc_T_11)
    inst <= mux((((started | io_ctrl_inst_kill) | brCond_io_taken) | csr_io_expt), lit(19, width: 32), io_icache_resp_bits_data)
    rd_addr <= fe_reg_inst[11..7]
    rs1_addr <= fe_reg_inst[19..15]
    rs2_addr <= fe_reg_inst[24..20]
    wb_rd_addr <= ew_reg_inst[11..7]
    rs1hazard <= ((wb_en & reduce_or(rs1_addr)) & (rs1_addr == wb_rd_addr))
    rs2hazard <= ((wb_en & reduce_or(rs2_addr)) & (rs2_addr == wb_rd_addr))
    rs1 <= mux(((wb_sel == lit(0, width: 2)) & rs1hazard), ew_reg_alu, regFile_io_rdata1)
    rs2 <= mux(((wb_sel == lit(0, width: 2)) & rs2hazard), ew_reg_alu, regFile_io_rdata2)
    daddr <= (cat(lit(0, width: 3), (mux(stall, ew_reg_alu, alu_io_sum) >> lit(2, width: 2))) << lit(2, width: 2))
    woffset <= ((cat(lit(0, width: 7), alu_io_sum[1]) << lit(4, width: 3)) | cat(lit(0, width: 4), (cat(lit(0, width: 3), alu_io_sum[0]) << lit(3, width: 2))))
    _io_dcache_req_bits_mask_T <= mux(stall, st_type, io_ctrl_st_type)
    _io_dcache_req_bits_mask_T_8 <= mux((lit(2, width: 2) == _io_dcache_req_bits_mask_T), (lit(3, width: 5) << alu_io_sum[1..0]), cat(lit(0, width: 1), mux((lit(1, width: 2) == _io_dcache_req_bits_mask_T), lit(15, width: 4), lit(0, width: 4))))
    _io_dcache_req_bits_mask_T_10 <= mux((lit(3, width: 2) == _io_dcache_req_bits_mask_T), cat(lit(0, width: 1), (lit(1, width: 4) << alu_io_sum[1..0])), _io_dcache_req_bits_mask_T_8)
    ew_reg_inst_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), fe_reg_inst, ew_reg_inst)
    ew_reg_pc_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), fe_reg_pc, ew_reg_pc)
    ew_reg_alu_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), alu_io_out, ew_reg_alu)
    ew_reg_csr_in_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), mux((io_ctrl_imm_sel == lit(6, width: 3)), immGen_io_out, rs1), ew_reg_csr_in)
    st_type_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), io_ctrl_st_type, st_type)
    ld_type_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), io_ctrl_ld_type, ld_type)
    wb_sel_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), io_ctrl_wb_sel, wb_sel)
    wb_en_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), io_ctrl_wb_en, wb_en)
    csr_cmd_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), io_ctrl_csr_cmd, csr_cmd)
    illegal_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), io_ctrl_illegal, illegal)
    pc_check_next_1 <= mux(((stall == lit(0, width: 1)) & (csr_io_expt == lit(0, width: 1))), (io_ctrl_pc_sel == lit(1, width: 2)), pc_check)
    ew_reg_inst_next_2 <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), ew_reg_inst, ew_reg_inst_next_1)
    ew_reg_csr_in_next_2 <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), ew_reg_csr_in, ew_reg_csr_in_next_1)
    st_type_next_2 <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), lit(0, width: 2), st_type_next_1)
    ld_type_next_2 <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), lit(0, width: 3), ld_type_next_1)
    wb_en_next_2 <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), lit(0, width: 1), wb_en_next_1)
    csr_cmd_next_2 <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), lit(0, width: 3), csr_cmd_next_1)
    illegal_next_2 <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), lit(0, width: 1), illegal_next_1)
    pc_check_next_2 <= mux((reset | ((stall == lit(0, width: 1)) & csr_io_expt)), lit(0, width: 1), pc_check_next_1)
    loffset <= ((cat(lit(0, width: 7), ew_reg_alu[1]) << lit(4, width: 3)) | cat(lit(0, width: 4), (cat(lit(0, width: 3), ew_reg_alu[0]) << lit(3, width: 2))))
    lshift <= (io_dcache_resp_bits_data >> loffset)
    _load_T_10 <= mux((lit(2, width: 3) == ld_type), cat(lshift[15..0][15].replicate(17), lshift[15..0]), cat(lit(0, width: 1), io_dcache_resp_bits_data))
    _load_T_12 <= mux((lit(3, width: 3) == ld_type), cat(lshift[7..0][7].replicate(25), lshift[7..0]), _load_T_10)
    _load_T_14 <= mux((lit(4, width: 3) == ld_type), cat(cat(lit(0, width: 1), lshift[15..0])[16].replicate(16), cat(lit(0, width: 1), lshift[15..0])), _load_T_12)
    load <= mux((lit(5, width: 3) == ld_type), cat(cat(lit(0, width: 1), lshift[7..0])[8].replicate(24), cat(lit(0, width: 1), lshift[7..0])), _load_T_14)
    _regWrite_T_8 <= mux((lit(2, width: 2) == wb_sel), cat(lit(0, width: 1), (ew_reg_pc + lit(4, width: 32))[31..0]), mux((lit(1, width: 2) == wb_sel), load, cat(lit(0, width: 1), ew_reg_alu)))
    regWrite <= mux((lit(3, width: 2) == wb_sel), cat(lit(0, width: 1), csr_io_out), _regWrite_T_8)
    csr_clock <= clock
    csr_reset <= reset
    regFile_clock <= clock
    regFile_reset <= reset
    alu_clock <= clock
    alu_reset <= reset
    immGen_clock <= clock
    immGen_reset <= reset
    brCond_clock <= clock
    brCond_reset <= reset
    _fe_reg_WIRE_pc <= lit(0, width: 32)
    _fe_reg_WIRE_inst <= lit(19, width: 32)
    _ew_reg_WIRE_csr_in <= lit(0, width: 32)
    _ew_reg_WIRE_alu <= lit(0, width: 32)
    _ew_reg_WIRE_pc <= lit(0, width: 32)
    _ew_reg_WIRE_inst <= lit(19, width: 32)
    io_icache_req_bits_addr <= next_pc[31..0]
    io_icache_req_bits_data <= lit(0, width: 32)
    io_icache_req_bits_mask <= lit(0, width: 4)
    io_icache_req_valid <= (stall == lit(0, width: 1))
    io_icache_abort <= lit(0, width: 1)
    io_ctrl_inst <= fe_reg_inst
    regFile_io_raddr1 <= rs1_addr
    regFile_io_raddr2 <= rs2_addr
    immGen_io_inst <= fe_reg_inst
    immGen_io_sel <= io_ctrl_imm_sel
    alu_io_A <= mux((io_ctrl_A_sel == lit(1, width: 1)), rs1, fe_reg_pc)
    alu_io_B <= mux((io_ctrl_B_sel == lit(1, width: 1)), rs2, immGen_io_out)
    alu_io_alu_op <= io_ctrl_alu_op
    brCond_io_rs1 <= rs1
    brCond_io_rs2 <= rs2
    brCond_io_br_type <= io_ctrl_br_type
    io_dcache_req_valid <= ((stall == lit(0, width: 1)) & (reduce_or(io_ctrl_st_type) | reduce_or(io_ctrl_ld_type)))
    io_dcache_req_bits_addr <= daddr[31..0]
    io_dcache_req_bits_data <= (cat(lit(0, width: 255), rs2) << woffset)[31..0]
    io_dcache_req_bits_mask <= _io_dcache_req_bits_mask_T_10[3..0]
    csr_io_stall <= stall
    csr_io_in <= ew_reg_csr_in
    csr_io_cmd <= csr_cmd
    csr_io_inst <= ew_reg_inst
    csr_io_pc <= ew_reg_pc
    csr_io_addr <= ew_reg_alu
    csr_io_illegal <= illegal
    csr_io_pc_check <= pc_check
    csr_io_ld_type <= ld_type
    csr_io_st_type <= st_type
    io_host_tohost <= csr_io_host_tohost
    csr_io_host_fromhost_valid <= io_host_fromhost_valid
    csr_io_host_fromhost_bits <= io_host_fromhost_bits
    regFile_io_wen <= ((wb_en & (stall == lit(0, width: 1))) & (csr_io_expt == lit(0, width: 1)))
    regFile_io_waddr <= wb_rd_addr
    regFile_io_wdata <= regWrite[31..0]
    io_dcache_abort <= csr_io_expt
  end
end
