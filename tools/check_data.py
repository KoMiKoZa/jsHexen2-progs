"""Verify DATA1 precaching against the retail game and expansion archives."""

import argparse
from pathlib import Path
import re
import struct

SOURCE = Path(__file__).resolve().parents[1] / "portals"


def files(pak):
    with pak.open("rb") as stream:
        magic, offset, size = struct.unpack("<4sII", stream.read(12))
        if (magic != b"PACK" or not size or size % 64 or offset + size > pak.stat().st_size):
            raise ValueError(f"Bad PAK directory in {pak}")
        stream.seek(offset)
        return {name.partition(b"\0")[0].decode("ascii").lower()
                for name, in struct.iter_unpack("<56s8x", stream.read(size))}


def source(path):
    text = path.read_text(encoding="latin1")
    return re.sub(r'/\*.*?\*/|//[^\n]*', ' ', text, flags=re.S)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("game", type=Path, help="Game folder containing data1 and portals")
    game = parser.parse_args().game
    base = files(game / "data1/pak0.pak") | files(game / "data1/pak1.pak")
    pop = files(game / "portals/pak3.pak")
    names = re.findall(r'^\s*([\w.]+\.hc)\b', source(SOURCE / "Progs.src"), re.M | re.I)
    paths = {p.name.lower(): p for p in SOURCE.iterdir()}
    requests = set()
    for name in names:
        if name == "edition.hc":
            continue
        text = source(paths[name.lower()])
        for kind, group, arg in re.findall(r'\bprecache_(model|sound)([234]?)\s*\(([^)]*)\)', text):
            literal = re.fullmatch(r'\s*"([^"]+)"\s*', arg)
            if not literal:
                if group == "4":
                    raise ValueError(f"Review dynamic precache in {name}: {arg}")
                continue
            asset = ("sound/" if kind == "sound" else "") + literal[1]
            path = asset.lower()
            if group == "4":
                if path not in base | pop:
                    raise ValueError(f"Unknown asset in {name}: {asset}")
                requests.add(asset)
            elif path in pop and path not in base:
                raise ValueError(f"Unconditional expansion asset in {name}: {asset}")

    expected = {s for s in requests if s.lower() in base}
    code = source(SOURCE / "edition_base.hc")
    actual = {("sound/" if kind == "sound" else "") + asset
              for asset, kind in re.findall(r'if\s*\(s == "([^"]+)"\)\s*return precache_(model|sound)\(s\);', code)}
    if not expected or actual != expected:
        raise ValueError(f"Check edition_base.hc. Missing {expected - actual}, unexpected {actual - expected}")
    print(f"PASS: {len(actual)} DATA1 paths retained, {len(requests - actual)} expansion-only paths skipped")


if __name__ == "__main__":
    main()
