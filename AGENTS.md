# jsHexen2 Progs

Use `$jshexen2-progs` alongside `$jshexen2-workflow` when available. Start with the [README](README.md) for HexenC sources, switches, build instructions and changelog conventions. Follow the active jsHexen2 engine checkout’s `AGENTS.md` for fixture, evidence and review rules.

- Keep one HexenC source tree. Direct compilation in `portals/` builds the standard `progs.dat` for both campaigns. Build and verify both targets for shared changes. Check the base build on a mission-pack engine with only DATA1 mounted and run `tools/check_data.py` against both campaigns when asset requests change. Preserve existing saves. For shared gameplay or expansion assets, exercise the original campaign with and without Portal of Praevus installed, then check the affected expansion behavior. The engine’s `tools/test_progs_compat.py` covers class selection, sounds and saves.
- Reproduce the problem and verify the fix before merging or writing player-facing claims. Identify any substitute for a shipped-map reproduction. Support map coverage claims with entity counts from both campaigns. Preserve credits and mod discoveries.
- Keep local changes, live installation and GitHub publication separate. Before a push, compare against the public tip, show the owner the evidence and both reviews of the code, comments and README, and obtain explicit approval.
