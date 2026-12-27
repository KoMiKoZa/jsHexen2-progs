"""Check a Blackmarsh archer's draw, hold and release in a jsHexen2 fixture.

Run with --config to generate an exec file for a fresh single-player fixture
(Paladin, stock demo1, no other mods). Run with qconsole.log to check the trace.
The player swings once to alert the archer, then stays still. Each sample is
one 50 ms monster tick. The archer may take a quick shot or repeat a volley.
"""
import argparse
import re
from itertools import groupby
from pathlib import Path


def config():
    return """host_framerate 0.025
gl_vsync 0
sys_unfocused_fps 0
skill 1
jsp_monstermovement 1
map demo1
""" + "wait\n" * 10 + """god
jsp_monstermovement
setpos 16 -1356 -212 6 9 0
wait;wait;wait;wait
noclip
+attack
""" + "wait\n" * 20 + """-attack
wait;wait;wait;wait;wait;wait;wait;wait
alias samplearcher "edict 219;wait;wait"
""" + "samplearcher\n" * 550 + "echo ARCHER_DONE\ntoggleconsole\nquit\n"


def check(log):
    if 'Blackmarsh (demo1)' not in log or '"jsp_monstermovement" is "1"' not in log:
        raise SystemExit("Expected demo1 with Advanced Monster Movement on")
    samples = log.split("EDICT 219:")[1:]
    if len(samples) != 550 or "ARCHER_DONE" not in samples[-1]:
        raise SystemExit("Incomplete trace")
    states = []
    for sample in samples:
        state = re.search(r"(?m)^think\s+(\w+)\(\)", sample)
        if not state or not re.search(r"(?m)^classname\s+monster_archer\s*$", sample):
            raise SystemExit("Expected a live archer at edict 219")
        states.append(state[1])
    runs = [(state, len(list(group))) for state, group in groupby(states)]
    holds = [n for i, (state, n) in enumerate(runs[1:-1], 1)
             if state == "archerdrawhold" and runs[i-1][0] == "archerdraw"
             and runs[i+1][0] == "archermissile"]
    quick = sum(a == "archerdraw" and b == "archermissile"
                for (a, _), (b, _) in zip(runs, runs[1:]))
    print("Quick shots:", quick, "completed holds (ticks):", holds)
    if not any(n > 1 for n in holds):
        raise SystemExit("No sustained hold before firing. Repeat to rule out random variation.")
    if not quick:
        raise SystemExit("No quick release. Repeat to rule out random variation.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    source = parser.add_mutually_exclusive_group(required=True)
    source.add_argument("--config", type=Path)
    source.add_argument("log", nargs="?", type=Path)
    args = parser.parse_args()
    if args.config:
        args.config.write_text(config(), encoding="ascii")
    else:
        check(args.log.read_text(encoding="latin1"))
