<p align="center">
  <a href="https://github.com/jshexen2"><img src=".github/icon.png" width="144" height="144" alt="Gold XII logo"></a>
  <br>
  <strong>This is part of the <a href="https://github.com/jshexen2">jsHexen2 project</a></strong><br>
  Status: <strong>Unreleased (WIP)</strong>
</p>

<p align="center">
  <a href="README.md"><img src=".github/nav/readme-active.svg" alt="README"></a>
  <a href="CHANGELOG.md"><img src=".github/nav/changes.svg" alt="Changelog"></a>
  <a href="docs/gameplay.md"><img src=".github/nav/gameplay.svg" alt="Gameplay"></a>
  <a href="docs/porting.md"><img src=".github/nav/porting.svg" alt="Porting guide"></a>
  <a href="LICENSE"><img src=".github/nav/license.svg" alt="License"></a>
</p>

# jsHexen2 Progs

![License: GPL v2](https://img.shields.io/badge/License-GPL_v2-blue.svg)
![Progs](https://img.shields.io/badge/progs-1.0.0--dev-orange.svg)
![Base](https://img.shields.io/badge/base-Raven_v1.12a-8B0000.svg)

**jsHexen2 Progs** is the game code for the original **Hexen II** and its expansion **Portal of Praevus (PoP)**.
It’s based on Raven’s final HexenC release, v1.12a, from the Portal of Praevus update.

The goal is to give Hexen II a fine coat of polish, fix as many issues as possible and improve the flow of gameplay.

**The [jsHexen2](https://github.com/jshexen2) source port is the recommended way to play.**
Progs was created for [jsHexen2](https://github.com/jshexen2) and is actively maintained as part of the project.
Modders and port authors are welcome to [use and adapt the source](#for-modders-and-port-authors).

Version **1.0.0** is still in development. The [changelog](CHANGELOG.md) covers 115 game fixes,
9 fixes for bugs caused by Raven’s compiler and 17 optional redesigns.

[Game requirements](#do-i-need-portal-of-praevus) · [Building](#building) · [For modders and port authors](#for-modders-and-port-authors)

## What changes in the game?

The original Hexen II has plenty of bugs and unfinished features. Both the engine and Progs try to address them. For example:

- The Crusader’s Ice Mace no longer skips shots when you hold down fire.
- A bug in the original game prevented monsters from dropping random loot. Now a slain monster can leave behind mana, health or even a Tome of Power.
- Rotating doors try to close again if something blocks them just as they start to swing shut.
- Imps and sheep now stagger away from whoever hit them. They used to stagger in the same compass direction every time.
- Long chains of explosions could crash the game. Explosives caught in a blast now detonate one frame later.

### Optional redesigns

In [jsHexen2](https://github.com/jshexen2), open **Options > jsHexen2 Progs** to turn advanced gameplay features on or off.

For example, you can let spiders crawl along walls to reach you, let the Crusader’s tomed hammer hit enemies
on the way back, or see what’s in a backpack before picking it up.

The 16 switches start on in [jsHexen2](https://github.com/jshexen2). Turning a redesign off keeps the bug fixes. In multiplayer, the host
chooses the rules. [Gameplay settings](docs/gameplay.md) explains each switch and the separate
Enhanced physics option.

## Do I need Portal of Praevus?

The original campaign needs the full Hexen II game data (data1). The expansion needs both games.
Choose a build by the engine you're running and the data it has loaded.

| Engine and data | Files to use |
|---|---|
| [jsHexen2](https://github.com/jshexen2) with or without PoP | `build/standard/progs.dat` |
| Hammer of Thyrion / Shanjaq with PoP loaded | `build/standard/progs.dat` |
| Hammer of Thyrion / Shanjaq with only data1 | `build/base/progs.dat` |
| Original Steam GLHexen II v1.11 with data1 | Both `progs.dat` and `progs2.dat` from `build/base111/` (experimental) |

All three builds share the same gameplay fixes. `base111` adapts them to the older engine.
For details and other ports, see the [porting guide](docs/porting.md).

## Building

Use [jsHexen2-hcc 1.0.7](https://github.com/KoMiKoZa/jsHexen2-hcc/releases/tag/v1.0.7)
and Python 3 with the Windows Python launcher. This maintained version of Raven's compiler
fixes errors that could change gameplay and reuses temporary storage to fit more code into Hexen II.

Extract the source ZIP or clone this repository. Open PowerShell in its top folder and run

```powershell
.\build-all.bat --hcc "C:\path\to\hcc.exe"
```

Replace the path with the location of your compiler. Omit `--hcc` and the path if `hcc.exe` is on your PATH.
To build just one target, use `build-standard.bat`, `build-base.bat` or `build-base111.bat` instead.
Running `hcc` directly in `portals/` still builds the standard `portals/progs.dat`.

### Trying your build

Back up existing files and saves. Keep Raven's files in `data1` and `portals` intact.

- **[jsHexen2](https://github.com/jshexen2)** looks for the standard file at `jsh2/progs.dat` under the game folder.
- **Hammer of Thyrion / Shanjaq** — copy the selected build folder next to `data1`.
  Run `h2.exe -game base` or `h2.exe -portals -game standard`. For Shanjaq's OpenGL client, use `glh2.exe` with the same arguments.
- **Steam v1.11** — copy the entire `base111` folder next to `data1` and run `glh2.exe -game base111`.
  Five maps can silently fall back to Raven's game code if `progs2.dat` is missing.

Look for `jsHexen2+ Progs 1.0.0 (based on Raven v1.12a)` in the console when you join a map.
Use separate saves for each engine and build.

## Changelog

The [full changelog](CHANGELOG.md) lists the problem, the fix and the commits for each change.
**[JSH2 REDESIGN]** marks optional gameplay changes, **[RAVEN HCC BUG]** marks compiler bugs,
and **[JSH2 MODDING]** marks features for map authors and HexenC modders.

## For modders and port authors

**This project is developed with AI assistance.** Check each fix before using it in a mod or another port.
A changelog entry can misidentify the cause of a bug. Some fixes depend on how the
[jsHexen2 engine](https://github.com/jshexen2) behaves, and some correct earlier changes to this project
that never appeared in Raven's code.

Compare the patch with Raven's original source and test the behavior on your target engine.
In a Git checkout, `git show <hash>` shows a single patch. For example,
`git diff 78436a8 -- portals/icemace.hc` shows everything that changed in the Ice Mace code
since Raven's release. The [porting guide](docs/porting.md#optional-engine-features) lists features
that need engine or client support.

## License

[GNU GPL v2](LICENSE), as in Raven's Hexen II source release.
