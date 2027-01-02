# SPDX-License-Identifier: MIT
import re
from pathlib import Path
from hardware import ref, array, replace

CHIPS = "nor_1 nor_2 nor_3 nor_4 od_buf tri_buf U74HC04 U74HC02 U74HC27 U74HC4002 U74LVC06 U74LVC07 U74HC244 MR0A16A SST39VF200A"
GATES = ["de0_nano/fpga_agc.v", "de0_nano/fpga_ch77_alarm_box.v"]
PARTS = ["components/" + name + ".v" for name in CHIPS.split()]
FILES = ["test_agc.v", "roms/Luminary099.v", *GATES, *PARTS]
EXTRA = ["core_memory.v", "schedule.py"]
TIMED = True


def wired(path):
    # Verilator's 2-state subset has no wired-AND or wired-OR nets.
    # Each output is already driven through a unique wire in the FPGA RTL.
    text = path.read_text()
    ports = re.search(r"module (\w+)\((.+)\);", text)[2]
    for kind, name in re.findall(r"\b(wand|wor) (\w+);", text):
        pattern = rf"    assign {name} = (\w+);\n"
        drivers = re.findall(pattern, text)
        assert drivers, name
        driver = (" & " if kind == "wand" else " | ").join(drivers)
        text = re.sub(pattern, "", text)
        text = text.replace(f"{kind} {name};", f"wire {name};")
        text = text.replace("endmodule", f"    assign {name} = {driver};\nendmodule")
    path.write_text(text)
    return ports


def prepare():
    from clocked import enable
    from schedule import compile_network
    enable()
    words = [int(s, 8) for s in re.findall(r"16'o([0-7]+)", (ref / FILES[1]).read_text())]
    assert len(words) == 36864
    array("rope", words, 16)
    agc, alarm = [wired(ref / src) for src in GATES]
    # The host supplies the selected rope word instead of clocking data
    # through an Altera serial flash controller. Preserve the AGC sense gates.
    path = ref / PARTS[-1]
    text = path.read_text().split("    always @(posedge SIM_CLK)")[0]
    path.write_text(text.replace("module SST39VF200A(", "module SST39VF200A(rope_word, ")
                    .replace("    input wire SIM_RST;", "    input wire [15:0] rope_word;\n    input wire SIM_RST;")
                    + "    always @(*) data = (!OE_n && !CE_n) ? rope_word : 0;\n`endif\nendmodule\n")
    path = ref / GATES[0]
    replace(path, "module fpga_agc(", "module fpga_agc(rope_word, ")
    replace(path, "    input wire SIM_RST;", "    input wire [15:0] rope_word;\n    input wire SIM_RST;")
    replace(path, "SST39VF200A U31001(", "SST39VF200A U31001(rope_word, ")
    fixture = (ref / "test_agc.v").read_text().split("    always #244.")[0]
    fixture = re.sub(r"    reg (SIM_CLK|SIM_RST|CLOCK) = [01];", "", fixture)
    fixture = fixture.replace("module main;", """module Apollo(
        input wire SIM_CLK, SIM_RST, CLOCK,
        input wire [15:0] rope_word,
        output wire [16:0] rope_addr, output wire active, write_core,
        output wire [11:0] phase, s, output wire [15:0] lines,
        output wire restart, fetch, output wire [14:0] channel);
    wire EPCS_CSN, EPCS_ASDI, EPCS_DCLK;
    wire EPCS_DATA = 0, MYCLMP = 0;""")

    def bus(prefix, width):
        return ", ".join(f"{prefix}{i:02d}" for i in range(width, 0, -1))

    Path("Apollo.v").write_text(fixture + f"""
    fpga_agc agc(rope_word, {agc});
    fpga_ch77_alarm_box monitor({alarm});
    assign phase = {{{bus("MT", 12)}}};
    assign s = {{{bus("agc.S", 12)}}};
    assign lines = {{{bus("MWL", 16)}}};
    assign rope_addr = agc.U31001.addr;
    assign active = !agc.U31001.OE_n && !agc.U31001.CE_n;
    assign write_core = agc.U31025.wren;
    assign restart = MGOJAM;
    assign fetch = MNISQ;
    assign channel = {{RYWD16, RYWD14, RYWD13, RYWD12, {bus("RLYB", 11)}}};
endmodule
""")
    rtl = ["-DTARGET_FPGA", "-Wno-PINMISSING", "-Wno-PINCONNECTEMPTY",
           "Apollo.v", "core_memory.v", *(ref / name for name in GATES + PARTS)]
    compile_network(rtl)
    return rtl
