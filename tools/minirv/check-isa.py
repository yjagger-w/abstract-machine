#!/usr/bin/env python3
import re
import sys

ALLOWED = {
    "add", "addi", "lui", "lw", "lbu", "sw", "sb", "jalr", "ebreak",
    "auipc", "beq", "bne", "sltiu", "sub",
}
INSTRUCTION = re.compile(
    r"^\s*[0-9a-fA-F]+:\s+(?:[0-9a-fA-F]{8}|"
    r"(?:[0-9a-fA-F]{2}\s+){2,4})\s+([a-zA-Z0-9_.]+)(?:\s|$)"
)


def main() -> int:
    if len(sys.argv) != 2:
        print("usage: check-isa.py DISASSEMBLY", file=sys.stderr)
        return 2

    instructions = []
    with open(sys.argv[1], encoding="utf-8") as disassembly:
        for line in disassembly:
            match = INSTRUCTION.match(line)
            if match:
                instructions.append((match.group(1), line.rstrip()))

    if not instructions:
        print("miniRV ISA audit: no instructions found", file=sys.stderr)
        return 1

    rejected = [(name, line) for name, line in instructions if name not in ALLOWED]
    print("miniRV executed-image instruction audit:")
    for _, line in instructions:
        print(f"  {line.strip()}")
    if rejected:
        print("miniRV ISA audit rejected unsupported instructions:", file=sys.stderr)
        for _, line in rejected:
            print(f"  {line.strip()}", file=sys.stderr)
        return 1

    print(f"miniRV ISA audit: PASS ({len(instructions)} instructions)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
