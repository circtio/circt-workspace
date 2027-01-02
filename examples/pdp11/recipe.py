# SPDX-License-Identifier: MIT
from hardware import ref, replace, array, vhdl
import runpy
import re

RTL = """vlib/slvtypes ibus/iblib vlib/rbus/rblib w11a/pdp11 w11a/sys_conf vlib/memlib/memlib
vlib/memlib/ram_1swar_gen w11a/pdp11_mmu_padr ibus/ib_sel w11a/pdp11_mmu_mmr12
ibus/ib_sres_or_mon ibus/ib_sres_or_3 w11a/pdp11_mmu w11a/pdp11_ubmap ibus/ib_sres_or_4
ibus/ib_sres_or_2 w11a/pdp11_vmbox vlib/memlib/ram_1swar_1ar_gen w11a/pdp11_gr
w11a/pdp11_psr w11a/pdp11_ounit w11a/pdp11_aunit w11a/pdp11_lunit w11a/pdp11_munit
w11a/pdp11_dpath w11a/pdp11_decode w11a/pdp11_sequencer w11a/pdp11_irq w11a/pdp11_reg70
w11a/pdp11_core ibus/ib_rlim_slv ibus/ibdr_dl11"""
FILES = ["rtl/" + unit + ".vhd" for unit in RTL.split()]
LICENSE = "License.txt"
EXTRA = ["Eleven.vhd"]
GUEST = ["rule90.py"]


def prepare():
    array("program", runpy.run_path("guest/rule90.py")["code"], 16)
    # GHDL 5.0.1 synthesis preserves the original slice bounds when a
    # narrowed alias is indexed. Use equivalent physical IREG bits directly.
    decode = ref / "rtl/w11a/pdp11_decode.vhd"
    for field, lsb, bits in (("OPEXT1", 9, [0, 1, 2]), ("OPEXT2", 6, [2]), ("OPEXT3", 3, [2])):
        for bit in bits:
            replace(decode, f"{field}({bit})", f"IREG({lsb + bit})")
    replace(decode, "OPEXT2(1 downto 0)", "IREG(7 downto 6)")
    replace(ref / "rtl/w11a/pdp11_sequencer.vhd", "SRCREG(2 downto 1)", "IREG(8 downto 7)")
    # Avoid collisions between GHDL's generated instance_port wires and
    # existing signals such as GR_DSRC, without renaming any ports.
    for file, names in (("w11a/pdp11_dpath", "GR|OUNIT|AUNIT|LUNIT|MUNIT"),
                        ("w11a/pdp11_vmbox", "UBMAP"), ("ibus/ibdr_dl11", "RRLIM")):
        path = ref / ("rtl/" + file + ".vhd")
        pattern = rf"(?m)^([ ]*)({names})([ ]*: )"
        path.write_text(re.sub(pattern, r"\1unit_\2\3", path.read_text()))
    netlist = vhdl([*(ref / f for f in FILES), "Eleven.vhd"], "Eleven")
    return ["--language", "1364-2005", "-Wno-WIDTH", "-Wno-CASEINCOMPLETE", netlist]
