# SPDX-License-Identifier: MIT
from pathlib import Path
import runpy

from hardware import array, ref, replace

FILES = ["src/" + name + ".v" for name in ("i8080", "uart", "ram64k", "panel_io", "altair_top")]
GUEST = ["ribbon.py"]


def assemble():
    boot = runpy.run_path("guest/ribbon.py")["program"]
    Path("demo.bin").write_bytes(boot)
    array("program", boot)


def prepare():
    boot = Path("demo.bin").read_bytes()
    # Embed exactly these initial bytes in the HDL as well as the read-only
    # debugger mirror. No file I/O in the WebAssembly elaboration.
    replace(ref / "src/ram64k.v", 'initial $readmemh("boot.hex", mem);',
            "initial begin\n" + "".join(f"    mem[{i}] = 8'h{b:02x};\n" for i, b in enumerate(boot)) + "end")
    top = ref / "src/altair_top.v"
    # SINGLE STEP keeps stopped high. Hand the RAM back to the 8080
    # for the entire instruction, including operand fetches and writes.
    for signal in ("exam_addr", "sw[7:0]", "pnl_we"):
        replace(top, "stopped ? " + signal, "(stopped && !stepping) ? " + signal)
    # Stop on the boundary itself, including in turbo mode where every
    # clock has CPU enable. Suppress the following opcode fetch.
    replace(top, "reg step_left = 1'b0;", "")
    replace(top, "wire cpu_run_ce = cpu_ce && (!stopped || stepping);", """reg step_left = 1'b0;
    wire cpu_run_ce = cpu_ce && (!stopped || stepping) &&
                      !((stop_req || (stepping && step_left)) && (c_bound || c_hlta));""")
    replace(top, "input  wire sw_sdat", """input  wire sw_sdat,
    output wire [15:0] tap_pc, tap_addr, tap_switch,
    output wire [7:0] tap_wdata, tap_output,
    output wire tap_write, tap_port, tap_stopped, tap_turbo""")
    replace(top, "endmodule", """assign tap_pc = c_pc;
    assign tap_addr = ram_addr;
    assign tap_switch = sw[15:0];
    assign tap_wdata = ram_d;
    assign tap_write = ram_we;
    assign tap_port = c_iow && c_t2 && cpu_run_ce && sns_sel;
    assign tap_output = c_dout;
    assign tap_stopped = stopped;
    assign tap_turbo = turbo;
endmodule""")
    return [ref / path for path in FILES]
