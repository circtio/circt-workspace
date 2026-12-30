# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/CSR.scala:121:7
class Csr < RHDL::Sim::SequentialComponent
  def self.verilog_module_name = "CSR"

  include RHDL::DSL::Sequential
  input :clock
  input :reset
  class IoFields < RHDL::Sim::Bundle
    field :stall, direction: :input
    field :cmd, width: 3, direction: :input
    field :in, width: 32, direction: :input
    field :out, width: 32, direction: :output
    field :pc, width: 32, direction: :input
    field :addr, width: 32, direction: :input
    field :inst, width: 32, direction: :input
    field :illegal, direction: :input
    field :st_type, width: 2, direction: :input
    field :ld_type, width: 3, direction: :input
    field :pc_check, direction: :input
    field :expt, direction: :output
    field :evec, width: 32, direction: :output
    field :epc, width: 32, direction: :output
    field :host_fromhost_valid, direction: :input
    field :host_fromhost_bits, width: 32, direction: :input
    field :host_tohost, width: 32, direction: :output
  end
  output_bundle :io, IoFields, flipped: false

  wire :csr_addr, width: 12
  wire :rs1_addr, width: 5
  wire :time, width: 32
  wire :timeh, width: 32
  wire :cycle, width: 32
  wire :cycleh, width: 32
  wire :instret, width: 32
  wire :instreth, width: 32
  wire :mcpuid_hi, width: 6
  wire :mcpuid, width: 32
  wire :PRV, width: 2
  wire :PRV1, width: 2
  wire :IE
  wire :IE1
  wire :mstatus_lo_lo_hi, width: 3
  wire :mstatus_lo_lo, width: 4
  wire :mstatus_lo_hi_lo, width: 3
  wire :mstatus_lo_hi_hi, width: 3
  wire :mstatus_lo_hi, width: 6
  wire :mstatus_lo, width: 10
  wire :mstatus_hi_lo_hi, width: 4
  wire :mstatus_hi_lo, width: 6
  wire :mstatus_hi_hi_lo, width: 6
  wire :mstatus_hi_hi_hi, width: 10
  wire :mstatus_hi_hi, width: 16
  wire :mstatus_hi, width: 22
  wire :mstatus, width: 32
  wire :MTIP
  wire :MTIE
  wire :MSIP
  wire :MSIE
  wire :mip_lo_lo, width: 2
  wire :mip_lo_hi, width: 2
  wire :mip_lo, width: 4
  wire :mip_hi_lo, width: 2
  wire :mip_hi_hi_hi, width: 25
  wire :mip_hi_hi, width: 26
  wire :mip_hi, width: 28
  wire :mip, width: 32
  wire :mie_lo_lo, width: 2
  wire :mie_lo_hi, width: 2
  wire :mie_lo, width: 4
  wire :mie_hi_lo, width: 2
  wire :mie_hi_hi_hi, width: 25
  wire :mie_hi_hi, width: 26
  wire :mie_hi, width: 28
  wire :mie, width: 32
  wire :mtimecmp, width: 32
  wire :mscratch, width: 32
  wire :mepc, width: 32
  wire :mcause, width: 32
  wire :mbadaddr, width: 32
  wire :mtohost, width: 32
  wire :mfromhost, width: 32
  wire :_io_out_T_59, width: 32
  wire :_io_out_T_61, width: 32
  wire :_io_out_T_63, width: 32
  wire :_io_out_T_65, width: 32
  wire :_io_out_T_67, width: 32
  wire :_io_out_T_69, width: 32
  wire :_io_out_T_70, width: 32
  wire :_io_out_T_71, width: 32
  wire :_io_out_T_72, width: 32
  wire :_io_out_T_73, width: 32
  wire :_io_out_T_75, width: 32
  wire :_io_out_T_77, width: 32
  wire :_io_out_T_79, width: 32
  wire :_io_out_T_81, width: 32
  wire :_io_out_T_83, width: 32
  wire :_io_out_T_85, width: 32
  wire :privValid
  wire :privInst
  wire :isEcall
  wire :isEbreak
  wire :isEret
  wire :_csrValid_T_58
  wire :_csrValid_T_60
  wire :_csrValid_T_62
  wire :_csrValid_T_64
  wire :_csrValid_T_66
  wire :_csrValid_T_68
  wire :_csrValid_T_70
  wire :_csrValid_T_72
  wire :_csrValid_T_74
  wire :_csrValid_T_76
  wire :_csrValid_T_78
  wire :_csrValid_T_80
  wire :_csrValid_T_82
  wire :_csrValid_T_84
  wire :csrValid
  wire :csrRO
  wire :wen
  wire :_wdata_T_6, width: 32
  wire :wdata, width: 32
  wire :iaddrInvalid
  wire :_laddrInvalid_T_7
  wire :laddrInvalid
  wire :saddrInvalid
  wire :_io_expt_T_8
  wire :_io_expt_T_11
  wire :_io_evec_T_2, width: 32
  wire :isInstRet
  wire :_mcause_T_3, width: 4
  wire :_mcause_T_6, width: 4
  wire :instreth_next_1, width: 32
  wire :timeh_next_1, width: 32
  wire :instreth_next_2, width: 32
  wire :timeh_next_2, width: 32
  wire :cycleh_next_1, width: 32
  wire :instreth_next_3, width: 32
  wire :timeh_next_3, width: 32
  wire :cycleh_next_2, width: 32
  wire :instret_next_1, width: 32
  wire :instreth_next_4, width: 32
  wire :timeh_next_4, width: 32
  wire :cycleh_next_3, width: 32
  wire :instret_next_2, width: 32
  wire :instreth_next_5, width: 32
  wire :time_next_1, width: 32
  wire :timeh_next_5, width: 32
  wire :cycleh_next_4, width: 32
  wire :instret_next_3, width: 32
  wire :instreth_next_6, width: 32
  wire :timeh_next_6, width: 32
  wire :cycle_next_1, width: 32
  wire :cycleh_next_5, width: 32
  wire :instret_next_4, width: 32
  wire :instreth_next_7, width: 32
  wire :mfromhost_next_1, width: 32
  wire :time_next_2, width: 32
  wire :timeh_next_7, width: 32
  wire :cycleh_next_6, width: 32
  wire :instret_next_5, width: 32
  wire :instreth_next_8, width: 32
  wire :mfromhost_next_2, width: 32
  wire :timeh_next_8, width: 32
  wire :cycle_next_2, width: 32
  wire :cycleh_next_7, width: 32
  wire :instret_next_6, width: 32
  wire :instreth_next_9, width: 32
  wire :mtohost_next_1, width: 32
  wire :mfromhost_next_3, width: 32
  wire :time_next_3, width: 32
  wire :timeh_next_9, width: 32
  wire :cycleh_next_8, width: 32
  wire :instret_next_7, width: 32
  wire :instreth_next_10, width: 32
  wire :mbadaddr_next_1, width: 32
  wire :mfromhost_next_4, width: 32
  wire :timeh_next_10, width: 32
  wire :cycle_next_3, width: 32
  wire :cycleh_next_9, width: 32
  wire :instret_next_8, width: 32
  wire :instreth_next_11, width: 32
  wire :mepc_next_1, width: 32
  wire :mcause_next_1, width: 32
  wire :mtohost_next_2, width: 32
  wire :mfromhost_next_5, width: 32
  wire :time_next_4, width: 32
  wire :timeh_next_11, width: 32
  wire :cycleh_next_10, width: 32
  wire :instret_next_9, width: 32
  wire :instreth_next_12, width: 32
  wire :mbadaddr_next_2, width: 32
  wire :mfromhost_next_6, width: 32
  wire :timeh_next_12, width: 32
  wire :cycle_next_4, width: 32
  wire :cycleh_next_11, width: 32
  wire :instret_next_10, width: 32
  wire :instreth_next_13, width: 32
  wire :mscratch_next_1, width: 32
  wire :mepc_next_2, width: 32
  wire :mcause_next_2, width: 32
  wire :mtohost_next_3, width: 32
  wire :mfromhost_next_7, width: 32
  wire :time_next_5, width: 32
  wire :cycleh_next_12, width: 32
  wire :instret_next_11, width: 32
  wire :instreth_next_14, width: 32
  wire :mtimecmp_next_1, width: 32
  wire :mbadaddr_next_3, width: 32
  wire :mfromhost_next_8, width: 32
  wire :timeh_next_13, width: 32
  wire :cycle_next_5, width: 32
  wire :cycleh_next_13, width: 32
  wire :instret_next_12, width: 32
  wire :instreth_next_15, width: 32
  wire :mscratch_next_2, width: 32
  wire :mepc_next_3, width: 32
  wire :mcause_next_3, width: 32
  wire :mtohost_next_4, width: 32
  wire :mfromhost_next_9, width: 32
  wire :time_next_6, width: 32
  wire :timeh_next_14, width: 32
  wire :cycleh_next_14, width: 32
  wire :instret_next_13, width: 32
  wire :instreth_next_16, width: 32
  wire :mtimecmp_next_2, width: 32
  wire :mbadaddr_next_4, width: 32
  wire :mfromhost_next_10, width: 32
  wire :timeh_next_15, width: 32
  wire :cycle_next_6, width: 32
  wire :cycleh_next_15, width: 32
  wire :instret_next_14, width: 32
  wire :instreth_next_17, width: 32
  wire :MTIE_next_1
  wire :MSIE_next_1
  wire :mscratch_next_3, width: 32
  wire :mepc_next_4, width: 32
  wire :mcause_next_4, width: 32
  wire :mtohost_next_5, width: 32
  wire :mfromhost_next_11, width: 32
  wire :time_next_7, width: 32
  wire :timeh_next_16, width: 32
  wire :cycleh_next_16, width: 32
  wire :instret_next_15, width: 32
  wire :instreth_next_18, width: 32
  wire :MTIP_next_1
  wire :MSIP_next_1
  wire :mtimecmp_next_3, width: 32
  wire :mbadaddr_next_5, width: 32
  wire :mfromhost_next_12, width: 32
  wire :cycle_next_7, width: 32
  wire :cycleh_next_17, width: 32
  wire :instreth_next_19, width: 32
  wire :PRV_next_1, width: 2
  wire :PRV1_next_1, width: 2
  wire :IE_next_1
  wire :IE1_next_1
  wire :MTIE_next_2
  wire :MSIE_next_2
  wire :mfromhost_next_13, width: 32
  wire :time_next_8, width: 32
  wire :timeh_next_17, width: 32
  wire :cycleh_next_18, width: 32
  wire :instret_next_16, width: 32
  wire :instreth_next_20, width: 32
  wire :mscratch_next_4, width: 32
  wire :mepc_next_5, width: 32
  wire :mcause_next_5, width: 32
  wire :mtohost_next_6, width: 32
  wire :mfromhost_next_14, width: 32
  wire :timeh_next_18, width: 32
  wire :cycle_next_8, width: 32
  wire :cycleh_next_19, width: 32
  wire :instret_next_17, width: 32
  wire :instreth_next_21, width: 32
  wire :MTIP_next_2
  wire :MSIP_next_2
  wire :mbadaddr_next_6, width: 32
  wire :mfromhost_next_15, width: 32
  wire :time_next_9, width: 32
  wire :timeh_next_19, width: 32
  wire :cycleh_next_20, width: 32
  wire :instret_next_18, width: 32
  wire :instreth_next_22, width: 32
  wire :PRV_next_2, width: 2
  wire :PRV1_next_2, width: 2
  wire :IE_next_2
  wire :IE1_next_2
  wire :MTIE_next_3
  wire :MSIE_next_3
  wire :mtimecmp_next_4, width: 32
  wire :mepc_next_6, width: 32
  wire :mcause_next_6, width: 32
  wire :mfromhost_next_16, width: 32

  sequential clock: :clock, reset: :reset, reset_kind: :sync, reset_active_low: false,
             reset_values: { time: 0, timeh: 0, cycle: 0, cycleh: 0,
                             instret: 0, instreth: 0, PRV: 3, PRV1: 3,
                             IE: 0, IE1: 0, MTIP: 0, MTIE: 0,
                             MSIP: 0, MSIE: 0, mtohost: 0 } do
    time <= time_next_9
    timeh <= timeh_next_19
    cycle <= mux((io_stall == lit(0, width: 1)), cycle_next_8, (cycle + lit(1, width: 32))[31..0])
    cycleh <= cycleh_next_20
    instret <= instret_next_18
    instreth <= instreth_next_22
    self.send(:PRV) <= self.send(:PRV_next_2)
    self.send(:PRV1) <= self.send(:PRV1_next_2)
    self.send(:IE) <= self.send(:IE_next_2)
    self.send(:IE1) <= self.send(:IE1_next_2)
    self.send(:MTIP) <= mux((io_stall == lit(0, width: 1)), self.send(:MTIP_next_2), self.send(:MTIP))
    self.send(:MTIE) <= self.send(:MTIE_next_3)
    self.send(:MSIP) <= mux((io_stall == lit(0, width: 1)), self.send(:MSIP_next_2), self.send(:MSIP))
    self.send(:MSIE) <= self.send(:MSIE_next_3)
    mtohost <= mux((io_stall == lit(0, width: 1)), mux(io_expt, mtohost, mtohost_next_6), mtohost)
  end

  sequential clock: :clock do
    mtimecmp <= mtimecmp_next_4
    mscratch <= mux((io_stall == lit(0, width: 1)), mux(io_expt, mscratch, mscratch_next_4), mscratch)
    mepc <= mepc_next_6
    mcause <= mcause_next_6
    mbadaddr <= mux((io_stall == lit(0, width: 1)), mbadaddr_next_6, mbadaddr)
    mfromhost <= mfromhost_next_16
  end

  behavior do
    csr_addr <= io_inst[31..20]
    rs1_addr <= io_inst[19..15]
    mcpuid_hi <= cat(lit(0, width: 2), lit(0, width: 4))
    mcpuid <= cat(mcpuid_hi, lit(1048832, width: 26))
    mstatus_lo_lo_hi <= cat(self.send(:IE1), self.send(:PRV))
    mstatus_lo_lo <= cat(mstatus_lo_lo_hi, self.send(:IE))
    mstatus_lo_hi_lo <= cat(lit(0, width: 1), self.send(:PRV1))
    mstatus_lo_hi_hi <= cat(lit(0, width: 1), lit(0, width: 2))
    mstatus_lo_hi <= cat(mstatus_lo_hi_hi, mstatus_lo_hi_lo)
    mstatus_lo <= cat(mstatus_lo_hi, mstatus_lo_lo)
    mstatus_hi_lo_hi <= cat(lit(0, width: 2), lit(0, width: 2))
    mstatus_hi_lo <= cat(mstatus_hi_lo_hi, lit(0, width: 2))
    mstatus_hi_hi_lo <= cat(lit(0, width: 5), lit(0, width: 1))
    mstatus_hi_hi_hi <= cat(lit(0, width: 1), lit(0, width: 9))
    mstatus_hi_hi <= cat(mstatus_hi_hi_hi, mstatus_hi_hi_lo)
    mstatus_hi <= cat(mstatus_hi_hi, mstatus_hi_lo)
    mstatus <= cat(mstatus_hi, mstatus_lo)
    mip_lo_lo <= cat(lit(0, width: 1), lit(0, width: 1))
    mip_lo_hi <= cat(self.send(:MSIP), lit(0, width: 1))
    mip_lo <= cat(mip_lo_hi, mip_lo_lo)
    mip_hi_lo <= cat(lit(0, width: 1), lit(0, width: 1))
    mip_hi_hi_hi <= cat(lit(0, width: 24), self.send(:MTIP))
    mip_hi_hi <= cat(mip_hi_hi_hi, lit(0, width: 1))
    mip_hi <= cat(mip_hi_hi, mip_hi_lo)
    mip <= cat(mip_hi, mip_lo)
    mie_lo_lo <= cat(lit(0, width: 1), lit(0, width: 1))
    mie_lo_hi <= cat(self.send(:MSIE), lit(0, width: 1))
    mie_lo <= cat(mie_lo_hi, mie_lo_lo)
    mie_hi_lo <= cat(lit(0, width: 1), lit(0, width: 1))
    mie_hi_hi_hi <= cat(lit(0, width: 24), self.send(:MTIE))
    mie_hi_hi <= cat(mie_hi_hi_hi, lit(0, width: 1))
    mie_hi <= cat(mie_hi_hi, mie_hi_lo)
    mie <= cat(mie_hi, mie_lo)
    _io_out_T_59 <= mux((lit(1921, width: 12) == (csr_addr & lit(4095, width: 12))), mfromhost, mux((lit(768, width: 12) == (csr_addr & lit(4095, width: 12))), mstatus, lit(0, width: 32)))
    _io_out_T_61 <= mux((lit(836, width: 12) == (csr_addr & lit(4095, width: 12))), mip, mux((lit(1920, width: 12) == (csr_addr & lit(4095, width: 12))), mtohost, _io_out_T_59))
    _io_out_T_63 <= mux((lit(834, width: 12) == (csr_addr & lit(4095, width: 12))), mcause, mux((lit(835, width: 12) == (csr_addr & lit(4095, width: 12))), mbadaddr, _io_out_T_61))
    _io_out_T_65 <= mux((lit(832, width: 12) == (csr_addr & lit(4095, width: 12))), mscratch, mux((lit(833, width: 12) == (csr_addr & lit(4095, width: 12))), mepc, _io_out_T_63))
    _io_out_T_67 <= mux((lit(1793, width: 12) == (csr_addr & lit(4095, width: 12))), time, mux((lit(1857, width: 12) == (csr_addr & lit(4095, width: 12))), timeh, _io_out_T_65))
    _io_out_T_69 <= mux((lit(772, width: 12) == (csr_addr & lit(4095, width: 12))), mie, mux((lit(801, width: 12) == (csr_addr & lit(4095, width: 12))), mtimecmp, _io_out_T_67))
    _io_out_T_70 <= mux((lit(770, width: 12) == (csr_addr & lit(4095, width: 12))), lit(0, width: 32), _io_out_T_69)
    _io_out_T_71 <= mux((lit(769, width: 12) == (csr_addr & lit(4095, width: 12))), lit(256, width: 32), _io_out_T_70)
    _io_out_T_72 <= mux((lit(3856, width: 12) == (csr_addr & lit(4095, width: 12))), lit(0, width: 32), _io_out_T_71)
    _io_out_T_73 <= mux((lit(3841, width: 12) == (csr_addr & lit(4095, width: 12))), lit(0, width: 32), _io_out_T_72)
    _io_out_T_75 <= mux((lit(2434, width: 12) == (csr_addr & lit(4095, width: 12))), instreth, mux((lit(3840, width: 12) == (csr_addr & lit(4095, width: 12))), mcpuid, _io_out_T_73))
    _io_out_T_77 <= mux((lit(2432, width: 12) == (csr_addr & lit(4095, width: 12))), cycleh, mux((lit(2433, width: 12) == (csr_addr & lit(4095, width: 12))), timeh, _io_out_T_75))
    _io_out_T_79 <= mux((lit(2305, width: 12) == (csr_addr & lit(4095, width: 12))), time, mux((lit(2306, width: 12) == (csr_addr & lit(4095, width: 12))), instret, _io_out_T_77))
    _io_out_T_81 <= mux((lit(3202, width: 12) == (csr_addr & lit(4095, width: 12))), instreth, mux((lit(2304, width: 12) == (csr_addr & lit(4095, width: 12))), cycle, _io_out_T_79))
    _io_out_T_83 <= mux((lit(3200, width: 12) == (csr_addr & lit(4095, width: 12))), cycleh, mux((lit(3201, width: 12) == (csr_addr & lit(4095, width: 12))), timeh, _io_out_T_81))
    _io_out_T_85 <= mux((lit(3073, width: 12) == (csr_addr & lit(4095, width: 12))), time, mux((lit(3074, width: 12) == (csr_addr & lit(4095, width: 12))), instret, _io_out_T_83))
    privValid <= csr_addr[9..8].ule(self.send(:PRV))
    privInst <= (io_cmd == lit(4, width: 3))
    isEcall <= ((privInst & (csr_addr[0] == lit(0, width: 1))) & (csr_addr[8] == lit(0, width: 1)))
    isEbreak <= ((privInst & csr_addr[0]) & (csr_addr[8] == lit(0, width: 1)))
    isEret <= ((privInst & (csr_addr[0] == lit(0, width: 1))) & csr_addr[8])
    _csrValid_T_58 <= ((lit(3072, width: 12) == (csr_addr & lit(4095, width: 12))) | (lit(3073, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_60 <= ((_csrValid_T_58 | (lit(3074, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(3200, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_62 <= ((_csrValid_T_60 | (lit(3201, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(3202, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_64 <= ((_csrValid_T_62 | (lit(2304, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(2305, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_66 <= ((_csrValid_T_64 | (lit(2306, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(2432, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_68 <= ((_csrValid_T_66 | (lit(2433, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(2434, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_70 <= ((_csrValid_T_68 | (lit(3840, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(3841, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_72 <= ((_csrValid_T_70 | (lit(3856, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(769, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_74 <= ((_csrValid_T_72 | (lit(770, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(772, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_76 <= ((_csrValid_T_74 | (lit(801, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(1793, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_78 <= ((_csrValid_T_76 | (lit(1857, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(832, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_80 <= ((_csrValid_T_78 | (lit(833, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(834, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_82 <= ((_csrValid_T_80 | (lit(835, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(836, width: 12) == (csr_addr & lit(4095, width: 12))))
    _csrValid_T_84 <= ((_csrValid_T_82 | (lit(1920, width: 12) == (csr_addr & lit(4095, width: 12)))) | (lit(1921, width: 12) == (csr_addr & lit(4095, width: 12))))
    csrValid <= (_csrValid_T_84 | (lit(768, width: 12) == (csr_addr & lit(4095, width: 12))))
    csrRO <= ((reduce_and(csr_addr[11..10]) | (csr_addr == lit(769, width: 12))) | (csr_addr == lit(770, width: 12)))
    wen <= ((io_cmd == lit(1, width: 3)) | (io_cmd[1] & reduce_or(rs1_addr)))
    _wdata_T_6 <= mux((lit(2, width: 3) == io_cmd), (io_out | io_in), mux((lit(1, width: 3) == io_cmd), io_in, lit(0, width: 32)))
    wdata <= mux((lit(3, width: 3) == io_cmd), (io_out & (~io_in)), _wdata_T_6)
    iaddrInvalid <= (io_pc_check & io_addr[1])
    _laddrInvalid_T_7 <= mux((lit(2, width: 3) == io_ld_type), io_addr[0], mux((lit(1, width: 3) == io_ld_type), reduce_or(io_addr[1..0]), lit(0, width: 1)))
    laddrInvalid <= mux((lit(4, width: 3) == io_ld_type), io_addr[0], _laddrInvalid_T_7)
    saddrInvalid <= mux((lit(2, width: 2) == io_st_type), io_addr[0], mux((lit(1, width: 2) == io_st_type), reduce_or(io_addr[1..0]), lit(0, width: 1)))
    _io_expt_T_8 <= (reduce_or(io_cmd[1..0]) & ((csrValid == lit(0, width: 1)) | (privValid == lit(0, width: 1))))
    _io_expt_T_11 <= (((((io_illegal | iaddrInvalid) | laddrInvalid) | saddrInvalid) | _io_expt_T_8) | (wen & csrRO))
    _io_evec_T_2 <= (lit(256, width: 32) + cat(lit(0, width: 24), cat(self.send(:PRV), lit(0, width: 6))))[31..0]
    isInstRet <= (((io_inst != lit(19, width: 32)) & (((io_expt == lit(0, width: 1)) | isEcall) | isEbreak)) & (io_stall == lit(0, width: 1)))
    _mcause_T_3 <= mux(isEcall, (lit(8, width: 4) + cat(lit(0, width: 2), self.send(:PRV)))[3..0], cat(lit(0, width: 2), mux(isEbreak, lit(3, width: 2), lit(2, width: 2))))
    _mcause_T_6 <= mux(iaddrInvalid, lit(0, width: 4), mux(laddrInvalid, lit(4, width: 4), mux(saddrInvalid, lit(6, width: 4), _mcause_T_3)))
    instreth_next_1 <= mux((csr_addr == lit(2434, width: 12)), wdata, mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth))
    timeh_next_1 <= mux((csr_addr == lit(2433, width: 12)), wdata, mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh))
    instreth_next_2 <= mux((csr_addr == lit(2433, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_1)
    timeh_next_2 <= mux((csr_addr == lit(2432, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_1)
    cycleh_next_1 <= mux((csr_addr == lit(2432, width: 12)), wdata, mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh))
    instreth_next_3 <= mux((csr_addr == lit(2432, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_2)
    timeh_next_3 <= mux((csr_addr == lit(2306, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_2)
    cycleh_next_2 <= mux((csr_addr == lit(2306, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_1)
    instret_next_1 <= mux((csr_addr == lit(2306, width: 12)), wdata, mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret))
    instreth_next_4 <= mux((csr_addr == lit(2306, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_3)
    timeh_next_4 <= mux((csr_addr == lit(2305, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_3)
    cycleh_next_3 <= mux((csr_addr == lit(2305, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_2)
    instret_next_2 <= mux((csr_addr == lit(2305, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_1)
    instreth_next_5 <= mux((csr_addr == lit(2305, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_4)
    time_next_1 <= mux((csr_addr == lit(2304, width: 12)), (time + lit(1, width: 32))[31..0], mux((csr_addr == lit(2305, width: 12)), wdata, (time + lit(1, width: 32))[31..0]))
    timeh_next_5 <= mux((csr_addr == lit(2304, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_4)
    cycleh_next_4 <= mux((csr_addr == lit(2304, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_3)
    instret_next_3 <= mux((csr_addr == lit(2304, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_2)
    instreth_next_6 <= mux((csr_addr == lit(2304, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_5)
    timeh_next_6 <= mux((csr_addr == lit(1921, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_5)
    cycle_next_1 <= mux((csr_addr == lit(1921, width: 12)), (cycle + lit(1, width: 32))[31..0], mux((csr_addr == lit(2304, width: 12)), wdata, (cycle + lit(1, width: 32))[31..0]))
    cycleh_next_5 <= mux((csr_addr == lit(1921, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_4)
    instret_next_4 <= mux((csr_addr == lit(1921, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_3)
    instreth_next_7 <= mux((csr_addr == lit(1921, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_6)
    mfromhost_next_1 <= mux((csr_addr == lit(1921, width: 12)), wdata, mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost))
    time_next_2 <= mux((csr_addr == lit(1920, width: 12)), (time + lit(1, width: 32))[31..0], mux((csr_addr == lit(1921, width: 12)), (time + lit(1, width: 32))[31..0], time_next_1))
    timeh_next_7 <= mux((csr_addr == lit(1920, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_6)
    cycleh_next_6 <= mux((csr_addr == lit(1920, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_5)
    instret_next_5 <= mux((csr_addr == lit(1920, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_4)
    instreth_next_8 <= mux((csr_addr == lit(1920, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_7)
    mfromhost_next_2 <= mux((csr_addr == lit(1920, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_1)
    timeh_next_8 <= mux((csr_addr == lit(835, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_7)
    cycle_next_2 <= mux((csr_addr == lit(835, width: 12)), (cycle + lit(1, width: 32))[31..0], mux((csr_addr == lit(1920, width: 12)), (cycle + lit(1, width: 32))[31..0], cycle_next_1))
    cycleh_next_7 <= mux((csr_addr == lit(835, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_6)
    instret_next_6 <= mux((csr_addr == lit(835, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_5)
    instreth_next_9 <= mux((csr_addr == lit(835, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_8)
    mtohost_next_1 <= mux((csr_addr == lit(835, width: 12)), mtohost, mux((csr_addr == lit(1920, width: 12)), wdata, mtohost))
    mfromhost_next_3 <= mux((csr_addr == lit(835, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_2)
    time_next_3 <= mux((csr_addr == lit(834, width: 12)), (time + lit(1, width: 32))[31..0], mux((csr_addr == lit(835, width: 12)), (time + lit(1, width: 32))[31..0], time_next_2))
    timeh_next_9 <= mux((csr_addr == lit(834, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_8)
    cycleh_next_8 <= mux((csr_addr == lit(834, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_7)
    instret_next_7 <= mux((csr_addr == lit(834, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_6)
    instreth_next_10 <= mux((csr_addr == lit(834, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_9)
    mbadaddr_next_1 <= mux((csr_addr == lit(834, width: 12)), mbadaddr, mux((csr_addr == lit(835, width: 12)), wdata, mbadaddr))
    mfromhost_next_4 <= mux((csr_addr == lit(834, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_3)
    timeh_next_10 <= mux((csr_addr == lit(833, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_9)
    cycle_next_3 <= mux((csr_addr == lit(833, width: 12)), (cycle + lit(1, width: 32))[31..0], mux((csr_addr == lit(834, width: 12)), (cycle + lit(1, width: 32))[31..0], cycle_next_2))
    cycleh_next_9 <= mux((csr_addr == lit(833, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_8)
    instret_next_8 <= mux((csr_addr == lit(833, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_7)
    instreth_next_11 <= mux((csr_addr == lit(833, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_10)
    mepc_next_1 <= mux((csr_addr == lit(833, width: 12)), (cat(lit(0, width: 3), (wdata >> lit(2, width: 2))) << lit(2, width: 2))[31..0], mepc)
    mcause_next_1 <= mux((csr_addr == lit(833, width: 12)), mcause, mux((csr_addr == lit(834, width: 12)), (wdata & lit(2147483663, width: 32)), mcause))
    mtohost_next_2 <= mux((csr_addr == lit(833, width: 12)), mtohost, mux((csr_addr == lit(834, width: 12)), mtohost, mtohost_next_1))
    mfromhost_next_5 <= mux((csr_addr == lit(833, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_4)
    time_next_4 <= mux((csr_addr == lit(832, width: 12)), (time + lit(1, width: 32))[31..0], mux((csr_addr == lit(833, width: 12)), (time + lit(1, width: 32))[31..0], time_next_3))
    timeh_next_11 <= mux((csr_addr == lit(832, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_10)
    cycleh_next_10 <= mux((csr_addr == lit(832, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_9)
    instret_next_9 <= mux((csr_addr == lit(832, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_8)
    instreth_next_12 <= mux((csr_addr == lit(832, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_11)
    mbadaddr_next_2 <= mux((csr_addr == lit(832, width: 12)), mbadaddr, mux((csr_addr == lit(833, width: 12)), mbadaddr, mbadaddr_next_1))
    mfromhost_next_6 <= mux((csr_addr == lit(832, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_5)
    timeh_next_12 <= mux((csr_addr == lit(801, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_11)
    cycle_next_4 <= mux((csr_addr == lit(801, width: 12)), (cycle + lit(1, width: 32))[31..0], mux((csr_addr == lit(832, width: 12)), (cycle + lit(1, width: 32))[31..0], cycle_next_3))
    cycleh_next_11 <= mux((csr_addr == lit(801, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_10)
    instret_next_10 <= mux((csr_addr == lit(801, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_9)
    instreth_next_13 <= mux((csr_addr == lit(801, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_12)
    mscratch_next_1 <= mux((csr_addr == lit(801, width: 12)), mscratch, mux((csr_addr == lit(832, width: 12)), wdata, mscratch))
    mepc_next_2 <= mux((csr_addr == lit(801, width: 12)), mepc, mux((csr_addr == lit(832, width: 12)), mepc, mepc_next_1))
    mcause_next_2 <= mux((csr_addr == lit(801, width: 12)), mcause, mux((csr_addr == lit(832, width: 12)), mcause, mcause_next_1))
    mtohost_next_3 <= mux((csr_addr == lit(801, width: 12)), mtohost, mux((csr_addr == lit(832, width: 12)), mtohost, mtohost_next_2))
    mfromhost_next_7 <= mux((csr_addr == lit(801, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_6)
    time_next_5 <= mux((csr_addr == lit(1857, width: 12)), (time + lit(1, width: 32))[31..0], mux((csr_addr == lit(801, width: 12)), (time + lit(1, width: 32))[31..0], time_next_4))
    cycleh_next_12 <= mux((csr_addr == lit(1857, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_11)
    instret_next_11 <= mux((csr_addr == lit(1857, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_10)
    instreth_next_14 <= mux((csr_addr == lit(1857, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_13)
    mtimecmp_next_1 <= mux((csr_addr == lit(1857, width: 12)), mtimecmp, mux((csr_addr == lit(801, width: 12)), wdata, mtimecmp))
    mbadaddr_next_3 <= mux((csr_addr == lit(1857, width: 12)), mbadaddr, mux((csr_addr == lit(801, width: 12)), mbadaddr, mbadaddr_next_2))
    mfromhost_next_8 <= mux((csr_addr == lit(1857, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_7)
    timeh_next_13 <= mux((csr_addr == lit(1793, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), mux((csr_addr == lit(1857, width: 12)), wdata, timeh_next_12))
    cycle_next_5 <= mux((csr_addr == lit(1793, width: 12)), (cycle + lit(1, width: 32))[31..0], mux((csr_addr == lit(1857, width: 12)), (cycle + lit(1, width: 32))[31..0], cycle_next_4))
    cycleh_next_13 <= mux((csr_addr == lit(1793, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_12)
    instret_next_12 <= mux((csr_addr == lit(1793, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_11)
    instreth_next_15 <= mux((csr_addr == lit(1793, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_14)
    mscratch_next_2 <= mux((csr_addr == lit(1793, width: 12)), mscratch, mux((csr_addr == lit(1857, width: 12)), mscratch, mscratch_next_1))
    mepc_next_3 <= mux((csr_addr == lit(1793, width: 12)), mepc, mux((csr_addr == lit(1857, width: 12)), mepc, mepc_next_2))
    mcause_next_3 <= mux((csr_addr == lit(1793, width: 12)), mcause, mux((csr_addr == lit(1857, width: 12)), mcause, mcause_next_2))
    mtohost_next_4 <= mux((csr_addr == lit(1793, width: 12)), mtohost, mux((csr_addr == lit(1857, width: 12)), mtohost, mtohost_next_3))
    mfromhost_next_9 <= mux((csr_addr == lit(1793, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_8)
    time_next_6 <= mux((csr_addr == lit(772, width: 12)), (time + lit(1, width: 32))[31..0], mux((csr_addr == lit(1793, width: 12)), wdata, time_next_5))
    timeh_next_14 <= mux((csr_addr == lit(772, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_13)
    cycleh_next_14 <= mux((csr_addr == lit(772, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_13)
    instret_next_13 <= mux((csr_addr == lit(772, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_12)
    instreth_next_16 <= mux((csr_addr == lit(772, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_15)
    mtimecmp_next_2 <= mux((csr_addr == lit(772, width: 12)), mtimecmp, mux((csr_addr == lit(1793, width: 12)), mtimecmp, mtimecmp_next_1))
    mbadaddr_next_4 <= mux((csr_addr == lit(772, width: 12)), mbadaddr, mux((csr_addr == lit(1793, width: 12)), mbadaddr, mbadaddr_next_3))
    mfromhost_next_10 <= mux((csr_addr == lit(772, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_9)
    timeh_next_15 <= mux((csr_addr == lit(836, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_14)
    cycle_next_6 <= mux((csr_addr == lit(836, width: 12)), (cycle + lit(1, width: 32))[31..0], mux((csr_addr == lit(772, width: 12)), (cycle + lit(1, width: 32))[31..0], cycle_next_5))
    cycleh_next_15 <= mux((csr_addr == lit(836, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_14)
    instret_next_14 <= mux((csr_addr == lit(836, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_13)
    instreth_next_17 <= mux((csr_addr == lit(836, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_16)
    self.send(:MTIE_next_1) <= mux((csr_addr == lit(836, width: 12)), self.send(:MTIE), mux((csr_addr == lit(772, width: 12)), wdata[7], self.send(:MTIE)))
    self.send(:MSIE_next_1) <= mux((csr_addr == lit(836, width: 12)), self.send(:MSIE), mux((csr_addr == lit(772, width: 12)), wdata[3], self.send(:MSIE)))
    mscratch_next_3 <= mux((csr_addr == lit(836, width: 12)), mscratch, mux((csr_addr == lit(772, width: 12)), mscratch, mscratch_next_2))
    mepc_next_4 <= mux((csr_addr == lit(836, width: 12)), mepc, mux((csr_addr == lit(772, width: 12)), mepc, mepc_next_3))
    mcause_next_4 <= mux((csr_addr == lit(836, width: 12)), mcause, mux((csr_addr == lit(772, width: 12)), mcause, mcause_next_3))
    mtohost_next_5 <= mux((csr_addr == lit(836, width: 12)), mtohost, mux((csr_addr == lit(772, width: 12)), mtohost, mtohost_next_4))
    mfromhost_next_11 <= mux((csr_addr == lit(836, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_10)
    time_next_7 <= mux((csr_addr == lit(768, width: 12)), (time + lit(1, width: 32))[31..0], mux((csr_addr == lit(836, width: 12)), (time + lit(1, width: 32))[31..0], time_next_6))
    timeh_next_16 <= mux((csr_addr == lit(768, width: 12)), mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_15)
    cycleh_next_16 <= mux((csr_addr == lit(768, width: 12)), mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_15)
    instret_next_15 <= mux((csr_addr == lit(768, width: 12)), mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_14)
    instreth_next_18 <= mux((csr_addr == lit(768, width: 12)), mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_17)
    self.send(:MTIP_next_1) <= mux((csr_addr == lit(768, width: 12)), self.send(:MTIP), mux((csr_addr == lit(836, width: 12)), wdata[7], self.send(:MTIP)))
    self.send(:MSIP_next_1) <= mux((csr_addr == lit(768, width: 12)), self.send(:MSIP), mux((csr_addr == lit(836, width: 12)), wdata[3], self.send(:MSIP)))
    mtimecmp_next_3 <= mux((csr_addr == lit(768, width: 12)), mtimecmp, mux((csr_addr == lit(836, width: 12)), mtimecmp, mtimecmp_next_2))
    mbadaddr_next_5 <= mux((csr_addr == lit(768, width: 12)), mbadaddr, mux((csr_addr == lit(836, width: 12)), mbadaddr, mbadaddr_next_4))
    mfromhost_next_12 <= mux((csr_addr == lit(768, width: 12)), mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_11)
    cycle_next_7 <= mux(wen, mux((csr_addr == lit(768, width: 12)), (cycle + lit(1, width: 32))[31..0], cycle_next_6), (cycle + lit(1, width: 32))[31..0])
    cycleh_next_17 <= mux(wen, cycleh_next_16, mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh))
    instreth_next_19 <= mux(wen, instreth_next_18, mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth))
    self.send(:PRV_next_1) <= mux(wen, mux((csr_addr == lit(768, width: 12)), wdata[2..1], self.send(:PRV)), self.send(:PRV))
    self.send(:PRV1_next_1) <= mux(wen, mux((csr_addr == lit(768, width: 12)), wdata[5..4], self.send(:PRV1)), self.send(:PRV1))
    self.send(:IE_next_1) <= mux(wen, mux((csr_addr == lit(768, width: 12)), wdata[0], self.send(:IE)), self.send(:IE))
    self.send(:IE1_next_1) <= mux(wen, mux((csr_addr == lit(768, width: 12)), wdata[3], self.send(:IE1)), self.send(:IE1))
    self.send(:MTIE_next_2) <= mux(wen, mux((csr_addr == lit(768, width: 12)), self.send(:MTIE), self.send(:MTIE_next_1)), self.send(:MTIE))
    self.send(:MSIE_next_2) <= mux(wen, mux((csr_addr == lit(768, width: 12)), self.send(:MSIE), self.send(:MSIE_next_1)), self.send(:MSIE))
    mfromhost_next_13 <= mux(wen, mfromhost_next_12, mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost))
    time_next_8 <= mux(isEret, (time + lit(1, width: 32))[31..0], mux(wen, time_next_7, (time + lit(1, width: 32))[31..0]))
    timeh_next_17 <= mux(isEret, mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), mux(wen, timeh_next_16, mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh)))
    cycleh_next_18 <= mux(isEret, mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_17)
    instret_next_16 <= mux(isEret, mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), mux(wen, instret_next_15, mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret)))
    instreth_next_20 <= mux(isEret, mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_19)
    mscratch_next_4 <= mux(isEret, mscratch, mux(wen, mux((csr_addr == lit(768, width: 12)), mscratch, mscratch_next_3), mscratch))
    mepc_next_5 <= mux(isEret, mepc, mux(wen, mux((csr_addr == lit(768, width: 12)), mepc, mepc_next_4), mepc))
    mcause_next_5 <= mux(isEret, mcause, mux(wen, mux((csr_addr == lit(768, width: 12)), mcause, mcause_next_4), mcause))
    mtohost_next_6 <= mux(isEret, mtohost, mux(wen, mux((csr_addr == lit(768, width: 12)), mtohost, mtohost_next_5), mtohost))
    mfromhost_next_14 <= mux(isEret, mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_13)
    timeh_next_18 <= mux(io_expt, mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh), timeh_next_17)
    cycle_next_8 <= mux(io_expt, (cycle + lit(1, width: 32))[31..0], mux(isEret, (cycle + lit(1, width: 32))[31..0], cycle_next_7))
    cycleh_next_19 <= mux(io_expt, mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh), cycleh_next_18)
    instret_next_17 <= mux(io_expt, mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret), instret_next_16)
    instreth_next_21 <= mux(io_expt, mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth), instreth_next_20)
    self.send(:MTIP_next_2) <= mux(io_expt, self.send(:MTIP), mux(isEret, self.send(:MTIP), mux(wen, self.send(:MTIP_next_1), self.send(:MTIP))))
    self.send(:MSIP_next_2) <= mux(io_expt, self.send(:MSIP), mux(isEret, self.send(:MSIP), mux(wen, self.send(:MSIP_next_1), self.send(:MSIP))))
    mbadaddr_next_6 <= mux(io_expt, mux(((iaddrInvalid | laddrInvalid) | saddrInvalid), io_addr, mbadaddr), mux(isEret, mbadaddr, mux(wen, mbadaddr_next_5, mbadaddr)))
    mfromhost_next_15 <= mux(io_expt, mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost), mfromhost_next_14)
    time_next_9 <= mux((io_stall == lit(0, width: 1)), mux(io_expt, (time + lit(1, width: 32))[31..0], time_next_8), (time + lit(1, width: 32))[31..0])
    timeh_next_19 <= mux((io_stall == lit(0, width: 1)), timeh_next_18, mux(reduce_and(time), (timeh + lit(1, width: 32))[31..0], timeh))
    cycleh_next_20 <= mux((io_stall == lit(0, width: 1)), cycleh_next_19, mux(reduce_and(cycle), (cycleh + lit(1, width: 32))[31..0], cycleh))
    instret_next_18 <= mux((io_stall == lit(0, width: 1)), instret_next_17, mux(isInstRet, (instret + lit(1, width: 32))[31..0], instret))
    instreth_next_22 <= mux((io_stall == lit(0, width: 1)), instreth_next_21, mux((isInstRet & reduce_and(instret)), (instreth + lit(1, width: 32))[31..0], instreth))
    self.send(:PRV_next_2) <= mux((io_stall == lit(0, width: 1)), mux(io_expt, lit(3, width: 2), mux(isEret, self.send(:PRV1), self.send(:PRV_next_1))), self.send(:PRV))
    self.send(:PRV1_next_2) <= mux((io_stall == lit(0, width: 1)), mux(io_expt, self.send(:PRV), mux(isEret, lit(0, width: 2), self.send(:PRV1_next_1))), self.send(:PRV1))
    self.send(:IE_next_2) <= mux((io_stall == lit(0, width: 1)), mux(io_expt, lit(0, width: 1), mux(isEret, self.send(:IE1), self.send(:IE_next_1))), self.send(:IE))
    self.send(:IE1_next_2) <= mux((io_stall == lit(0, width: 1)), mux(io_expt, self.send(:IE), mux(isEret, lit(1, width: 1), self.send(:IE1_next_1))), self.send(:IE1))
    self.send(:MTIE_next_3) <= mux((io_stall == lit(0, width: 1)), mux(io_expt, self.send(:MTIE), mux(isEret, self.send(:MTIE), self.send(:MTIE_next_2))), self.send(:MTIE))
    self.send(:MSIE_next_3) <= mux((io_stall == lit(0, width: 1)), mux(io_expt, self.send(:MSIE), mux(isEret, self.send(:MSIE), self.send(:MSIE_next_2))), self.send(:MSIE))
    mtimecmp_next_4 <= mux((io_stall == lit(0, width: 1)), mux(io_expt, mtimecmp, mux(isEret, mtimecmp, mux(wen, mtimecmp_next_3, mtimecmp))), mtimecmp)
    mepc_next_6 <= mux((io_stall == lit(0, width: 1)), mux(io_expt, cat(io_pc[31..2], lit(0, width: 2)), mepc_next_5), mepc)
    mcause_next_6 <= mux((io_stall == lit(0, width: 1)), mux(io_expt, cat(lit(0, width: 28), _mcause_T_6), mcause_next_5), mcause)
    mfromhost_next_16 <= mux((io_stall == lit(0, width: 1)), mfromhost_next_15, mux(io_host_fromhost_valid, io_host_fromhost_bits, mfromhost))
    io_host_tohost <= mtohost
    io_out <= mux((lit(3072, width: 12) == (csr_addr & lit(4095, width: 12))), cycle, _io_out_T_85)
    io_expt <= (((_io_expt_T_11 | (privInst & (privValid == lit(0, width: 1)))) | isEcall) | isEbreak)
    io_evec <= _io_evec_T_2
    io_epc <= mepc
  end
end
