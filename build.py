"""Build the standard and DATA1 programs from the same HexenC tree."""

import argparse
import os
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "portals"


def check_v111_builtins(data):
    # A correct globals CRC alone cannot catch calls to expansion-only builtins.
    offset, count = struct.unpack_from("<ii", data, 32)
    for index in range(count):
        first_statement, = struct.unpack_from("<i", data, offset + 36 * index)
        if first_statement < -98 or first_statement == -39:
            raise ValueError(f"Builtin {-first_statement} is unavailable in Hexen II v1.11")


def compile_target(target, hcc, work):
    # HCC also writes files.dat. Keep every generated file out of the sources.
    staging = work / target / "portals"
    staging.mkdir(parents=True)
    for path in SOURCE.iterdir():
        if path.suffix.lower() == ".hc":
            shutil.copyfile(path, staging / path.name)
    listing = (SOURCE / "Progs.src").read_bytes()
    replacements = {}
    if target in ("base", "base111"):
        replacements[b"edition.hc"] = b"edition_base.hc"
    if target == "base111":
        replacements[b"global.hc"] = b"global_111.hc"
        replacements[b"builtin_112.hc"] = b"builtin_111.hc"
    lines = listing.splitlines(keepends=True)
    for name, alternate in replacements.items():
        if sum(line.strip() == name for line in lines) != 1:
            raise ValueError(f"Expected exactly one {name.decode()} entry in Progs.src")
        lines = [line.replace(name, alternate) if line.strip() == name else line for line in lines]
    listing = b"".join(lines)
    (staging / "progs.src").write_bytes(listing)
    subprocess.run([hcc, "-quiet", "-o", "progs.dat"], cwd=staging, check=True)
    output = staging / "progs.dat"
    data = output.read_bytes()
    if (struct.unpack_from("<ii", data) != (6, 38488 if target == "base111" else 26905)
            or b"jsHexen2+ Progs " not in data
            or b"jsHexen2-hcc 1.0.7 -ot" not in data
            or (b"pr_noportals\0" in data) != (target == "standard")):
        raise ValueError(f"Unexpected {target} program or compiler. Use jsHexen2-hcc 1.0.7.")
    if target == "base111":
        from tools.switch111 import lower_switches

        check_v111_builtins(data)
        output.write_bytes(lower_switches(data))
    return output


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", choices=("standard", "base", "base111", "all"))
    parser.add_argument("--hcc", default=os.environ.get("HCC", "hcc"),
                        help="Path to jsHexen2-hcc 1.0.7 (defaults to HCC or hcc on PATH)")
    args = parser.parse_args()
    compiler = shutil.which(args.hcc)
    if not compiler:
        parser.error("Set HCC or pass --hcc with the path to jsHexen2-hcc 1.0.7")
    targets = ("standard", "base", "base111") if args.target == "all" else (args.target,)
    build = ROOT / "build"
    build.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=build) as temp:
        outputs = {key: compile_target(key, Path(compiler).resolve(), Path(temp)) for key in targets}
        for key, source in outputs.items():
            dest = build / key / "progs.dat"
            dest.parent.mkdir(exist_ok=True)
            source.replace(dest)
            print(f"{key}: {dest}")
            if key == "base111":
                # Raven's DATA1 maplist redirects some maps to a second program.
                alternate = dest.with_name("progs2.dat")
                shutil.copyfile(dest, alternate)
                print(f"{key}: {alternate}")


if __name__ == "__main__":
    main()
