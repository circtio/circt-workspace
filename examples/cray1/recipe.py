# SPDX-License-Identifier: MIT
from hardware import ref, replace, array
import runpy

BASE = "Cray_VI-v2.002/Virtue.Infrastructure.Elements/"
CORE = BASE + "Cray-XMP_CPU/"
UNITS = """CPU a_regfile a_res_lut a_scheduler addr_add b_regfile brancher fast_addr_mult
fast_float_mult float_add float_add_lz float_recip imm_gen lz_sub mem_fu.read_write
recip_lut s_const_gen s_regfile s_res_lut s_scheduler scalar_add scalar_logical
scalar_pop_lz scalar_shift t_regfile_hard v_scheduler vec_regfile_hard vector_add
vector_logical vector_pop_parity vector_shift"""
RTL = [CORE + name + ".v" for name in UNITS.split()]
FILES = RTL + [BASE + name + ".vh" for name in ("Cray_type", "Cray_implementation", "Cray_VI_construction")]
GUEST = ["wake.py"]


def prepare():
    array("image", runpy.run_path("guest/wake.py")["words"], 64)
    cpu = ref / RTL[0]
    replace(cpu, "module CPU(clk,", "module CPU(mode, issue, instruction, length, addr0, vec, clk,")
    replace(cpu, "input  wire clk;", """input  wire clk;
output [3:0] mode;
output issue;
output [15:0] instruction;
output [6:0] length;
output [23:0] addr0;
output [63:0] vec;""")
    replace(cpu, "endmodule", """assign mode = execution_mode;
assign issue = issue_vld && cip_vld;
assign instruction = cip;
assign length = vector_length;
assign addr0 = a_a0_data;
assign vec = v_add_out;
endmodule""")
    return ["-I" + str(ref / CORE), "-Wno-WIDTHTRUNC", "-Wno-WIDTHEXPAND", *(ref / name for name in RTL)]
