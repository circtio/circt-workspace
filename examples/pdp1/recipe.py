# SPDX-License-Identifier: MIT
from hardware import ref, array, replace
import runpy

FILES = ["src/definitions.v", "src/cpu.v"]
GUEST = ["figures.py"]
EXTRA = ["divider.v"]
TIMED = True


def prepare():
    from clocked import enable, reviewed
    enable()
    array("program", runpy.run_path("guest/figures.py")["core"], 32)
    rtl = [ref / path for path in FILES]
    fold = reviewed(rtl, "b543e7468883e436e4c5f7b021525468196a19d9bf5a2fe163ef18ed17902675")
    cpu = rtl[1]
    # FPG1 models long memory-cycle delays using a sequencer and a separate
    # wait counter. In between landmarks the only state change is counting.
    # Use the RTL's named states, including indirect address and XCT re-entry.
    # Land on each active state, then evaluate that clock normally.
    replace(cpu, "module cpu (", """module cpu (
   input [11:0] budget,
   output wire [11:0] elapsed,""")
    if not fold:
        replace(cpu, "endmodule", "assign elapsed = 12'd1;\nendmodule")
        return [*rtl, "divider.v"]
    landmarks = ("initial_state", "read_program_counter", "read_instruction_register",
                 "read_data_bus", "get_effective_address", "execute",
                 "check_instruction_duration", "flush_to_ram", "cleanup")
    distances = "".join(f"    cpu_state <= {state} ? {state} - cpu_state :\n"
                        for state in landmarks)
    replace(cpu, "always @(posedge clk) begin", """
wire [7:0] gap =
""" + distances + """    8'd0;
wire [11:0] delay = cpu_state == initial_state ? waste_cycles : {4'b0, gap};
wire one_tick = rst || halt || !cpu_running || pixel_shift_out || WRITE_ENABLE ||
                |console_switches || typewriter_strobe_in || old_typewriter_strobe_in ||
                cpu_state == poweron_state || delay == 0;
assign elapsed = one_tick ? 12'd1 : (budget < delay ? budget : delay);
always @(posedge clk) begin""")
    replace(cpu, "waste_cycles <= waste_cycles - 1'b1;", "waste_cycles <= waste_cycles - elapsed;")
    replace(cpu, "cpu_state <= cpu_state + 1'b1;", "cpu_state <= cpu_state + elapsed[7:0];")
    return [*rtl, "divider.v"]
