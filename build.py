"""Build the standard and/or DATA1 progs.dat from the same HexenC tree."""

import argparse
import os
from pathlib import Path
import shutil
import struct
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "portals"


def compile_target(target, hcc, work):
    # HCC also writes files.dat. Keep every generated file out of the sources.
    staging = work / target / "portals"
    staging.mkdir(parents=True)
    for path in SOURCE.iterdir():
        if path.suffix.lower() == ".hc":
            shutil.copyfile(path, staging / path.name)
    listing = (SOURCE / "Progs.src").read_bytes()
    if target == "base":
        lines = listing.splitlines(keepends=True)
        if sum(line.strip() == b"edition.hc" for line in lines) != 1:
            raise ValueError("Expected exactly one edition.hc entry in Progs.src")
        listing = b"".join(line.replace(b"edition.hc", b"edition_base.hc")
                           if line.strip() == b"edition.hc" else line for line in lines)
    (staging / "progs.src").write_bytes(listing)
    subprocess.run([hcc, "-quiet", "-o", "progs.dat"], cwd=staging, check=True)
    output = staging / "progs.dat"
    data = output.read_bytes()
    if (struct.unpack_from("<ii", data) != (6, 26905)
            or b"jsHexen2+ Progs " not in data
            or b"jsHexen2-hcc 1.0.7 -ot" not in data
            or (b"pr_noportals\0" in data) != (target == "standard")):
        raise ValueError(f"Unexpected {target} program or compiler. Use jsHexen2-hcc 1.0.7.")
    return output


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", choices=("standard", "base", "all"))
    parser.add_argument("--hcc", default=os.environ.get("HCC", "hcc"),
                        help="Path to jsHexen2-hcc 1.0.7 (defaults to HCC or hcc on PATH)")
    args = parser.parse_args()
    compiler = shutil.which(args.hcc)
    if not compiler:
        parser.error("Set HCC or pass --hcc with the path to jsHexen2-hcc 1.0.7")
    targets = ("standard", "base") if args.target == "all" else (args.target,)
    build = ROOT / "build"
    build.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(dir=build) as temp:
        outputs = {key: compile_target(key, Path(compiler).resolve(), Path(temp)) for key in targets}
        for key, source in outputs.items():
            dest = build / key / "progs.dat"
            dest.parent.mkdir(exist_ok=True)
            source.replace(dest)
            print(f"{key}: {dest}")


if __name__ == "__main__":
    main()
