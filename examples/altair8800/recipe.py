# SPDX-License-Identifier: MIT
from pathlib import Path
import runpy

from hardware import array, ref, replace

FILES = ["src/" + name + ".v" for name in ("i8080", "uart", "ram64k", "panel_io", "altair_top")]
GUEST = ["ribbon.py"]
EXTRA = ["elapsed.vh"]
TIMED = True


def assemble():
    boot = runpy.run_path("guest/ribbon.py")["program"]
    Path("demo.bin").write_bytes(boot)
    array("program", boot)


def prepare():
    from clocked import enable, reviewed
    enable()
    rtl = [ref / name for name in FILES]
    fold = reviewed(rtl, "7fba53360cba44714ccbe24fd7741f5e9aab1a84c0610511a4da7c2539cf353d")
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
    if fold:
        clock_enables(top)
    else:
        # Extra state in an edited design can be sensitive to any edge.
        replace(top, "output wire tap_write,", """input wire [4:0] budget,
    output wire [4:0] elapsed,
    output wire tap_write,""")
        replace(top, "endmodule", "assign elapsed = 5'd1;\nendmodule")
    return rtl


def clock_enables(top):
    # Up to one enabled CPU or shift clock per span, always at the last
    # edge. Pulses at the start, during Turbo and around commands run alone.
    replace(top, "output wire tap_write,", """input wire [4:0] budget,
    output reg [4:0] elapsed,
    output wire tap_write,""")
    replace(top, "endmodule", Path("elapsed.vh").read_text() + "\nendmodule")
    replace(top, "cediv <= (cediv == 5'd21) ? 5'd0 : cediv + 5'd1;",
            "cediv <= cediv + elapsed >= 5'd22 ? cediv + elapsed - 5'd22 : cediv + elapsed;")
    replace(top, "wire ce_slow = (cediv == 5'd0);",
            "wire ce_slow = (cediv == 5'd0 || cediv + elapsed == 5'd23);")
    replace(top, "tickdiv <= (tickdiv == 15'd26999) ? 15'd0 : tickdiv + 15'd1;",
            "tickdiv <= tickdiv + {10'b0, elapsed} == 15'd27000 ? 15'd0 : tickdiv + {10'b0, elapsed};")
    for name in ("u_led", "u_sw", "u_sio", "u_ram"):
        replace(top, f"{name} (", f"{name} (.elapsed(elapsed),")
    # The RAM writes and reads on each falling edge. When WE is held
    # across identical accesses, the second read sees the first write.
    ram = ref / "src/ram64k.v"
    replace(ram, "input  wire        we,", "input wire [4:0] elapsed,\n    input  wire        we,")
    replace(ram, "q <= mem[addr];", "q <= we && elapsed > 1 ? d : mem[addr];")
    panel = ref / "src/panel_io.v"
    replace(panel, "input  wire [NBITS-1:0] d,", "input wire [4:0] elapsed,\n    input  wire [NBITS-1:0] d,")
    replace(panel, "output reg  [NBITS-1:0] q,", "input wire [4:0] elapsed,\n    output reg  [NBITS-1:0] q,")
    replace(panel, "div <= div + 1'b1;", "div <= div + {1'b0, elapsed};")
    replace(panel, "if (div == 0)", "if (div + {1'b0, elapsed} == 6'd1)")
    uart = ref / "src/uart.v"
    replace(uart, "output wire       busy", "input wire [4:0] elapsed,\n    output wire       busy")
    replace(uart, "input  wire       rd_stb,", "input wire [4:0] elapsed,\n    input  wire       rd_stb,")
    replace(uart, "u_tx (", "u_tx (.elapsed(elapsed),")
    tx, split, rx = uart.read_text().partition("module uart_rx")
    if not split or tx.count("baud <= baud - 1'b1;") != 1:
        raise ValueError("Unexpected UART TX counter")
    uart.write_text(tx.replace("baud <= baud - 1'b1;", "baud <= baud - {11'b0, elapsed};") + split + rx)
