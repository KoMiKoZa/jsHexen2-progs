<p align="center">
  <a href="https://github.com/jshexen2"><img src="../.github/icon.png" width="144" height="144" alt="Gold XII logo"></a>
  <br>
  <strong>This is part of the <a href="https://github.com/jshexen2">jsHexen2 project</a></strong><br>
  Status: <strong>Unreleased (WIP)</strong>
</p>

<p align="center">
  <a href="../README.md"><img src="../.github/nav/readme.svg" alt="README"></a>
  <a href="../CHANGELOG.md"><img src="../.github/nav/changes.svg" alt="Changelog"></a>
  <a href="gameplay.md"><img src="../.github/nav/gameplay.svg" alt="Gameplay"></a>
  <a href="porting.md"><img src="../.github/nav/porting-active.svg" alt="Porting guide"></a>
  <a href="../LICENSE"><img src="../.github/nav/license.svg" alt="License"></a>
</p>

# Porting jsHexen2 Progs

[Build and install instructions](../README.md#building)

## Choosing a target

Raven's original Hexen II v1.11 and Portal of Praevus v1.12a expect different layouts for the data
shared by the game code and engine. A port can support the newer layout even if the player owns only
the original game. All targets use the same v1.12a source tree and share the gameplay fixes.

| Target | Interface | How the original campaign works |
|---|---|---|
| `standard` | v1.12, CRC 26905 | Runs both campaigns. A host without PoP must handle missing assets and tell Progs which data is available. |
| `base` | v1.12, CRC 26905 | Uses only DATA1 assets and the four original classes. Keeps the newer engine calls for sound, effects and camera messages. |
| `base111` | v1.11, CRC 38488 | Uses the same DATA1 selection as `base` with the older globals, builtins, instructions and effects. |

### Why the data matters

Raven used `precache_model4` and `precache_sound4` for both original and expansion assets.
Of 165 distinct paths checked against the game files, 37 exist in DATA1. Skipping every request
would leave some original classes without the models and sounds they need.

For `standard` without PoP, [jsHexen2](https://github.com/jshexen2) checks each file in its search path,
keeps available files and skips missing ones. For example, Progs requests the ice archer growl and
the engine checks whether it exists. The host also returns 1 for `cvar("pr_noportals")`. Progs then
limits random classes, rejects impulses 175 and 177 and skips expansion sounds for the Cube of Force.
Returning zero selects the PoP behavior. A port missing either check should use `base` for DATA1
if it supports the v1.12 interface.

Both DATA1 builds select `edition_base.hc` at compile time. To check the asset list, run
`py -3 tools/check_data.py "C:\path\to\Hexen 2"` with both games installed.
Custom maps may still require PoP. Check class menus, pending and saved classes, and numbered strings
against the data your port actually loads.

### Original GLHexen II v1.11

The build selects `global_111.hc` and `builtin_111.hc`, checks for unsupported builtins and converts
switch instructions for the original interpreter. Moving sounds stay where they started, leader changes
appear in chat and multiplayer debris uses particles. Raven's map list selects `progs2.dat` on
`eidolon`, `meso9`, `rider1a`, `rider2c` and `romeric6`. Install both identical files.

### What was tested

On Windows, the Steam GLHexen II v1.11 client reached player sign-on on all 42 DATA1 maps with
`base111`. Hammer of Thyrion 1.5.10 (development build `aa259cf`) and Shanjaq R6303 each
reached sign-on on all 42 DATA1 maps with both `base` and `base111`, and on all 59 maps with
`standard` and PoP loaded.
These checks cover map starts. A full campaign playthrough and physical audio playback remain unverified.

Earlier `base111` tests connected Steam and Hammer of Thyrion in both directions for local co-op on protocol 18.
On Steam, a joining client could crash with `-nosound` even with Raven's files. The local tests used
`-simsound`. Steam's GL executable also crashed as a dedicated server with both sets of files.
Use a listen server or a Hammer of Thyrion dedicated server for that setup.

## Optional engine features

Leave unsupported `jsp_*` switches and movement queries at zero. Treat `pr_*` values as replies from the
engine. Setting them by hand can send Progs into code the host cannot execute.

| Feature | What the port needs |
|---|---|
| Monster movement | Builtin 67 takes the classic distance argument, with extra arguments for pursuit and flight on supporting hosts. Expose only the modes you implement. |
| Spider navigation | Implement the requested modes of `spider_path` (builtin 411) and their trace results before enabling route queries. Progs checks `pr_spiderpath` before calling 411. Ground pursuit can use mode 6 with both spider switches off if the host also reports `pr_pursuitroutes`. Check how the VM handles unused builtins at load time. |
| Golems | Fitted collision uses the map's scorpion hull and a clearance check. `pr_fittedhull` reports the fitted width for the current entity. |
| Backpacks and level-ups | Return 1 for `pr_clienttext` only if all clients on the current map understand `centerprint` and `logprint`. Otherwise Progs omits the list and keeps the original level messages. For a player who supports `bagprint`, also return 1 for `pr_bagprint` when that player is `self`. Their client can then ignore a backpack preview or clear while a [custom message](#centered-messages) is on screen. |
| Centered messages | Report `pr_centerprint_ex` only if the host implements builtin 412 and can send an ordinary centerprint to clients without the extension. See [Centered messages](#centered-messages). |
| Visuals | The client draws the first-person spider during a latch and interprets the torch lighting flags. Progs selects the gold arrow skin. Lighting can differ between clients. |
| Object physics | Check `jsh2_object_physics_v1` and how your engine interprets negative friction on bouncing objects before enabling `sv_enhancedphysics`. |
| Weapon restoration | The host calls `JSH2_RestoreWeapon` when a saved player returns as the same class. A port that always calls `ClassChangeWeapon` bypasses this fix. |

### Centered messages

On a trigger or door that displays a numbered `message`, set `messagetime` to the number of seconds
to show it and `message_log` to `1` to leave a copy in the player's console. Both are optional.
For example, `"messagetime" "7.5"` gives players longer to read a clue. Omit it or use zero to keep
the player's `scr_centertime` setting (4 seconds by default). A new centerprint can replace the clue.
These keys leave wall plaques, map titles and the trigger's `wait` and `delay` alone.

HexenC mods built on these sources can call `centerprint_ex(player, getstring(400), 7.5, 1)`.
The wrapper takes the recipient, text, seconds and console flag. Use the original `getstring` result
so clients that support translations can identify the line. The same call accepts a literal string.
The jsHexen2 range 10001–16383 selects lines from `maps/<map>.txt`. Use a valid `strings.txt` number
for maps that also run on engines without map text support.

In `standard` and `base`, the wrapper checks `cvar("pr_centerprint_ex")` before calling
`centerprint_ex_builtin` (412). The host returns the explicit duration it sent, capped at 3,600
seconds in jsHexen2, or zero for client timing. Send the options only to clients that negotiated
support. Other clients receive an ordinary centerprint without a console copy. The `base111`
wrapper always uses the ordinary centerprint and never references 412.

## Switches

Each switch on the jsHexen2 Progs page has a `jsp_*` console variable and a marker function of the same name.
The marker adds the switch to Options > jsHexen2 Progs. The markers for `jsp_loosedrops`, `jsp_tempestcharge` and `jsp_torchblaze`
are empty, and the engine supplies their labels and tooltips. The other markers return their own.

Advanced Monster Movement needs engine support too. The program checks
`cvar("pr_monstermovement")` before using the extra pursuit argument or choosing a detour
for Eidolon. Flight and dive changes require `cvar("pr_flymovement")` as well. Older
builds may list the switch but still use classic movement for unsupported features.

For unsupported switches, return zero. A port that registers a switch also needs to implement the behavior it enables.

### Adding a switch to your own mod

Any progs can add switches to that category. Declare one with a function with no parameters
whose name starts with `jsp_` and that returns the label, an optional tooltip and an optional
`off` for a switch that starts off:

```c
string jsp_mymod_bigjump (void)
{
	return "Big Jump|Jumps go twice as high. Off: the normal jump.";
}
```

Then read it where the behavior happens:

```c
if (cvar("jsp_mymod_bigjump"))
	self.velocity_z = self.velocity_z * 2;
```

[jsHexen2](https://github.com/jshexen2) reads the text directly from the compiled game code without calling the function.

- The `return` with a string constant must be the function's first statement. If anything comes
  before it, or the function returns a variable or a computed string, the switch has no text.
  An empty `void jsp_mymod_bigjump (void) {}` also works and shows a readable form of the name
  as the label.
- A name is `jsp_` followed by up to 27 letters, digits and underscores, 31 characters in all.
- Labels are cut at 25 characters and tooltips at 256. `"Label||off"` starts off without a tooltip.
- A switch belongs to its name, not to your mod, so put your mod's name in it. Two mods that
  declare `jsp_bigjump` share one setting.
- `jsp_loosedrops`, `jsp_tempestcharge` and `jsp_torchblaze` are built into
  [jsHexen2](https://github.com/jshexen2) and start on by default. Don't use them for your own switches.
- Use zero for the original behavior. A port may return zero for unknown settings.
- `cvar()` runs on the server: in multiplayer the host's settings apply to everyone. Read the
  value each time you need it if a change should apply right away.
- Up to 32 switches per progs. The player's choices are saved in `config.cfg`.

## Saves

The two float fields `messagetime` and `message_log` follow Raven's last field. All earlier fields
keep their offsets. Earlier [jsHexen2](https://github.com/jshexen2) saves give both new fields
zero, so messages keep their original behavior. Check the [changelog](../CHANGELOG.md) for other
state that keeps its old behavior.
Test saves on the target engine and dataset. Matching field layouts alone cannot guarantee save compatibility across ports.

## For Devs & Modders

This code is developed with AI assistance and tested on the [jsHexen2 engine](https://github.com/jshexen2).
Verify each patch against Raven's source and reproduce the behavior on your target port.
A reported bug may depend on engine behavior or come from an earlier project change.
See the [guidance for modders](../README.md#for-modders-and-port-authors).

The first commit, `78436a8`, is Raven's source unmodified. Its title says v1.21; that is a
mislabel, and the content is the v1.12a release. `git diff 78436a8 -- portals/<file>` shows
everything that differs from the original, and `git show <hash>` shows a single change.

## Version

Current: **jsHexen2 Progs 1.0.0** (in development).

The game code prints its version when you connect.

```
jsHexen2+ Progs 1.0.0 (based on Raven v1.12a)
```

Numbering is semantic: MAJOR is a generation, MINOR each released batch of fixes, PATCH a
correction to a batch. The [jsHexen2 engine](https://github.com/jshexen2) has its own version.

## Bugs caused by Raven's compiler

Raven built Hexen II's game code with their own compiler, HCC. In three cases the code reads
correctly, but HCC builds something else:

- **Two calls in one line.** HCC can let the second call's result overwrite the first's:
  `visible() && infront()` ran as `infront() && infront()`, so golems fired through walls. Ten
  places in the shipped game.
- **`if (vector)`.** HCC tests only the vector's first part, x, so `if (self.velocity)` was false
  for anything not moving along x, such as something falling straight down. 34 places in the
  shipped game, all meant "the vector isn't zero".
- **A local named like a global.** A local with the same name and type as a global isn't a new
  variable in HCC: it is the global, so the function overwrites the global. 13 places in the
  shipped game.

The places where this changes the game are marked **[RAVEN HCC BUG]** in the [changelog](../CHANGELOG.md). The first two are
fixed twice, on purpose:

- **Here, in the source.** Each of these lines is rewritten so that every compiler reads it the
  same way. Taken into another mod, it keeps the fix whichever compiler builds that mod: Raven's
  HCC, NHCC, uHexen2's hcc, FTEQCC, or jsHexen2-hcc with `-noretfix` or `-noifvecfix`. This source
  as a whole needs jsHexen2-hcc; see [Building](#building).
- **In the compiler.** [jsHexen2-hcc](https://github.com/KoMiKoZa/jsHexen2-hcc) builds such lines
  correctly and warns where it finds one, so the same mistake can't creep into new code here or
  into other mods. On this source it finds none left.

The third is fixed here, in the source, so every compiler builds the same game. FTEQCC lists any
such local with its warning F306; on this source it lists none.

## Building

For all three targets, follow the [build instructions](../README.md#building). The commands below build only the standard program.

This source was tested with [jsHexen2-hcc](https://github.com/KoMiKoZa/jsHexen2-hcc) 1.0.7.
A Windows executable is available on the compiler's [Releases](https://github.com/KoMiKoZa/jsHexen2-hcc/releases) page.

```
cd portals
hcc
```

The compiler writes `progs.dat` and `files.dat` in `portals/`. Leave temporary sharing enabled.

Earlier revisions built with jsHexen2-hcc 1.0.1 using `hcc -ot -name Progs.src`.
Versions 1.0.2 and 1.0.3 exceeded the format's 65,536 globals with `-noot`.
Those versions have not been verified against this revision. Raven's HCC, NHCC and jsHexen2-hcc 1.0.0
lack the backslash escape used in the backpack list.

Keep the first 16 characters of the connect message in `Client.hc` (`ClientConnect`) exactly
`jsHexen2+ Progs `. [jsHexen2](https://github.com/jshexen2) looks for them to recognize a build of these progs; without them it
treats your build as someone else's program.
