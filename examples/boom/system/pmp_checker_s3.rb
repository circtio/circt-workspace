# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/PMPChecker_s3.sv:2 (fixed configuration)
class PmpCheckerS3 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "PMPChecker_s3"
  end

  input :io_prv, width: 2
  input :io_pmp_0_cfg_l
  input :io_pmp_0_cfg_a, width: 2
  input :io_pmp_0_cfg_x
  input :io_pmp_0_cfg_w
  input :io_pmp_0_cfg_r
  input :io_pmp_0_addr, width: 30
  input :io_pmp_0_mask, width: 32
  input :io_pmp_1_cfg_l
  input :io_pmp_1_cfg_a, width: 2
  input :io_pmp_1_cfg_x
  input :io_pmp_1_cfg_w
  input :io_pmp_1_cfg_r
  input :io_pmp_1_addr, width: 30
  input :io_pmp_1_mask, width: 32
  input :io_pmp_2_cfg_l
  input :io_pmp_2_cfg_a, width: 2
  input :io_pmp_2_cfg_x
  input :io_pmp_2_cfg_w
  input :io_pmp_2_cfg_r
  input :io_pmp_2_addr, width: 30
  input :io_pmp_2_mask, width: 32
  input :io_pmp_3_cfg_l
  input :io_pmp_3_cfg_a, width: 2
  input :io_pmp_3_cfg_x
  input :io_pmp_3_cfg_w
  input :io_pmp_3_cfg_r
  input :io_pmp_3_addr, width: 30
  input :io_pmp_3_mask, width: 32
  input :io_pmp_4_cfg_l
  input :io_pmp_4_cfg_a, width: 2
  input :io_pmp_4_cfg_x
  input :io_pmp_4_cfg_w
  input :io_pmp_4_cfg_r
  input :io_pmp_4_addr, width: 30
  input :io_pmp_4_mask, width: 32
  input :io_pmp_5_cfg_l
  input :io_pmp_5_cfg_a, width: 2
  input :io_pmp_5_cfg_x
  input :io_pmp_5_cfg_w
  input :io_pmp_5_cfg_r
  input :io_pmp_5_addr, width: 30
  input :io_pmp_5_mask, width: 32
  input :io_pmp_6_cfg_l
  input :io_pmp_6_cfg_a, width: 2
  input :io_pmp_6_cfg_x
  input :io_pmp_6_cfg_w
  input :io_pmp_6_cfg_r
  input :io_pmp_6_addr, width: 30
  input :io_pmp_6_mask, width: 32
  input :io_pmp_7_cfg_l
  input :io_pmp_7_cfg_a, width: 2
  input :io_pmp_7_cfg_x
  input :io_pmp_7_cfg_w
  input :io_pmp_7_cfg_r
  input :io_pmp_7_addr, width: 30
  input :io_pmp_7_mask, width: 32
  input :io_addr, width: 32
  input :io_size, width: 2
  output :io_r
  output :io_w
  output :io_x

  wire :_res_aligned_lsbMask_T_14, width: 6
  wire :res_hit
  wire :res_ignore
  wire :res_aligned_lsbMask, width: 3
  wire :res_aligned
  wire :res_hit_1
  wire :res_ignore_1
  wire :res_aligned_lsbMask_1, width: 3
  wire :res_aligned_1
  wire :res_hit_2
  wire :res_ignore_2
  wire :res_aligned_lsbMask_2, width: 3
  wire :res_aligned_2
  wire :res_hit_3
  wire :res_ignore_3
  wire :res_aligned_lsbMask_3, width: 3
  wire :res_aligned_3
  wire :res_hit_4
  wire :res_ignore_4
  wire :res_aligned_lsbMask_4, width: 3
  wire :res_aligned_4
  wire :res_hit_5
  wire :res_ignore_5
  wire :res_aligned_lsbMask_5, width: 3
  wire :res_aligned_5
  wire :res_hit_6
  wire :res_ignore_6
  wire :res_aligned_lsbMask_6, width: 3
  wire :res_aligned_6
  wire :res_hit_7
  wire :res_ignore_7
  wire :res_aligned_lsbMask_7, width: 3
  wire :res_aligned_7

  behavior do
    _res_aligned_lsbMask_T_14 <= (lit(7, width: 6) << io_size)
    _res_hit_1 = ((io_addr[2..0] ^ cat(io_pmp_7_addr[0], lit(0, width: 2))) & (~(io_pmp_7_mask[2..0] | (~_res_aligned_lsbMask_T_14[2..0]))))
    _res_hit_2 = ((((io_addr[31..3] ^ io_pmp_7_addr[29..1]) & (~io_pmp_7_mask[31..3])) == lit(0, width: 29)) & (_res_hit_1 == lit(0, width: 3)))
    _res_hit_3 = ((io_addr[2..0] | (~_res_aligned_lsbMask_T_14[2..0])) < cat(io_pmp_6_addr[0], lit(0, width: 2)))
    _res_hit_4 = ((io_addr[31..3] < io_pmp_6_addr[29..1]) | (((io_addr[31..3] ^ io_pmp_6_addr[29..1]) == lit(0, width: 29)) & _res_hit_3))
    _res_hit_5 = (((io_addr[31..3] ^ io_pmp_7_addr[29..1]) == lit(0, width: 29)) & (io_addr[2..0] < cat(io_pmp_7_addr[0], lit(0, width: 2))))
    res_hit <= mux(io_pmp_7_cfg_a[1], _res_hit_2, ((io_pmp_7_cfg_a[0] & (~_res_hit_4)) & ((io_addr[31..3] < io_pmp_7_addr[29..1]) | _res_hit_5)))
    res_ignore <= (io_prv[1] & (~io_pmp_7_cfg_l))
    res_aligned_lsbMask <= (~_res_aligned_lsbMask_T_14[2..0])
    _res_aligned_6 = ((((io_addr[31..3] ^ io_pmp_6_addr[29..1]) == lit(0, width: 29)) & io_pmp_6_addr[0]) & (~io_addr[2]))
    _res_aligned_7 = ((((io_addr[31..3] ^ io_pmp_7_addr[29..1]) == lit(0, width: 29)) & io_pmp_7_addr[0]) & (io_addr[2] | res_aligned_lsbMask[2]))
    res_aligned <= mux(io_pmp_7_cfg_a[1], ((res_aligned_lsbMask & (~io_pmp_7_mask[2..0])) == lit(0, width: 3)), (~(_res_aligned_6 | _res_aligned_7)))
    _res_hit_1_8 = ((io_addr[2..0] ^ cat(io_pmp_6_addr[0], lit(0, width: 2))) & (~(io_pmp_6_mask[2..0] | (~_res_aligned_lsbMask_T_14[2..0]))))
    _res_hit_1_9 = ((((io_addr[31..3] ^ io_pmp_6_addr[29..1]) & (~io_pmp_6_mask[31..3])) == lit(0, width: 29)) & (_res_hit_1_8 == lit(0, width: 3)))
    _res_hit_1_10 = ((io_addr[2..0] | (~_res_aligned_lsbMask_T_14[2..0])) < cat(io_pmp_5_addr[0], lit(0, width: 2)))
    _res_hit_1_11 = ((io_addr[31..3] < io_pmp_5_addr[29..1]) | (((io_addr[31..3] ^ io_pmp_5_addr[29..1]) == lit(0, width: 29)) & _res_hit_1_10))
    _res_hit_1_12 = (((io_addr[31..3] ^ io_pmp_6_addr[29..1]) == lit(0, width: 29)) & (io_addr[2..0] < cat(io_pmp_6_addr[0], lit(0, width: 2))))
    _res_hit_1_13 = ((io_pmp_6_cfg_a[0] & (~_res_hit_1_11)) & ((io_addr[31..3] < io_pmp_6_addr[29..1]) | _res_hit_1_12))
    res_hit_1 <= mux(io_pmp_6_cfg_a[1], _res_hit_1_9, _res_hit_1_13)
    res_ignore_1 <= (io_prv[1] & (~io_pmp_6_cfg_l))
    res_aligned_lsbMask_1 <= (~_res_aligned_lsbMask_T_14[2..0])
    _res_aligned_1_14 = ((((io_addr[31..3] ^ io_pmp_5_addr[29..1]) == lit(0, width: 29)) & io_pmp_5_addr[0]) & (~io_addr[2]))
    _res_aligned_1_15 = ((((io_addr[31..3] ^ io_pmp_6_addr[29..1]) == lit(0, width: 29)) & io_pmp_6_addr[0]) & (io_addr[2] | res_aligned_lsbMask_1[2]))
    res_aligned_1 <= mux(io_pmp_6_cfg_a[1], ((res_aligned_lsbMask_1 & (~io_pmp_6_mask[2..0])) == lit(0, width: 3)), (~(_res_aligned_1_14 | _res_aligned_1_15)))
    _res_hit_2_16 = ((io_addr[2..0] ^ cat(io_pmp_5_addr[0], lit(0, width: 2))) & (~(io_pmp_5_mask[2..0] | (~_res_aligned_lsbMask_T_14[2..0]))))
    _res_hit_2_17 = ((((io_addr[31..3] ^ io_pmp_5_addr[29..1]) & (~io_pmp_5_mask[31..3])) == lit(0, width: 29)) & (_res_hit_2_16 == lit(0, width: 3)))
    _res_hit_2_18 = ((io_addr[2..0] | (~_res_aligned_lsbMask_T_14[2..0])) < cat(io_pmp_4_addr[0], lit(0, width: 2)))
    _res_hit_2_19 = ((io_addr[31..3] < io_pmp_4_addr[29..1]) | (((io_addr[31..3] ^ io_pmp_4_addr[29..1]) == lit(0, width: 29)) & _res_hit_2_18))
    _res_hit_2_20 = (((io_addr[31..3] ^ io_pmp_5_addr[29..1]) == lit(0, width: 29)) & (io_addr[2..0] < cat(io_pmp_5_addr[0], lit(0, width: 2))))
    _res_hit_2_21 = ((io_pmp_5_cfg_a[0] & (~_res_hit_2_19)) & ((io_addr[31..3] < io_pmp_5_addr[29..1]) | _res_hit_2_20))
    res_hit_2 <= mux(io_pmp_5_cfg_a[1], _res_hit_2_17, _res_hit_2_21)
    res_ignore_2 <= (io_prv[1] & (~io_pmp_5_cfg_l))
    res_aligned_lsbMask_2 <= (~_res_aligned_lsbMask_T_14[2..0])
    _res_aligned_2_22 = ((((io_addr[31..3] ^ io_pmp_4_addr[29..1]) == lit(0, width: 29)) & io_pmp_4_addr[0]) & (~io_addr[2]))
    _res_aligned_2_23 = ((((io_addr[31..3] ^ io_pmp_5_addr[29..1]) == lit(0, width: 29)) & io_pmp_5_addr[0]) & (io_addr[2] | res_aligned_lsbMask_2[2]))
    res_aligned_2 <= mux(io_pmp_5_cfg_a[1], ((res_aligned_lsbMask_2 & (~io_pmp_5_mask[2..0])) == lit(0, width: 3)), (~(_res_aligned_2_22 | _res_aligned_2_23)))
    _res_hit_3_24 = ((io_addr[2..0] ^ cat(io_pmp_4_addr[0], lit(0, width: 2))) & (~(io_pmp_4_mask[2..0] | (~_res_aligned_lsbMask_T_14[2..0]))))
    _res_hit_3_25 = ((((io_addr[31..3] ^ io_pmp_4_addr[29..1]) & (~io_pmp_4_mask[31..3])) == lit(0, width: 29)) & (_res_hit_3_24 == lit(0, width: 3)))
    _res_hit_3_26 = ((io_addr[2..0] | (~_res_aligned_lsbMask_T_14[2..0])) < cat(io_pmp_3_addr[0], lit(0, width: 2)))
    _res_hit_3_27 = ((io_addr[31..3] < io_pmp_3_addr[29..1]) | (((io_addr[31..3] ^ io_pmp_3_addr[29..1]) == lit(0, width: 29)) & _res_hit_3_26))
    _res_hit_3_28 = (((io_addr[31..3] ^ io_pmp_4_addr[29..1]) == lit(0, width: 29)) & (io_addr[2..0] < cat(io_pmp_4_addr[0], lit(0, width: 2))))
    _res_hit_3_29 = ((io_pmp_4_cfg_a[0] & (~_res_hit_3_27)) & ((io_addr[31..3] < io_pmp_4_addr[29..1]) | _res_hit_3_28))
    res_hit_3 <= mux(io_pmp_4_cfg_a[1], _res_hit_3_25, _res_hit_3_29)
    res_ignore_3 <= (io_prv[1] & (~io_pmp_4_cfg_l))
    res_aligned_lsbMask_3 <= (~_res_aligned_lsbMask_T_14[2..0])
    _res_aligned_3_30 = ((((io_addr[31..3] ^ io_pmp_3_addr[29..1]) == lit(0, width: 29)) & io_pmp_3_addr[0]) & (~io_addr[2]))
    _res_aligned_3_31 = ((((io_addr[31..3] ^ io_pmp_4_addr[29..1]) == lit(0, width: 29)) & io_pmp_4_addr[0]) & (io_addr[2] | res_aligned_lsbMask_3[2]))
    res_aligned_3 <= mux(io_pmp_4_cfg_a[1], ((res_aligned_lsbMask_3 & (~io_pmp_4_mask[2..0])) == lit(0, width: 3)), (~(_res_aligned_3_30 | _res_aligned_3_31)))
    _res_hit_4_32 = ((io_addr[2..0] ^ cat(io_pmp_3_addr[0], lit(0, width: 2))) & (~(io_pmp_3_mask[2..0] | (~_res_aligned_lsbMask_T_14[2..0]))))
    _res_hit_4_33 = ((((io_addr[31..3] ^ io_pmp_3_addr[29..1]) & (~io_pmp_3_mask[31..3])) == lit(0, width: 29)) & (_res_hit_4_32 == lit(0, width: 3)))
    _res_hit_4_34 = ((io_addr[2..0] | (~_res_aligned_lsbMask_T_14[2..0])) < cat(io_pmp_2_addr[0], lit(0, width: 2)))
    _res_hit_4_35 = ((io_addr[31..3] < io_pmp_2_addr[29..1]) | (((io_addr[31..3] ^ io_pmp_2_addr[29..1]) == lit(0, width: 29)) & _res_hit_4_34))
    _res_hit_4_36 = (((io_addr[31..3] ^ io_pmp_3_addr[29..1]) == lit(0, width: 29)) & (io_addr[2..0] < cat(io_pmp_3_addr[0], lit(0, width: 2))))
    _res_hit_4_37 = ((io_pmp_3_cfg_a[0] & (~_res_hit_4_35)) & ((io_addr[31..3] < io_pmp_3_addr[29..1]) | _res_hit_4_36))
    res_hit_4 <= mux(io_pmp_3_cfg_a[1], _res_hit_4_33, _res_hit_4_37)
    res_ignore_4 <= (io_prv[1] & (~io_pmp_3_cfg_l))
    res_aligned_lsbMask_4 <= (~_res_aligned_lsbMask_T_14[2..0])
    _res_aligned_4_38 = ((((io_addr[31..3] ^ io_pmp_2_addr[29..1]) == lit(0, width: 29)) & io_pmp_2_addr[0]) & (~io_addr[2]))
    _res_aligned_4_39 = ((((io_addr[31..3] ^ io_pmp_3_addr[29..1]) == lit(0, width: 29)) & io_pmp_3_addr[0]) & (io_addr[2] | res_aligned_lsbMask_4[2]))
    res_aligned_4 <= mux(io_pmp_3_cfg_a[1], ((res_aligned_lsbMask_4 & (~io_pmp_3_mask[2..0])) == lit(0, width: 3)), (~(_res_aligned_4_38 | _res_aligned_4_39)))
    _res_hit_5_40 = ((io_addr[2..0] ^ cat(io_pmp_2_addr[0], lit(0, width: 2))) & (~(io_pmp_2_mask[2..0] | (~_res_aligned_lsbMask_T_14[2..0]))))
    _res_hit_5_41 = ((((io_addr[31..3] ^ io_pmp_2_addr[29..1]) & (~io_pmp_2_mask[31..3])) == lit(0, width: 29)) & (_res_hit_5_40 == lit(0, width: 3)))
    _res_hit_5_42 = ((io_addr[2..0] | (~_res_aligned_lsbMask_T_14[2..0])) < cat(io_pmp_1_addr[0], lit(0, width: 2)))
    _res_hit_5_43 = ((io_addr[31..3] < io_pmp_1_addr[29..1]) | (((io_addr[31..3] ^ io_pmp_1_addr[29..1]) == lit(0, width: 29)) & _res_hit_5_42))
    _res_hit_5_44 = (((io_addr[31..3] ^ io_pmp_2_addr[29..1]) == lit(0, width: 29)) & (io_addr[2..0] < cat(io_pmp_2_addr[0], lit(0, width: 2))))
    _res_hit_5_45 = ((io_pmp_2_cfg_a[0] & (~_res_hit_5_43)) & ((io_addr[31..3] < io_pmp_2_addr[29..1]) | _res_hit_5_44))
    res_hit_5 <= mux(io_pmp_2_cfg_a[1], _res_hit_5_41, _res_hit_5_45)
    res_ignore_5 <= (io_prv[1] & (~io_pmp_2_cfg_l))
    res_aligned_lsbMask_5 <= (~_res_aligned_lsbMask_T_14[2..0])
    _res_aligned_5_46 = ((((io_addr[31..3] ^ io_pmp_1_addr[29..1]) == lit(0, width: 29)) & io_pmp_1_addr[0]) & (~io_addr[2]))
    _res_aligned_5_47 = ((((io_addr[31..3] ^ io_pmp_2_addr[29..1]) == lit(0, width: 29)) & io_pmp_2_addr[0]) & (io_addr[2] | res_aligned_lsbMask_5[2]))
    res_aligned_5 <= mux(io_pmp_2_cfg_a[1], ((res_aligned_lsbMask_5 & (~io_pmp_2_mask[2..0])) == lit(0, width: 3)), (~(_res_aligned_5_46 | _res_aligned_5_47)))
    _res_hit_6_48 = ((io_addr[2..0] ^ cat(io_pmp_1_addr[0], lit(0, width: 2))) & (~(io_pmp_1_mask[2..0] | (~_res_aligned_lsbMask_T_14[2..0]))))
    _res_hit_6_49 = ((((io_addr[31..3] ^ io_pmp_1_addr[29..1]) & (~io_pmp_1_mask[31..3])) == lit(0, width: 29)) & (_res_hit_6_48 == lit(0, width: 3)))
    _res_hit_6_50 = ((io_addr[2..0] | (~_res_aligned_lsbMask_T_14[2..0])) < cat(io_pmp_0_addr[0], lit(0, width: 2)))
    _res_hit_6_51 = ((io_addr[31..3] < io_pmp_0_addr[29..1]) | (((io_addr[31..3] ^ io_pmp_0_addr[29..1]) == lit(0, width: 29)) & _res_hit_6_50))
    _res_hit_6_52 = (((io_addr[31..3] ^ io_pmp_1_addr[29..1]) == lit(0, width: 29)) & (io_addr[2..0] < cat(io_pmp_1_addr[0], lit(0, width: 2))))
    _res_hit_6_53 = ((io_pmp_1_cfg_a[0] & (~_res_hit_6_51)) & ((io_addr[31..3] < io_pmp_1_addr[29..1]) | _res_hit_6_52))
    res_hit_6 <= mux(io_pmp_1_cfg_a[1], _res_hit_6_49, _res_hit_6_53)
    res_ignore_6 <= (io_prv[1] & (~io_pmp_1_cfg_l))
    res_aligned_lsbMask_6 <= (~_res_aligned_lsbMask_T_14[2..0])
    _res_aligned_6_54 = ((((io_addr[31..3] ^ io_pmp_0_addr[29..1]) == lit(0, width: 29)) & io_pmp_0_addr[0]) & (~io_addr[2]))
    _res_aligned_6_55 = ((((io_addr[31..3] ^ io_pmp_1_addr[29..1]) == lit(0, width: 29)) & io_pmp_1_addr[0]) & (io_addr[2] | res_aligned_lsbMask_6[2]))
    res_aligned_6 <= mux(io_pmp_1_cfg_a[1], ((res_aligned_lsbMask_6 & (~io_pmp_1_mask[2..0])) == lit(0, width: 3)), (~(_res_aligned_6_54 | _res_aligned_6_55)))
    _res_hit_7_56 = ((io_addr[2..0] ^ cat(io_pmp_0_addr[0], lit(0, width: 2))) & (~(io_pmp_0_mask[2..0] | (~_res_aligned_lsbMask_T_14[2..0]))))
    _res_hit_7_57 = ((((io_addr[31..3] ^ io_pmp_0_addr[29..1]) & (~io_pmp_0_mask[31..3])) == lit(0, width: 29)) & (_res_hit_7_56 == lit(0, width: 3)))
    _res_hit_7_58 = (((io_addr[31..3] ^ io_pmp_0_addr[29..1]) == lit(0, width: 29)) & (io_addr[2..0] < cat(io_pmp_0_addr[0], lit(0, width: 2))))
    res_hit_7 <= mux(io_pmp_0_cfg_a[1], _res_hit_7_57, (io_pmp_0_cfg_a[0] & ((io_addr[31..3] < io_pmp_0_addr[29..1]) | _res_hit_7_58)))
    res_ignore_7 <= (io_prv[1] & (~io_pmp_0_cfg_l))
    res_aligned_lsbMask_7 <= (~_res_aligned_lsbMask_T_14[2..0])
    _res_aligned_7_59 = ((((io_addr[31..3] ^ io_pmp_0_addr[29..1]) == lit(0, width: 29)) & io_pmp_0_addr[0]) & (io_addr[2] | res_aligned_lsbMask_7[2]))
    res_aligned_7 <= mux(io_pmp_0_cfg_a[1], ((res_aligned_lsbMask_7 & (~io_pmp_0_mask[2..0])) == lit(0, width: 3)), (~_res_aligned_7_59))
    _io_r_60 = mux(res_hit_1, (res_aligned_1 & (io_pmp_6_cfg_r | res_ignore_1)), mux(res_hit, (res_aligned & (io_pmp_7_cfg_r | res_ignore)), io_prv[1]))
    _io_r_61 = mux(res_hit_3, (res_aligned_3 & (io_pmp_4_cfg_r | res_ignore_3)), mux(res_hit_2, (res_aligned_2 & (io_pmp_5_cfg_r | res_ignore_2)), _io_r_60))
    _io_r_62 = mux(res_hit_5, (res_aligned_5 & (io_pmp_2_cfg_r | res_ignore_5)), mux(res_hit_4, (res_aligned_4 & (io_pmp_3_cfg_r | res_ignore_4)), _io_r_61))
    io_r <= mux(res_hit_7, (res_aligned_7 & (io_pmp_0_cfg_r | res_ignore_7)), mux(res_hit_6, (res_aligned_6 & (io_pmp_1_cfg_r | res_ignore_6)), _io_r_62))
    _io_w_63 = mux(res_hit_1, (res_aligned_1 & (io_pmp_6_cfg_w | res_ignore_1)), mux(res_hit, (res_aligned & (io_pmp_7_cfg_w | res_ignore)), io_prv[1]))
    _io_w_64 = mux(res_hit_3, (res_aligned_3 & (io_pmp_4_cfg_w | res_ignore_3)), mux(res_hit_2, (res_aligned_2 & (io_pmp_5_cfg_w | res_ignore_2)), _io_w_63))
    _io_w_65 = mux(res_hit_5, (res_aligned_5 & (io_pmp_2_cfg_w | res_ignore_5)), mux(res_hit_4, (res_aligned_4 & (io_pmp_3_cfg_w | res_ignore_4)), _io_w_64))
    io_w <= mux(res_hit_7, (res_aligned_7 & (io_pmp_0_cfg_w | res_ignore_7)), mux(res_hit_6, (res_aligned_6 & (io_pmp_1_cfg_w | res_ignore_6)), _io_w_65))
    _io_x_66 = mux(res_hit_1, (res_aligned_1 & (io_pmp_6_cfg_x | res_ignore_1)), mux(res_hit, (res_aligned & (io_pmp_7_cfg_x | res_ignore)), io_prv[1]))
    _io_x_67 = mux(res_hit_3, (res_aligned_3 & (io_pmp_4_cfg_x | res_ignore_3)), mux(res_hit_2, (res_aligned_2 & (io_pmp_5_cfg_x | res_ignore_2)), _io_x_66))
    _io_x_68 = mux(res_hit_5, (res_aligned_5 & (io_pmp_2_cfg_x | res_ignore_5)), mux(res_hit_4, (res_aligned_4 & (io_pmp_3_cfg_x | res_ignore_4)), _io_x_67))
    io_x <= mux(res_hit_7, (res_aligned_7 & (io_pmp_0_cfg_x | res_ignore_7)), mux(res_hit_6, (res_aligned_6 & (io_pmp_1_cfg_x | res_ignore_6)), _io_x_68))
  end
end
