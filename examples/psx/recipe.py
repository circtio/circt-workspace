# SPDX-License-Identifier: MIT
"""Make MiSTer's VHDL design portable in a disposable source tree."""
import re
from pathlib import Path

from hardware import bootrom, call, ref, replace, vhdl

RTL = """
SyncFifo SyncFifoFallThrough SyncFifoFallThroughMLAB SyncRam export divider
pGPU mul32u mul9s gpu_fillVram gpu_cpu2vram gpu_vram2vram gpu_vram2cpu gpu_line
gpu_rect gpu_poly gpu_pixelpipeline gpu_overlay gpu_dither gpu_videoout_async
gpu_videoout_sync gpu_crosshair justifier_sensor gpu_videoout gpu irq pJoypad
joypad_pad joypad_mem joypad timer dma exp2 pGTE gte_mac0 gte_mac123 gte_UNRDivide
gte mdec cd_xa_zigzag cd_xa cd_top memctrl sio spu_ram spu_gauss spu datacache cpu
memorymux memcard statemanager savestates cheats psx_top
"""
FILES = ["sim/system/src/mem/dpram.vhd", "sim/system/src/mem/RamMLAB.vhd",
         *("rtl/" + unit + ".vhd" for unit in RTL.split())]
GUEST = ["prism.s", "boot.ld"]


def change(unit, pattern, replacement, count=0):
    path = ref / "rtl" / (unit + ".vhd")
    text, matches = re.subn(pattern, replacement, path.read_text(), count=count)
    if not matches:
        raise ValueError(f"Missing {pattern!r} in {unit}")
    path.write_text(text)


def divider_ports():
    # GHDL 5 cannot synthesize records driven in both directions. Keep the
    # original arbiter and split each port into request and reply wires.
    change("pGPU", "type div_type is record", """type div_request is record
      start : std_logic;
      dividend : signed(44 downto 0);
      divisor : signed(24 downto 0);
   end record;
   type div_type is record""")
    change("gpu", "type t_div_array is array\\(0 to 5\\) of div_type;",
           r"\g<0>\n   type requests is array(0 to 5) of div_request;")
    change("gpu", r"((?:line|poly)_div\s*:\s*)t_div_array;", r"\1requests;")
    change("gpu", r"(?im)^\s*(?:line|poly)_div\(i\)\.(?:done|quotient|remainder).*;", "")
    change("gpu", r"(div\d)(\s*=> (?:line|poly)_div\((\d)\),)", r"\1\2 \1_reply => div_array(\3),")
    for unit in ("gpu_line", "gpu_poly"):
        change(unit, r"(div\d)\s*: inout div_type;", r"\1 : out div_request; \1_reply : in div_type;")
        change(unit, r"(div\d)\.(done|quotient|remainder)", r"\1_reply.\2")


def portability():
    divider_ports()
    # Explicit types and bounds for the synthesis front end.
    for unit in ("mdec", "gpu_poly"):
        change(unit, r"abs\(", "abs_int(")
        change(unit, r"(?m)^begin\s*$", """   function abs_int(x : integer) return integer is
   begin
      if x < 0 then return -x; end if;
      return x;
   end;
begin""", count=1)
    # Add the unit before extending the 12-bit coordinate to 13.32 fixed point.
    change("gpu_poly", r'to_signed\((vt\(.*?\)\.x), 13\) & x"00000000"\) \+ x"100000000"',
           r'to_signed(\1+1, 13) & x"00000000")')
    change("export", r"   signal regs\s+: tExportRegs;", "")  # simulation log
    change("spu_ram", r"(?im)^.*altera_mf.*$", "")  # unused vendor import
    change("statemanager", "in    integer;", "in    integer range 0 to 3;", count=1)
    change("gpu_overlay", r"(i_pixel_out_x\s+: in  integer range 0 to )2047;", r"\g<1>1023;", count=1)
    for index, port in enumerate(("videoout_request_clkvid.lineDisp", "Gun1Y_screen", "Gun2Y_screen")):
        name = f"aux_y{index}"
        replace(ref / "rtl/gpu_videoout.vhd", "to_integer(" + port + ")", name)
        change("gpu_videoout", "\nbegin", f"\n   signal {name}: integer range 0 to 1023;\n"
               f"begin\n   {name} <= to_integer({port});\n", count=1)

    pad = ref / "rtl/joypad_pad.vhd"
    text = pad.read_text()
    a = text.index("receiveBuffer   <= portStates(portNr).dsRumbleConfig")
    block = text[a:text.index("if (transmitValue", a)]
    replace(pad, block, "case rumblecount is\n" + "".join(
        f"when {i} =>\n" + block.replace("8 * rumblecount", str(i * 8))
        for i in range(6)) + "end case;\n")


def assemble():
    bootrom("mipsel-linux-gnu", "prism.s", ["-march=r3000", "-mabi=32"])
    binary = Path("demo.bin")
    binary.write_bytes(binary.read_bytes().ljust(0x80000, b"\xff"))


def prepare():
    portability()
    # Prevent the initialization of a constant-driven intermediate from
    # shadowing the save-state port's fixed burst length in GHDL Verilog.
    change("psx_top", r"(signal ss_ram_BURSTCNT\s+: std_logic_vector\(7 downto 0\)).*;", r"\1;")
    # Use the testbench reset sequence. Host RAM is already cleared.
    change("psx_top", r"FASTSIM\s*=> is_simu,", "FASTSIM => '1',")
    change("psx_top", r"(\n      clk1x\s+: in)", r"""
      tap_pc, tap_gp, tap_cmd : out std_logic_vector(31 downto 0);
      tap_gp0, tap_gp1, tap_gte, tap_ce, tap_reset : out std_logic;\1""")
    change("psx_top", "\nbegin ", """
begin
   tap_pc <= std_logic_vector(mem_addressInstr);
   tap_gp <= bus_gpu_dataWrite;
   tap_cmd <= std_logic_vector(gte_cmdData);
   tap_gp0 <= bus_gpu_write and not bus_gpu_addr(2);
   tap_gp1 <= bus_gpu_write and bus_gpu_addr(2);
   tap_gte <= gte_cmdEna;
   tap_ce <= ce;
   tap_reset <= reset_intern;
""", count=1)
    src = [ref / file for file in FILES]
    call("ghdl", "-a", "--std=08", "-fsynopsys", "-frelaxed", "--work=mem", *src[:6])
    net = vhdl([src[0], *src[6:]], "psx_top")
    return ["--language", "1364-2005", "-Wno-WIDTH", "-Wno-CASEINCOMPLETE", "-Wno-COMBDLY",
            "-Wno-LATCH", "-Wno-UNOPTFLAT", net]
