"""Order declarations in the elaborated nv_small inputs for Moore."""
from collections import defaultdict
from pathlib import Path
import re
import sys

import pyslang


def split_lanes(text):
    """Give each independently clocked part-select its own register."""
    writes = re.compile(r"^(\s*)(\w+)\s*\[\s*(\d+)(?::(\d+))?\s*\]\s*<=", re.M)
    groups = defaultdict(set)
    for _, name, high, low in writes.findall(text):
        groups[name].add((int(high), int(low or high)))
    for name, ranges in groups.items():
        # cq_rd_credit has one process with a whole-word reset.
        if len(ranges) < 2 or name == "cq_rd_credit":
            continue
        offset = 0
        parts = []
        for high, low in sorted(ranges):
            if low != offset or low > high:
                raise ValueError("Non-contiguous lanes for " + name)
            offset = high + 1
            parts.append(f"reg [{high - low}:0] {name}_lane_{low};")
            parts.append(f"assign {name}[{high}:{low}] = {name}_lane_{low};")
        pattern = rf"\breg\s+(\[[^;\n]+\])\s+{name}\s*;"
        text, count = re.subn(pattern, rf"wire \1 {name};" + "\n".join(parts), text)
        if count != 1 or offset not in (2, 8, 64):
            raise ValueError("Unexpected lane declaration for " + name)
        text = writes.sub(lambda m: f"{m[1]}{name}_lane_{m[4] or m[3]} <=" if m[2] == name else m[0], text)
    return text


def reorder(defines):
    manager = pyslang.SourceManager()
    pre = pyslang.PreprocessorOptions()
    pre.additionalIncludePaths = ["outdir/nv_small/vmod/include"]
    pre.predefines = [name + "=1" for name in defines]
    options = pyslang.Bag()
    options.preprocessorOptions = pre
    tree = pyslang.SyntaxTree.fromFile("units.sv", manager, options)
    if any(diag.isError() for diag in tree.diagnostics):
        raise ValueError(pyslang.DiagnosticEngine.reportAll(manager, tree.diagnostics))

    # EPerl emits next-state expressions before the declarations of the
    # corresponding registers. Sort only module-level declarations and keep
    # the original order of all procedural blocks and assignments.
    sections = {"ParameterDeclarationStatement": 0, "PortDeclaration": 1,
                "DataDeclaration": 2, "NetDeclaration": 2, "GenvarDeclaration": 2,
                "FunctionDeclaration": 3}
    sources = defaultdict(list)
    for module in tree.root.members:
        if module.kind != pyslang.SyntaxKind.ModuleDeclaration:
            raise ValueError("Expected a module")
        path = Path(manager.getFileName(module.sourceRange.start))
        path.relative_to("import")
        printer = pyslang.SyntaxPrinter(manager).setExpandIncludes(True).setExpandMacros(True)
        printer.setIncludeComments(False).setIncludeDirectives(False).setIncludeSkipped(False)
        printer.print(module.header)
        for member in sorted(module.members, key=lambda m: sections.get(m.kind.name, 4)):
            printer.print(member)
        # Verilator is run with --x-assign 0. The five casez statements in
        # this configuration have only fully specified item values.
        text = printer.str().replace("'bx", "'b0")
        sources[path].append(split_lanes(text) + "\nendmodule\n")

    with Path("root.sv").open("w") as root:
        root.write("`timescale 1ns/1ps\n")
        for path, modules in sources.items():
            path.write_text("".join(modules))
            root.write(f'`include "{path.as_posix()}"\n')


if __name__ == "__main__":
    reorder(sys.argv[1:])
