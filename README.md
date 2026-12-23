<p align="center"><img src=".github/icon.png" width="96" height="96" alt="jsHexen2 Progs"></p>

# jsHexen2 Progs

![License: GPL v2](https://img.shields.io/badge/License-GPL_v2-blue.svg)
![Progs](https://img.shields.io/badge/progs-1.0.0--dev-orange.svg)
![Base](https://img.shields.io/badge/base-Raven_v1.12a-8B0000.svg)

The game code (`progs.dat`) of jsHexen2, a Hexen II source port: HexenC source based on Raven's
final released source for Portal of Praevus (v1.12a). The fixes are designed for engines that run
Portal of Praevus game code. The optional redesigns need jsHexen2.

This program runs the original Hexen II campaign as well as the Portal of Praevus expansion, so
this one file is the game logic for both. It is changed one commit at a time. Most commits fix
bugs in Raven's code: crashes, blocked progression, and things that do not do what they were
written to do. Some fixes change how the game plays, such as each class's armor values. A few
changes are optional redesigns, described below.

## Redesigns and jsHexen2

In jsHexen2, a few mechanics have optional redesigns, marked **[JSH2 REDESIGN]** in the
changelog. All 16 gameplay switches start on. Your saved settings take precedence.
With a switch off, or on another engine, that mechanic plays as in Raven's
game apart from the bug fixes in the same code, which stay on either way. Where a fix changes
the original behavior with a switch off, its changelog row says so.

| Switch | What it covers |
|---|---|
| `jsp_baglist` | Aiming at a backpack within reach lists what's inside. |
| `jsp_golembox` | Iron golems use a 64 × 64 × 80 movement box with a matching engine. Off restores Raven’s larger hull when it fits. Stone and crystal golems use 48 × 48 × 80 either way. |
| `jsp_hammerreturn` | The Crusader's tomed hammer can hit enemies on its way back. It won't hit the same enemy twice in a row. |
| `jsp_levelup` | On protocol 2026, one centered message shows your class, new level, health and mana gains, and any new ability. The console keeps a copy. |
| `jsp_loosedrops` | Monsters and containers scatter drops of up to eight items. Larger drops and players' backpacks stay intact. |
| `jsp_monstermovement` | [Advanced Monster Movement](#advanced-monster-movement) helps ground monsters turn, get around obstacles and find routes up or down. Imps and fallen angels steer in flight. Eidolon can take detours along his arena paths. With a matching engine, pursuing spiders avoid walking onto each other. Route searches can briefly increase CPU usage. |
| `jsp_monsterdetection` | [Advanced Detection](#detection-and-breakable-cover) helps monsters notice exposed players sooner. |
| `jsp_monstercover` | [Monsters Destroy Cover](#detection-and-breakable-cover) lets archers shoot at breakable cover on the third and fourth difficulties with Advanced Monster Movement on. |
| `jsp_monsterdamage` | [Monster Breakable Damage](#detection-and-breakable-cover) increases monster damage to breakable scenery and lets charging golems smash through obstacles. |
| `jsp_spiderlatch` | **Spider Latch** works independently of Spider Climbing. Small spiders can grab your face with a leap or by landing on your head. They use their normal bite attacks for up to three seconds. You can move and use artifacts, but firing stops. A Disc of Repulsion works before and during the grab. Teleporting, becoming invincible, activating flight, submerging your head, touching damaging flames or lava, or landing hard can also free you. In co-op a teammate can kill the spider. |
| `jsp_spiderclimbing` | **Spider Climbing** lets spiders waiting on a flat wall or ceiling crawl toward you along that surface before they jump. When spiders spot you above them, they compare nearby routes. These checks can use extra CPU time. With a matching engine and Advanced Monster Movement on, spiders chasing the same target weigh travel time and crowding when choosing between walking, jumping and climbing. With a matching engine they can climb stationary solid objects, turn corners and leap to higher ground. They can also follow steep banks and turn under a walkway to climb over a clear side edge. With Advanced Monster Movement on, they can cross several surfaces to search the spot where they last saw you. Spiders can climb a pool wall to breathe. With Advanced Monster Movement on, they keep looking for a way onto dry ground. If they cannot find one, they can wait above the water and pounce when you surface. They follow collision surfaces, so some models and irregular shapes are out of reach. Older engines keep the straight climb to a flat ledge. Spiders can still use stairs or ramps. With the latest engine they can crawl down to a dry landing, cross a gentle slope to reach another wall, or turn and leap at you from a wall or ceiling. Spider Latch lets small spiders try to grab your face from these surfaces too. Triggered ambushes keep their scripted launch. |
| `jsp_swimstrokes` | Swimming through deep water or slime plays stroke sounds even without pressing Jump. Each stroke has time to finish. |
| `jsp_tempestcharge` | Hold fire for about half a second to launch the Tempest Staff's first ball. Releasing early cancels the charge without spending mana. The staff hums as it charges and stays open between shots. This setting leaves tomed lightning unchanged. |
| `jsp_tornado` | Smart Tornado Targeting makes the tomed Meteor Staff's tornado favor visible living targets over movable objects. It ignores fixed scenery when choosing a target. |
| `jsp_torchblaze` | The torch casts a larger light until the warning sound marks its last seven seconds. You can refresh it in the final five seconds. |

### Enhanced physics

In a supporting engine, **Options > Gameplay > Objects > Enhanced physics** is on by default.
The host can turn it off with `sv_enhancedphysics 0`. Assassin grenades, gibs, golem fragments and loose pieces of
breakable objects lose speed and spin on impact with the world. They can slide to a stop
or slip downhill. Ice, metal and glass slide farther than stone or flesh under the same conditions.
The throw and fuse stay the same, but a grenade can explode closer to you.

With Enhanced physics on, current jsHexen2 hosts also keep stationary players from drifting
down ordinary ramps. Players can still slide on slippery surfaces. Scripted traps and multiplayer
chunk effects keep their original behavior. Older engines ignore the object markings.

### Advanced Monster Movement

Ground monsters could zigzag on open ground, turn back and forth at a wall or pace along a
ledge while you stood below. **Advanced Monster Movement** changes how they chase you.

- **Turns.** Monsters turn toward you as they run, shorten their stride on a bend and can
  turn in place if you get behind them. They lose the occasional extra step of classic
  pursuit, so they may take longer to catch up.
- **Obstacles.** Monsters can follow a wall, round a corner or back out of a recess.
  They can keep going around a barrier even when that briefly takes them farther from you.
- **Stairs and ramps.** Monsters can look for nearby stairs on the way down. With a
  matching engine they can also retry a blocked approach uphill or around a corner
  and keep moving toward the spot where they last saw you. Long detours can still
  leave them stuck.
- **Spiders.** If one lands on another, it can step off when there is room. Spiders
  can follow a detour and move into bite range before attacking. With Spider Climbing
  on and a matching engine, they can follow a route across the floor, up a wall
  and along a ceiling. When you slip out of sight, they head for your last known
  position and search briefly before giving up. They remember a blocked approach
  for a few seconds and can try another way around. Long detours can still fool them.
- **Flight.** Imps approach more steadily and settle into a hover. Fallen angels steer
  toward the spot they chose for an attack. Both can adjust their height or go around
  nearby obstacles. They can still get boxed in.
- **Imp dives.** The wings keep moving longer during a high dive. An imp that breaks
  off a charge pulls out instead of reversing its windup. After a hit it climbs and
  backs away as space allows. Dodges keep their original animation.
- **Eidolon.** If you duck behind a pillar, he can take a longer path through his arena.
  At a junction he can check whether he would have a clear view and a shot at the spot
  where he last saw you. When choosing a detour, he prefers a new route to doubling back.
  In co-op he can turn his attention to another player he spots.

Patrols, scripted pickups and swimming keep their own movement rules. Even with
this option off, archers can move clear of blocked shots, werecats check for headroom
and Eidolon checks for pillars along his path. Iron golem size has its own switch, `jsp_golembox`.

The option starts on under **Options → jsHexen2 Progs**. Set `jsp_monstermovement 0` for
classic pursuit or `jsp_monstermovement 1` to turn it back on. The game remembers your
choice. In multiplayer the host decides for everyone.

### Detection and breakable cover

**Advanced Detection** shortens the wait before a monster notices an exposed player at close or
medium range. A dark spot can still buy you a moment. The Assassin can still hide in the shadows,
and invisibility still works. This option leaves the accuracy of shots at players alone.

**Monsters Destroy Cover** requires Advanced Monster Movement and the third or fourth difficulty.
Archers can shoot at a breakable obstacle near the spot where they last saw you. If you move
behind cover, they keep aiming at the same spot. They check for allies before releasing the
arrow and give up if the cover is too tough or the shots make no progress.

**Monster Breakable Damage** works independently. Monster attacks deal double damage to eligible
breakable brushes on the third difficulty and triple on the fourth. On every difficulty, a sliding
stone or crystal golem can smash an ordinary pillar, pot or barrel in one hit and keep moving
if the way is clear. The multiplier leaves player damage and the health of props alone.

The cover and damage options skip linked, protected and scripted obstacles. Archers and charging
golems leave explosive barrels out of their new targeting rules. Stray shots can still hit them.

### Engine support

Each switch on the jsHexen2 Progs page has a `jsp_*` console variable and a marker function of the same name.
The marker adds the switch to Options > jsHexen2 Progs. The markers for `jsp_loosedrops`, `jsp_tempestcharge` and `jsp_torchblaze`
are empty, and the engine supplies their labels and tooltips. The other markers return their own.

Advanced Monster Movement needs engine support too. The program checks
`cvar("pr_monstermovement")` before using the extra pursuit argument or choosing a detour
for Eidolon. Flight and dive changes require `cvar("pr_flymovement")` as well. Older
builds may list the switch but still use classic movement for unsupported features.

Other engines do not register these variables, so `cvar()` returns 0 there and the mechanic
behaves as in Raven's code, the same as switching it off in jsHexen2.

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

Nothing calls the function; jsHexen2 reads the text from the compiled progs. Keep these rules:

- The `return` with a string constant must be the function's first statement. If anything comes
  before it, or the function returns a variable or a computed string, the switch has no text.
  An empty `void jsp_mymod_bigjump (void) {}` also works and shows a readable form of the name
  as the label.
- A name is `jsp_` followed by up to 27 letters, digits and underscores, 31 characters in all.
- Labels are cut at 25 characters and tooltips at 256. `"Label||off"` starts off without a tooltip.
- A switch belongs to its name, not to your mod, so put your mod's name in it. Two mods that
  declare `jsp_bigjump` share one setting.
- `jsp_loosedrops`, `jsp_tempestcharge` and `jsp_torchblaze` belong to the engine: jsHexen2
  always has them, on by default. Don't use them for your own switches.
- Every other engine reads 0, so write the code so that 0 is the original behavior.
- `cvar()` runs on the server: in multiplayer the host's settings apply to everyone. Read the
  value each time you need it if a change should apply right away.
- Up to 32 switches per progs. The player's choices are saved in `config.cfg`.

## Saves

The entity fields keep Raven's order and count. Fixes are written so that
saves made before them still load. Where something already stored in a save keeps its old
behavior, the changelog row says so.

## For Devs & Modders

If you take a fix from here into another source port or a mod, check it first. This code is
developed with AI assistance, alongside the jsHexen2 engine and tested on it. A row that names a
bug as Raven's is our reading of the cause, and it can be wrong: a fix may depend on jsHexen2's
behavior, or correct an earlier change of ours rather than the original code. Compare against
Raven's source yourself.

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
correction to a batch. The jsHexen2 engine has its own version.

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

The places where this changes the game are marked **[RAVEN HCC BUG]** below. The first two are
fixed twice, on purpose:

- **Here, in the source.** Each of these lines is rewritten so that every compiler reads it the
  same way. Taken into another mod, it keeps the fix whichever compiler builds that mod: Raven's
  HCC, NHCC, uHexen2's hcc, FTEQCC, or jsHexen2-hcc with `-noretfix` or `-noifvecfix`. This source
  as a whole needs jsHexen2-hcc; see Building.
- **In the compiler.** [jsHexen2-hcc](https://github.com/KoMiKoZa/jsHexen2-hcc) builds such lines
  correctly and warns where it finds one, so the same mistake can't creep into new code here or
  into other mods. On this source it finds none left.

The third is fixed here, in the source, so every compiler builds the same game. FTEQCC lists any
such local with its warning F306; on this source it lists none.

## Changelog

One row per change. `git show <hash>` shows exactly what changed.

**[COMPATIBILITY: HEXEN II AND POP]** marks fixes for playing the original Hexen II campaign
with the same `progs.dat` whether or not you own Portal of Praevus (PoP).
For base-only play, use a jsHexen2+ build that reports missing expansion data through
`pr_noportals`. On engines without this check, Progs still assumes PoP is installed.

<details open>
<summary><h3>1.0.0 (in development): 108 game fixes, 9 Raven HCC fixes, 16 optional redesigns</h3></summary>

| Commit | Date | Change | What it does |
|---|---|---|---|
| `95e206b`, `768858b` | 2026-12-23 | Stone of Summoning | The summoned Imp Lord used to hover in your way. Between fights it tries to follow behind one shoulder and moves aside when you turn toward it. It stays solid and can still get in the way in tight spaces. |
| `768a228` | 2026-12-23 | Archer impact sounds | Low arrow hits could sound muffled with Wall Occlusion on because the spark animation placed the sound below the floor. The impact now plays where the arrow struck. |
| `89e18b8` | 2026-12-23 | Imp ice shards | Ice shards scatter a few chips against hard surfaces and leave a brief puff of frost on flesh. This also applies to the Imp Lord’s ice volleys. |
| `c43cd7c` | 2026-12-23 | Mummy arrows | Mummies now fire gold arrows in both firing poses. They keep their fire circle on impact. Arrows already in flight in older saves keep their green skin. |
| `ac900a5` | 2026-12-23 | Assassin grenades | Grenades and cluster charges could randomly produce a small flash. They now use the larger blast in midair and leave a brief patch of fire when they go off on the ground. The flames add no damage. |
| `5fd65ea`, `4e79ec3` | 2026-12-23 | Ice Mace impacts | A puff of frost marks where a creature absorbs the Crusader’s ice shot. Only shots that break spray shards. Damage and freeze buildup stay the same, and hits on frozen targets keep their metallic ping. |
| `6de671a`, `9bad970`, `6a7d675` | 2026-12-22 | Crusader spells and walls | The Crusader’s Ice Storm could hurt enemies through a thin wall, and a tornado cast against a wall could pick up a monster on the other side. Ice Storm now checks for cover before dealing area damage. Tornadoes check for room at launch and for walls before grabbing or shoving a target, with Smart Tornado Targeting on or off. Storms already active in an older save keep their original collision bounds. Thanks to [Mathuzzz](https://github.com/hexenwail/hexenwail/issues/1576) for the report and [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/issues/21) for contributing the [Hexenwail collision checks](https://github.com/hexenwail/hexenwail/pull/1578) in [#23](https://github.com/KoMiKoZa/jsHexen2-progs/pull/23). |
| `6b6c38d`, `efb6f33` | 2026-12-22 | Spider jumps | Spiders could step too close to a low obstacle before jumping and hit it on the way up. They now check for room to rise and for footing before stepping forward or backing up. If they can’t clear the obstacle safely, they resume the chase. Thanks to bobberb (Hexenwail) for [reporting the problem](https://github.com/KoMiKoZa/jsHexen2-progs/issues/14) and contributing the takeoff check in [#22](https://github.com/KoMiKoZa/jsHexen2-progs/pull/22). |
| `d59b88c` | 2026-12-22 | Pestilence’s boar | The boar could miss an obstacle on one side and swerve around empty space on the other. It now checks both sides at the edges of its body. Fix by [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/pull/20). |
| `d59b88c`, `5740b5c` | 2026-12-22 | Archer attacks | Archers and Archer Lords used the wrong odds when choosing arrows at different ranges. They now fire red and gold arrows, respectively, more often up close. Their chances of firing again stay the same. Ice archers still fire only blue arrows. Fix by [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/pull/20). |
| `d59b88c` | 2026-12-22 | Imp flight | Imps could slow down on a slight turn across 0° because they treated it as nearly a full circle. They now use the shorter turn to judge how far to fly. Fix by [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/pull/20). |
| `d59b88c`, `5740b5c` | 2026-12-22 | Monster sight and Eidolon’s movement | Monsters could overlook a threat in plain sight or react outside their field of view. They now use the intended sight angles. Eidolon could slow down even when facing his next waypoint. He now judges the turn from the waypoint’s position. The Demoness’s lightning weapon keeps its original targeting range and angles. Fix by [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/pull/20). |
| `d59b88c` | 2026-12-22 | War and Pestilence | War’s horse almost never whinnied and Pestilence’s boar almost never snorted as they moved. Both sounds now have a 1% chance to play on each movement check. Fix by [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/pull/20). |
| `40ec250` | 2026-12-21 | Spider blood | Striking a dead spider now draws green blood, just as it does when the spider is alive. Previously, the corpse bled red. |
| `aa639b6` | 2026-12-21 | Spider climbing | **[JSH2 REDESIGN]** Spiders could wait at the waterline even when a nearby wall led to dry ground. With Spider Climbing, Advanced Monster Movement and a matching engine, they keep looking for a dry landing and can spot you while they climb. They can still wait above the water if they find no exit. |
| `b6070f2` | 2026-12-21 | Spider pursuit | **[JSH2 REDESIGN]** Spiders could stall at a ledge or turn toward you through cover. With Spider Climbing, Advanced Monster Movement and a matching engine, they can cross several surfaces to investigate the last place they saw you. They give up if they lose the trail. They can still miss a long detour. |
| `460e4bc` | 2026-12-21 | Spiders in water | **[JSH2 REDESIGN]** Spiders could lose you and drown when you swam up. With Spider Climbing and a matching engine, they can climb a nearby pool wall to a dry ledge or wait just above the water for a chance to pounce. They can still bite underwater and drown if they run out of air before escaping. |
| `c09ec1a` | 2026-12-21 | Spider pursuit below walkways | **[JSH2 REDESIGN]** Spiders could circle above you after losing sight of you under a walkway. With Spider Climbing, Advanced Monster Movement and a matching engine, they can follow your trail over a nearby edge. They check the landing again before dropping from the underside and can turn back if it closes. They need to see you again to aim a leap. |
| `8d607cd` | 2026-12-21 | Spider routes around overhangs | **[JSH2 REDESIGN]** Spiders could run back and forth below you when a walkway blocked a straight climb. With Spider Climbing on and a matching engine, they can try another foothold, follow a steep bank or turn under the walkway and climb over a side edge. They need a clear landing. Advanced Monster Movement lets them follow your last known position when the ledge hides you. |
| `b3c4ae0` | 2026-12-21 | Fitted golem movement | **[JSH2 REDESIGN]** Golems using the player hull could walk partway into walls or under low ceilings. With a matching jsHexen2+ engine, stone and crystal golems now move and check breakable cover with a 48 × 48 × 80 box. Iron golems use 64 × 64 × 80 with `jsp_golembox` on. Off restores Raven’s larger hull on the next step with enough room. A golem in tight quarters keeps the player hull until the wider box fits. Older jsHexen2+ builds keep the previous player hull workaround. |
| `2b41f10` | 2026-12-21 | Cube of Force sounds | **[COMPATIBILITY: HEXEN II AND POP]** Without PoP, the Cube of Force could fill the console with warnings about its hum and targeting beep. The cube now skips those sounds when the engine reports that PoP is missing. It still targets and fires at enemies. |
| `e0a9e6c` | 2026-12-21 | Playing without Portal of Praevus | **[COMPATIBILITY: HEXEN II AND POP]** Random classes in deathmatch and the Demoness hotkey in co-op could disconnect you by selecting a missing model. Without PoP, random selection now uses the four original classes. The Demoness hotkey and the debug command that shows the player’s bounding box do nothing. With PoP installed, all five classes remain available. |
| `4a4097a` | 2026-12-21 | Ice archer growl | **[COMPATIBILITY: HEXEN II AND POP]** Without PoP, loading a level with Archer Lords could print a warning about a missing ice archer sound. The game now checks for that sound before loading it. |
| `4e7cbb4`, `c00127f` | 2026-12-20 | War’s movement | War could gallop in place or move back and forth against a pillar in the Coliseum of War (`romeric6`). He now has time to finish turning around the pillar before steering back toward his waypoint. This works with Advanced Monster Movement on or off. Fix by bobberb (Hexenwail) in [#12](https://github.com/KoMiKoZa/jsHexen2-progs/pull/12) and [#13](https://github.com/KoMiKoZa/jsHexen2-progs/pull/13). |
| `ef1be84` | 2026-12-20 | Damage triggers | If you saved just after a trap hurt you, reloading could leave the trap harmless even after its cooldown ended. It now deals damage again on schedule. Fix by [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/pull/11). |
| `ef1be84` | 2026-12-20 | Eidolon’s turns | When Eidolon turned near a pillar, our movement check could mistake a fraction of a degree for almost a full turn. It now uses the shorter angle across 0° and 360°. Fix by [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/pull/11). |
| `e980ee8`, `9a32dc1` | 2026-12-20 | Mummy flame trails | A mummy lord's missile could hit you while its trail of fire stopped short of your feet. When that happens, the last flame now lands on the floor at the point of impact. Knockback or a step back can still carry you clear. Missiles already in flight in older saves keep their original behavior until they drop another flame. Thanks to Mathuzzz for the report and [bobberb (Hexenwail)](https://github.com/KoMiKoZa/jsHexen2-progs/pull/8) for the fix. |
| `3612ed4` | 2026-12-19 | Monster totals and kills | In ports that show kill statistics, wall spiders could count twice and the cobra on `egypt5` gave no kill. Both now count once. Ordinary sheep, ambient fish and Imp Lords from the Stone of Summoning stay out of both counts. Turning an enemy into a sheep keeps its original place in the total. Saved maps keep their existing counts. Found while following up on [bobberb's Hexenwail report](https://github.com/KoMiKoZa/jsHexen2-progs/pull/9). |
| `4cf0b47`, `707bb73` | 2026-12-19 | Imp counts | Ports that display kill statistics could show too many monsters. Imps now count once, including stone imps that can wake up. The permanent gargoyle on `tower` no longer adds to the total. The original Hexen II campaign doesn't display these counts. (bobberb, [#9](https://github.com/KoMiKoZa/jsHexen2-progs/pull/9), [#10](https://github.com/KoMiKoZa/jsHexen2-progs/issues/10)) |
| `25f3315` | 2026-12-19 | Spider defaults | **[JSH2 REDESIGN]** Spider Climbing and Spider Latch now start on. You can turn either off independently under Options > jsHexen2 Progs. Saved settings take precedence. |
| `8b77cdc` | 2026-12-19 | Enhanced physics | **[JSH2 REDESIGN]** Grenades could carry much of their speed up a ramp. With [Enhanced physics](#enhanced-physics) enabled by the host, grenades and loose debris lose speed and spin on contact with terrain. A supporting engine enables this by default. Set `sv_enhancedphysics 0` for the original response. |
| `a9437c7` | 2026-12-18 | Wall and ceiling attacks | **[JSH2 REDESIGN]** With Spider Climbing on and a matching engine, spiders can turn toward you on a wall or ceiling and jump at you before reaching an edge. With Spider Latch on, small spiders can also aim for your face. They wind up before jumping, so you can dodge or repel them. |
| `c44c96e` | 2026-12-18 | Spider sightings | **[JSH2 REDESIGN]** With Spider Climbing and Advanced Monster Movement on, a spider that sees you again on foot updates its climbing destination. It could previously head back to an old ledge. |
| `cdd1a68` | 2026-12-18 | Spider pursuit | **[JSH2 REDESIGN]** With Spider Climbing on, spiders can finish a climb when you move and resume climbing after a fall. With a matching engine, they can step around a blocked edge or climb a nearby ledge to jump onto a tree crown. With Advanced Monster Movement also on, they can search the last place they saw you after losing sight. |
| `39572ca` | 2026-12-18 | Spider landings | **[JSH2 REDESIGN]** With Spider Climbing and Advanced Monster Movement on and a matching engine, spiders can also recover from a jump made mid-chase. On a slope, they wait for firm footing before trying to climb. |
| `8f28356` | 2026-12-18 | Missed spider jumps | **[JSH2 REDESIGN]** A spider that jumped from a climb and missed your ledge could pace below it. With Spider Climbing and Advanced Monster Movement on and a matching engine, it can try one climb toward the spot it saw at takeoff. |
| `575fb8e` | 2026-12-18 | Spider pursuit | **[JSH2 REDESIGN]** Spiders could lose the route to a higher floor after climbing onto an obstacle. With Spider Climbing and Advanced Monster Movement on and a matching engine, they can continue from an intermediate ledge toward the last place they saw you. |
| `8171f90` | 2026-12-18 | Scaled angel statues | Small spiders could pass through the base of the angel in Blackmarsh. The collision boxes now fit the enlarged angel there and the four smaller angels in The Catacombs more closely. The statues stay in place. Older saves keep a statue's original box if the new one would trap a player or monster. |
| `bbda177` | 2026-12-18 | Spider pursuit | **[JSH2 REDESIGN]** Spiders could pace at a ledge when you stood across a gap at the same height. With Spider Climbing on and a matching engine, they can climb down after checking for a dry landing and a wall they can climb on the other side. Wide gaps and steep slopes can still block them. |
| `995b61c` | 2026-12-18 | Spider pursuit | **[JSH2 REDESIGN]** Spiders could pace below you when a drop separated them from a climbable wall. With Spider Climbing on and a matching engine, they can spot a wall farther ahead, crawl down a short drop onto a dry floor or gentle slope, then climb toward your last known position. Deep gaps and steep slopes can still block them. |
| `92fe8d5` | 2026-12-18 | Spider pursuit | **[JSH2 REDESIGN]** With Spider Climbing on and a matching engine, spiders prefer to crawl down a ledge when they can reach a dry landing near your height. They can also climb a nearby wall and cross the ceiling to pounce on you. They can still walk, jump or drop when the surface route is blocked. |
| `92fe8d5` | 2026-12-18 | Spider Latch | **[JSH2 REDESIGN]** Small spiders could sit on your head and keep biting. With Spider Latch on, a direct landing on your head can now start a face grab. You hear a thump and a skitter when a spider grabs on. With either spider option on, a spider that stays on your head without grabbing hops off after its next bite. |
| `de6fa1b` | 2026-12-18 | Spider pursuit | **[JSH2 REDESIGN]** Spiders could pace below a ledge when it hid you from view. With Spider Climbing and Advanced Monster Movement on, a spider that loses your trail can use its last recorded spot above it for up to three seconds to find a climb. Moving out of sight leaves that spot where it was. |
| `c634482` | 2026-12-18 | Option descriptions | **[JSH2 REDESIGN]** The descriptions for Advanced Monster Movement and Spider Climbing now explain that checking routes can briefly increase CPU usage. |
| `9f5a991` | 2026-12-18 | Ground pursuit | **[JSH2 REDESIGN]** With Advanced Monster Movement on and a matching engine, ground monsters can retry a blocked route uphill or around a corner. Spiders can get off each other and close in before biting. With Spider Climbing also on, they compare nearby routes for travel time and crowding and can climb toward your last known position. Narrow passages can still slow a group down. |
| `dba9771` | 2026-12-18 | Spider pursuit | **[JSH2 REDESIGN]** With Spider Climbing on, spiders could hesitate below you or stop at a shallow drop. They now check for a climb earlier during a pause, cross small drops onto dry ground and retry after a push. With a matching engine and Advanced Monster Movement on, they also favor another route after a blocked approach. They can still crowd together at narrow ledges. |
| `e11eca1` | 2026-12-17 | Spider walk animation | **[JSH2 REDESIGN]** With Spider Climbing on, spiders could look stiff as they turned onto a wall or ceiling. They now keep the same walking rhythm they use on the ground. |
| `935b54b` | 2026-12-17 | Spider surface pursuit | **[JSH2 REDESIGN]** Spiders could gather below a perch without reaching you. With Spider Climbing on and a matching engine, they can climb solid objects, round corners, follow the underside of an overhang and jump onto a nearby perch. They can pounce from the rim if you occupy the landing. Spider Latch remains independent. |
| `4306c39` | 2026-12-17 | Spider descent | **[JSH2 REDESIGN]** With Spider Climbing on, spiders can step off a ledge when an overhang blocks their jump. They need a clear path to a dry landing near your height. |
| `5f96412` | 2026-12-17 | Spider pursuit and bites | **[JSH2 REDESIGN]** With Spider Climbing on, a spider that used to circle below you can take a shortcut up a wall. It needs a clear approach and room to land. With Spider Latch on, the spider uses its usual attack animation, bite damage and chance to bite again. The number of hits during a grab can vary. |
| `916cb5e` | 2026-12-17 | Spider Latch | **[JSH2 REDESIGN]** Small spiders can crouch and leap at your face. Sidestep after takeoff to dodge. A successful grab replaces jump damage with bites and hides your weapon in first person with the matching jsHexen2 engine. Only one spider can hold you at a time. You get three seconds before another grab can start. |
| `6f24e63` | 2026-12-17 | Spider ambushes | **[JSH2 REDESIGN]** With Spider Climbing on, spiders can approach along a flat wall or ceiling before pouncing. They drop if they lose sight of you. They stay on the surface where they started and cannot turn corners. |
| `be91859` | 2026-12-17 | Spotting exposed players | **[JSH2 REDESIGN]** Monsters could overlook a player standing in the open for several seconds. Advanced Detection shortens that wait while preserving the Assassin's ability to hide. |
| `ca6234c` | 2026-12-17 | Breaking through obstacles | **[JSH2 REDESIGN]** With Monster Breakable Damage on, monster hits do more damage to ordinary breakable brushes on the two hardest standard difficulties. Sliding stone and crystal golems can smash through breakable pillars, pots and barrels on any difficulty. |
| `85a8bca` | 2026-12-17 | Shooting at cover | **[JSH2 REDESIGN]** Hiding behind a breakable obstacle can draw fire from archers. Monsters Destroy Cover requires Advanced Monster Movement and the third or fourth difficulty. Archers give up on tough cover and skip scripted obstacles. |
| `b0156c9` | 2026-12-17 | Flight and imp dives | **[JSH2 REDESIGN]** With [Advanced Monster Movement](#advanced-monster-movement) on and a matching engine, imps switch less often between flying and hovering. They pull out of canceled charges and rise away after a hit when there is room. Imps and fallen angels can steer around obstacles in flight. |
| `4745483` | 2026-12-17 | Redrawing a ready weapon on load | Loading a save could make monsters react as if you had attacked. With a matching engine, a ready weapon stays ready and keeps the saved attack time. Normal switches and recovery from interrupted attacks still play the draw. |
| `ed2f1f2` | 2026-12-17 | Tornadoes dropping their passengers | Portal of Praevus mistook the tornado's own lift for an escape. The tomed Meteor Staff can again carry a monster or player for 3–10 seconds before throwing them, as in the original Hexen II. A blocked path or teleport can end the ride early. The funnel releases dying monsters and can pick up their movable corpses once the death animation ends. |
| `7d0e269` | 2026-12-17 | Repeated tornado hits | Repeated contact with a funnel could send an enemy flying across the room. A glancing hit now gives one shove. Another requires a break in contact of at least 0.3 seconds. A thrown enemy gets three seconds to clear the funnel without being pulled back or hit by it again. Individual meteors can still hit. Older saves made mid-throw keep only the original protection against recapture. |
| `7ff8290` | 2026-12-17 | Impact damage after landing | A monster standing still could hurt another creature or itself with speed left over from a jump or throw. Stacked spiders and a golem touching the player could die this way. Leftover speed no longer counts as an impact. Hard landings can still hurt. |
| `562ad42` | 2026-12-17 | Advanced Monster Movement on stairs | **[JSH2 REDESIGN]** Monsters could pace along a ledge when you stood below them. With [Advanced Monster Movement](#advanced-monster-movement) on and a matching engine, they can find nearby stairs, go around obstacles to reach them and follow the route down even if you briefly disappear behind cover. |
| `161aa55` | 2026-12-17 | Smart Tornado Targeting | **[JSH2 REDESIGN]** A Meteor Staff tornado could circle a destructible prop while enemies stood nearby. When looking for a new target, it now favors visible living targets over movable objects and skips targets that are too heavy. Fixed scenery can still take damage as the tornado passes. Turn off `jsp_tornado` for classic targeting. The fixes for carrying and throwing passengers apply either way. |
| `161aa55`, `d4426fd` | 2026-12-17 | Tornadoes trapping enemies in ceilings | Tornadoes could lift enemies into walls or ceilings and leave them stuck. A tornado now skips a pickup if there isn't room and lets go if its path becomes blocked. This also applies with classic targeting and to passengers carried over from older saves. |
| `df50f77` | 2026-12-17 | Werecats standing under low ceilings | A ducking werecat could get stuck by standing up under a low ceiling. It now keeps its shorter collision box until it has room to stand. |
| `390ca8c` | 2026-12-17 | Archers losing sight of you | Archers could wait indefinitely if you slipped out of sight between shots. They now resume pursuit when the pause ends. Stationary guards stay put. |
| `ae73a26` | 2026-12-17 | Eidolon stays small on Nightmare | Repeated hits could keep delaying Eidolon's transformation on Nightmare. He now starts transforming after taking 2,000 damage. The timing on lower difficulties is unchanged. Found through Storm Over Thyrion. |
| `bc57e72`, `d0f564e` | 2026-12-17 | Medusa's head spins in place | A thrown Medusa head caught between steep surfaces could spin forever. It now settles after about six seconds and fades away. Heads still in flight can finish their fall, even in low gravity. (bobberb, [#7](https://github.com/KoMiKoZa/jsHexen2-progs/pull/7)) |
| `a5dff93` | 2026-12-16 | Archer stuck behind cover | An archer could see you over low cover and keep drawing its bow even though the shot was blocked. At close range, mobile archers can now move clear before drawing again, even with Advanced Monster Movement off. |
| `12f6a5e`, `b748cc3`, `9aeb5ff` | 2026-12-17 | Advanced Monster Movement | **[JSH2 REDESIGN]** Ground monsters could zigzag or get stuck turning back and forth at a wall. They now turn as they run, follow walls and can back out of tight corners, even if the way around takes them farther from you. Without the occasional extra step of classic pursuit, they may take longer to catch up. Eidolon can take a detour toward the spot where he last saw you. [Movement details and settings](#advanced-monster-movement). |
| `21c03d7`, `d43168a` | 2026-12-15 | Sideways pushes from lifts and plates | A lift or pressure plate moving straight up or down could push objects sideways. Objects now ride straight up or down with it. Found through Storm Over Thyrion. |
| `ac72b7e` | 2026-12-14 | Medusa's first snake | A tilt carried over from another object could throw Medusa's first snake off-center. It now starts centered above the two side snakes, whose positions and aim are unchanged. (bobberb, [#6](https://github.com/KoMiKoZa/jsHexen2-progs/issues/6)) |
| `963297d` | 2026-12-14 | Medusa's left headbutt | Medusa could lunge left but hit something on her right. Her left headbutt now hits in the direction she lunges. (bobberb, [#6](https://github.com/KoMiKoZa/jsHexen2-progs/issues/6)) |
| `51d62a3` | 2026-12-14 | Eidolon walks through pillars | Eidolon could walk through a pillar on his way to a waypoint. He now checks that he fits along the path and skips blocked routes. With classic pursuit he stands guard if no clear path brings him closer to you. Found through Storm Over Thyrion. |
| `e02759c` | 2026-12-14 | Eidolon stops chasing | When a pillar hid you, Eidolon could stop because he was still choosing paths from the previous waypoint. He now chooses from the waypoint he just reached. Found through Storm Over Thyrion. |
| `01294a9` | 2026-12-13 | Dying after defeating a Rider | In single player, dying while a defeated Rider faded away could send you to the next chapter at full health. You now stay on the death screen and can press Jump to restart the level. |
| `41d89bd` | 2026-12-13 | Ring of Flight icon | Activating a Ring of Flight from your inventory could leave its icon missing from the HUD. The icon now appears when you activate the ring and disappears when you turn flight off. |
| `f4f79a2`, `2b2a1c9` | 2026-12-13 | Fish schools | Fish could crash the game when their school lost its leader. They now follow a living leader and leave the school if the leader disappears. (HoT/uHexen2, Hexenwail) |
| `1dd0d6e`, `8a79edd` | 2026-12-13 | Snake boss | The snake boss on `egypt5` could sleep through its wake-up trigger. The trigger now wakes it as long as it's alive. (HoT/uHexen2) |
| `eae4f6a` | 2026-11-22 | Assassin's hiding delay on return | Returning to a level could let the Assassin hide immediately in the dark. Entering a level now resets the hiding delay. |
| `27888e1` | 2026-11-22 | Assassin's hiding delay | The Assassin could hide too soon at the start of a game or after interrupting an earlier attempt. From level 3, she must stand still in the dark. The wait starts once she has gone two seconds without attacking. It lasts 10 seconds minus her level, or five seconds at level 5. Moving, attacking or stepping into the light resets it. |
| `2b4eff2`, `dc983a9` | 2026-11-22 | Jump and splash sounds cutting out | Splashes could cut off a jump or lifting grunt, or the Demoness's glide sound. You can now hear the splash alongside the grunt or glide. A new splash still replaces the previous one. |
| `267c8db`, `04515f8` | 2026-11-18 | Medusa's gaze beam | The green beam from a Medusa's eyes could flicker or disappear while she looked at you. It now stays visible throughout her gaze. Damage and petrification are unchanged. |
| `ad82a1b` | 2026-11-17 | Previous weapon during an attack | The previous-weapon command (`impulse 12`) skipped the wait that the number keys and next weapon (`impulse 10`) keep while you attack or change weapons. Pressed during an attack, it changed your weapon but left the old one in your hand until your next switch: the Crusader's hammer then stopped attacking, or fired Sunstaff beams. Pressed while a weapon was being drawn, it gave the drawn weapon the new one's attacks: the Crusader attacked as with the hammer while the Ice Mace was still in hand, until the hammer came back into view. Pressed while a weapon was being put away, when it picked that same weapon again, the put-away animation kept repeating, and fire, the number keys and next weapon did nothing until you pressed previous weapon again. It now waits like the others: a press during an attack or a weapon change is ignored. |
| `8822790`, `2a4c94d` | 2026-11-16 | Level-up message | **[JSH2 REDESIGN]** One centered message shows your class, new level, health and mana gains, and any new ability at level 3 or 6. The console keeps a copy. Health gains reflect the 150-point cap, and the Crusader also sees when mana refills. Turn off `jsp_levelup` for Raven's messages. Other engines and servers using `sv_protocol 19` also use Raven's messages. |
| `6ac6c8c`, `a124426` | 2026-11-15 | Iron golem size | **[JSH2 REDESIGN]** Iron golems could get stuck in corridors where their bodies appeared to fit. With `jsp_golembox` on, they use the player's collision hull to navigate tighter spaces. Parts of the model may overlap walls or ceilings. Changes take effect when the golem next walks or runs, including in older saves. Turning the switch off restores Raven's larger hull as soon as it fits. Other engines use Raven's hull. |
| `8d014e1` | 2026-11-15 | Silent barrels | Pushing a barrel made no sound, while a pushed chair scrapes along the floor. Barrels now make the same wooden scrape, as they do in Raven's HexenWorld. |
| `03db4a6`, `cfc07ce`, `2081855`, `3802965`, `e537687` | 2026-11-15 | Tempest Staff charge | **[JSH2 REDESIGN]** With `jsp_tempestcharge` on, hold fire for about half a second to launch the first ball. Releasing early cancels the charge at no cost. The staff hums while charging, stays open between shots and closes when you release a held charge. With the switch off or on another engine, a tap fires after the windup, the ball carries the hum and holding fire launches the first ball quickly. Both modes fire about once a second after that. |
| `68cc25e`, `29e414e`, `e2e0748`, `943d0a0`, `0245829`, `7caf329` | 2026-12-13 | Two-size torch light | **[JSH2 REDESIGN]** With `jsp_torchblaze` on, the torch casts a larger light until the warning sound marks its last seven seconds. You can refresh it in the final five seconds. With the switch off, the light stays at its original size and you can refresh it only in the last five seconds before the warning. Engines without support use the original light size. In either mode, refreshing a torch no longer lets you reuse it forever (`f997888`), other effects can't bypass the refresh timer, and loading an older save no longer leaves a white light after the torch burns out. |
| `ddac294` | 2026-11-15 | Punch dagger stuck on one swing | **[RAVEN HCC BUG]** A stone imp set to awaken on sight could force the Assassin's punch dagger to repeat its fourth swing. The dagger now cycles through all four. This affects custom encounters where a stone imp has no `targetname` and no `wait -1`. Neither original campaign uses that setup. |
| `b6281c9`, `e537687`, `9b7b1f3`, `5a91351`, `3bfa095` | 2026-11-14 | Tomed Meteor Staff timing | In Raven's game the tomed Meteor Staff could fire too fast and drain your mana. The first tornado launches as soon as you press fire. The staff recoils quickly but keeps about 0.45 seconds between shots, even with rapid taps. Each tornado costs 20 green mana. Saving during recoil and releasing fire before loading no longer launches an extra tornado. |
| `163ec37` | 2026-11-14 | Ice Mace skipped shots | The Ice Mace plays one of five short firing animations at random and fires an ice shard as each one starts. When it picked the animation it had just played, it began that one partway through and fired nothing. Every animation fires now, so held fire shoots at an even pace. |
| `c533f4a` | 2026-11-14 | Flame Orb cast | The Flame Orb's fire code ran every server frame on top of the weapon's own timing, so the hand cast played two frames at a time and was over in a tenth of a second, and a faster machine fired faster. The cast now plays out in full, and the Flame Orb fires once per cast: about one stream a second, or one swarm every 1.7 s with the Tome of Power. |
| `e8f8d81` | 2026-11-14 | Meteor tornado fell behind falling targets | **[RAVEN HCC BUG]** The tomed Meteor Staff's tornado speeds up by its target's speed to keep up with it, but a target falling or jumping straight up or down counted as standing still, so the tornado fell behind. It now keeps up with those too. |
| `d744e84`, `884e2aa` | 2026-11-13 | Swim strokes | **[JSH2 REDESIGN]** The swim stroke sound played only when you pressed jump to swim up, so plain swimming was silent. Swimming through deep water or slime now plays a stroke each time the last one has finished, and the jump stroke waits for its sound to finish too, so strokes never cut off or overlap each other. Floating still, sinking and wading waist-deep stay silent. Switch: `jsp_swimstrokes`; off, or on another engine, a stroke plays only on jump, with Raven's timing. |
| `2a97ca9` | 2026-11-13 | Gauntlet second punch | The second punch of the Paladin's gauntlet combo was meant to skip two frames of its wind-up but never did. It now lands its hit a little sooner. |
| `2a97ca9` | 2026-11-13 | Monster jump spots worked once | The spots in maps where monsters jump across a gap stopped working after the first monster used them. They now work for every monster, unless the map sets them to work once. In Portal of Praevus this changes tibet2 and tibet9: monsters jump each time they cross one. |
| `2a97ca9` | 2026-11-13 | Bubble emitters | A map's bubble emitter set to repeat puffed once and stopped, and one triggered a second time streamed bubbles without end. They now puff every time the map says, and each trigger gives one puff. The maps that ship with the game don't use them this way. |
| `607a622`, `286a21c` | 2026-11-13 | Medusas never stepped aside | A medusa without a clear shot at you was meant to step to the side to get one, but she kept coming straight at you. She now sidesteps. |
| `607a622` | 2026-11-13 | Imps died in mid-air | An imp killed in flight played out its whole death while still falling. It now falls in its falling pose, lands with a thud and then finishes dying. |
| `607a622` | 2026-11-13 | Doors that froze while closing | In rare cases a closing door froze at the end of its travel, without its closing sound, and the game still treated it as closing. It now stops as closed, with the sound. |
| `607a622` | 2026-11-13 | Silent crown capture | Taking the Sword and Crown in a team game was meant to play a thunderclap, but the sound was misnamed and nothing played. It plays now. |
| `dd3347c` | 2026-11-12 | Hurt imps and sheep staggered the wrong way | **[RAVEN HCC BUG]** A hurt imp or sheep is meant to stagger away from whoever hit it. It always staggered toward the same compass direction instead, wherever you stood. It now backs away from you. |
| `dd3347c` | 2026-11-12 | Mezzomen blocked shots from behind | **[RAVEN HCC BUG]** A mezzoman is meant to block or charge only at a shot coming at his front. He also reacted to shots from the side or behind, which he couldn't see. Now only shots in front of him count. |
| `dd3347c` | 2026-11-12 | Pentacles climbing down | **[RAVEN HCC BUG]** The wall-crawling Pentacles started climbing down at random even when the step down was blocked. It now does so only when the step down works. |
| `dd3347c` | 2026-11-12 | Narrow particle sprays | **[RAVEN HCC BUG]** The meteor tornado's spray in water or lava, and the burst where Death's bones land, came out in a tighter spot than meant. They now spread as wide as written. |
| `9fbe0c6` | 2026-11-12 | Players pushed each other from any side | **[RAVEN HCC BUG]** In coop and deathmatch, running into another player is meant to push them only when you're moving toward them. The check never worked, so a player beside or behind you was pushed too. It now pushes only a player you're moving toward. |
| `9fbe0c6` | 2026-11-12 | Golems fired their eye beam without seeing you | **[RAVEN HCC BUG]** A golem charging its eye beam was meant to fire only if it could see you, but it fired whenever it faced you, behind a wall too. Without a line of sight it now goes back to chasing you. |
| `9fbe0c6` | 2026-11-12 | Victory roar through walls | **[RAVEN HCC BUG]** When a mezzoman or yakman killed its target, it roared or howled whenever it faced the body, even out of sight behind a wall. It now does so only when it can see the body. |
| `e95be96` | 2026-11-12 | Bag contents | **[JSH2 REDESIGN]** Aiming at a backpack within reach shows what's inside as a centered message to you alone: one line per item with its count, and items you can't take marked "(full)" in the console's lettering. In coop a player's pack is titled with their number ("Player 2's Backpack"). A game message stays up for 3 seconds before the list comes back. Switch: `jsp_baglist`; off, or on another engine, there's no list. |
| `0778bc4`, `dcedcb5` | 2026-11-12 | Bag pickup threw away what didn't fit | Touching a bag gave you what you could carry and lost the rest: with 23 Discs of Repulsion, a bag of 5 gave you 2 and the other 3 were gone. You now take what fits and the rest stays in the bag for you or a teammate. A bag you've partly emptied waits a second before it gives you more, so standing on it doesn't top you up after every shot. The bag goes once it's empty, or after its usual two minutes. The pickup message lists only what you took, without the stray number that came before armor pieces. |
| `8d98ee4` | 2026-11-12 | Full mana used up a dropped bag | Touching a bag with nothing in it you could carry (full mana, for example) took the bag anyway and printed "You get ...Nothing!", so in coop it used up a teammate's dropped pack. Such a bag now stays on the ground, as single mana pickups do, for someone who has room. |
| `a099c06` | 2026-11-12 | Returning tomed hammer shoves you | With the Tome, the Crusader's hammer flies back to you after each throw. On the way back it was solid to you, so when it reached you, you stopped dead for a moment, stepped up, or were pulled back. It now passes through you and is caught the moment it reaches you. |
| `a099c06` | 2026-11-12 | Returning hammer hits | **[JSH2 REDESIGN]** On its way back, the tomed hammer strikes enemies in its path with the same hit as on the way out. It doesn't strike the same enemy twice in a row, so the one it bounced off isn't hit again. Switch: `jsp_hammerreturn`; off, or on another engine, it hurts nothing on the way back. |
| `de01716` | 2026-11-12 | Imp swoop attack does nothing | An imp's swoop has one hit, and anything that touched the imp first used it up: your own shot during its wind-up, a wall it brushed, another imp's ice shot. The charge then flew into you and did no damage. Now only contact during the attack itself counts, and shots are ignored. A shot hitting the imp mid-charge no longer stuns it or flings it along the shot's path. |
| `3a2360b` | 2026-11-11 | Scarab Staff charge sound stutters | The charge sound restarted four times at the start of each charge, because each charge frame lasts four game ticks. It now plays once per charge. |
| `abb3791` | 2026-11-11 | Barrels slide away under a player | Standing on a barrel, chair or pushable brush pushed it the way the player moved, so it slid out from under them, and landing on one shoved it aside. A player on top now stands on it. A side push that was sometimes ignored now always works. |
| `3540d74`, `e537687` | 2026-11-11 | Scarab Staff charge and recovery | Rapid taps could fire pincers without waiting for the staff to recover. The staff now finishes recovery between taps, and the Assassin can fully charge a pincer in about 0.8 seconds. |
| `1fb7bf7` | 2026-11-11 | Thrown items stuck in the ceiling or floor | A thrown inventory item was placed at a fixed spot in front of the view after a thin line check. Under a low ceiling it started inside the ceiling and hung there; thrown down, it started in the floor or was refused. It now starts where its box fits, and players or monsters next to you no longer block it. A refused throw no longer deletes the previous item. |
| `b9c19e1` | 2026-11-11 | Monsters flick back to your corpse | Monsters copy the enemy of a nearby monster that spots one, without checking it is alive, so after you died they kept turning back to your body. With no enemy on either side, the same shortcut stopped walking monsters for up to a second. A dead or missing enemy is now ignored. |
| `27e0dda`, `9662622` | 2026-11-11 | Armor used the wrong class's values | Armor values are stored as four pieces per class but were looked up one slot per class, so every class except the Paladin got other classes' pieces. With all four worn, the Crusader got 65%, the Necromancer 60% and the Assassin 45%, instead of 55%. Each class now uses its own values, which jsHexen2's HUD (an engine fix) already showed. |
| `79aefbf` | 2026-11-11 | Patrollers walk to the player at the end of a path | A patrolling monster that reached a path corner with no next target walked to the player instead of stopping, without having seen them, and after a death paced over the body. Looking up an empty target name matched the first unnamed entity, the player. A corner with no target now ends the path. |
| `7bd2a94` | 2026-11-11 | Monsters pace over your corpse | After you died, monsters dropped you as their enemy but kept walking to your body, through it and back. A monster that loses its enemy now returns to its patrol path, or stands where it is. One whose map target is not a patrol corner also stands instead of walking back to that target. |
| `f39ee64`, `220e4b5` | 2026-11-11 | Loose monster drops | **[JSH2 REDESIGN]** A killed monster throws each dropped item out separately, the way Quake throws its backpack, instead of leaving one bag on the corpse. Containers split their contents and pop them up. Player packs stay bags, and a drop of more than 8 items stays one bag. Switch: `jsp_loosedrops`; off, or on another engine, drops are as in the original. |
| `28d692c` | 2026-11-11 | Dropped armor gave nothing | A piece of armor dropped by a monster or a coop/DM player printed its pickup message but gave nothing: the pickup reads the item's type name, which dropped pieces lacked. They are named now. A dropped piece already lying in an older save still gives nothing. |
| `6419bcb` | 2026-11-11 | Lifted objects fly off sideways | Lifting an object (impulse 13) could carry it sideways, because objects at rest keep the sideways speed they landed with. The lift now clears that speed, so the object goes straight up and lands where it stood. |
| `3582715` | 2026-10-15 | Pickup sound on every tomed hammer catch | With the Tome, every catch of the returning hammer played the weapon-pickup sound. Raven's note marks the sound as a placeholder for the select animation, which already plays. The catch is now silent apart from that animation. |
| `e507ce9`, `e38568d` | 2026-10-15 | Deathmatch on maps without DM spawns | Starting deathmatch on a map with no `info_player_deathmatch` (`thomas`, for one) looped forever looking for a spawn spot until the engine aborted the game. It now falls back to the normal player start after three passes. Maps with DM spawns are unchanged. |
| `a51d7e1` | 2026-10-15 | Explosions at the map origin | An explosion sometimes went off at the map origin (Raven's FIXME). An exploding grenade, arrow or mine stayed damageable during its own blast, so a second explosion could kill it mid-explosion and leave it reading a deleted entity's position. Explosives are now undamageable once they go off, as exploding barrels already were. |
| `922564c` | 2026-10-15 | Chained explosions crash | Explosives destroyed by another explosion blew up inside the first one's damage loop. A chain of about eight overflowed the VM's call stack ("stack overflow", Raven's "crashes in a loop" FIXME), and shorter chains skipped part of the outer blast's victims. They now explode one frame later, as exploding barrels did. Damage and radius are unchanged. |
| `6fd1e2e` | 2026-10-15 | Rats vanish when they jump | Rats from broken barrels that leapt at a drop fell through to the walk step in the same think. Walking refuses airborne entities, and the failure handler deleted the rat. The jump now ends the think. |
| `26e6543` | 2026-10-15 | Rotating doors stuck open | A rotating door blocked on the first frame of closing froze open and ignored triggers (Raven's FIXME). The angular move computed a zero travel time and a NaN spin. It now handles "already there" the way sliding doors do, so a blocked door bounces and retries. |
| `22b5c8a` | 2026-08-15 | Monster drops always lost | Every random drop a monster rolled was lost: the loot was written to the corpse after the corpse had been copied to the drop. The roll now writes to the drop. Mana rolls were also counted as artifacts, and a henchman roll with nothing in it counted as a drop; the counting is corrected and the probability table is unchanged. Also present in HoT/uHexen2. |
| `22b5c8a` | 2026-08-15 | Mana-only backpacks deleted | A bag holding only mana or instant health was built and then deleted, because the guard counted artifacts and armor only. It now uses the same test as the guard above it. Affects monster drops and player packs in coop/DM. |
| `0a3304f` | 2026-06-19 | Broken jump after level re-entry | Re-entering a level kept a corrupt negative `.scale` from the previous level, and the jump impulse uses scale, so the player jumped downward. `ClientReEnter` now resets a non-positive scale to 1, as a fresh spawn does. What writes the bad scale is still unknown. |
| `b9e5573` | 2026-06-15 | Vorpal double mana charge | An un-tomed Vorpal hit cost 2–4 blue mana instead of 2: it was billed from a stale trace and charged twice for a direct hit. It now costs 2, plus 2 only when the swing also hits other monsters, and 0 on a miss. Tome mode is unchanged. |
| `856878a` | 2026-06-13 | Demoness mana typo | Damage taken refilled the Demoness's green mana 7–10 times too fast at high levels: `level - 2/10` instead of `(level - 2)/10`. Fixed to match the blue-mana line. (Pa3PyX) |
| `856878a` | 2026-06-13 | Soul spheres grant mana | The Necromancer's soul spheres were meant to grant mana, as the manual says, but read values nothing set. Restored with the documented decay: full value if collected quickly, fading over the sphere's 15 seconds. (Pa3PyX, as in HoT/uHexen2) |
| `856878a` | 2026-06-13 | Leech removes Mystic Urn overheal | The sickle's life leech and soul-sphere health clamped health to the maximum, deleting Mystic Urn overheal. Healing now applies only below the maximum. (Pa3PyX) |
| `b40cabd` | 2026-06-12 | Deathmatch rules in single player and coop | `noexit` and the time and frag limits applied in every mode, so leftover deathmatch settings could kill a player at an exit or end a map. They now require deathmatch. (HoT/uHexen2) |
| `b40cabd` | 2026-06-12 | Impulse 11 progression cheat | `impulse 11` let any player set the cross-level progression flags. Disabled, as in HoT. |
| `a97a976` | 2026-06-12 | Flag arithmetic corruption | Five places set flags with `+=` instead of the bitwise operator, corrupting the flags when the bit was already set. Fixed. (HoT/uHexen2) |
| `a97a976` | 2026-06-12 | Summoned weretiger head gib | A summoned weretiger's head-gib model was not precached, since summons skip its spawn function. Now precached in the summon path. (HoT/uHexen2) |
| `f4f79a2` | 2026-06-12 | Skull wizard teleports to the origin | If the skull wizard's target died during his teleport, he reappeared relative to a stale reference at the map origin. He now drops the target and reappears at random. (HoT/uHexen2) |
| `f4f79a2` | 2026-06-12 | Stuck bolts warp away | Crossbow bolts and stickmines stuck to a removed entity followed its recycled slot, usually to the map origin. They now detach and fall. (Shanjaq/uhexen2-progs) |
| `1dd0d6e` | 2026-06-12 | Werepanther corpse attacks | A werepanther killed mid-charge kept its body slam active and hit players while sliding. It now checks that it is alive. (HoT/uHexen2) |
| `1dd0d6e` | 2026-06-12 | Imp dies "alive" | The imp's rising death never cleared its alive flag or stopped its wing sound. Both fixed. (HoT/uHexen2) |
| `1dd0d6e` | 2026-06-12 | Medusa's noisy corpse | Looping attack sounds kept playing on Medusa's corpse. Her death now silences them. (HoT/uHexen2) |
| `ddbc82d` | 2026-06-12 | Tornado always throws | `if (x = -1)` assigned instead of compared, so the tornado always threw victims at its goal and broke its own timer. Fixed. (HoT/uHexen2) |
| `ddbc82d` | 2026-06-12 | Lavaballs barely rise | `self.speed == 1000;` compared instead of assigned, leaving lavaballs at speed 0. Fixed. (HoT/uHexen2) |
| `ddbc82d` | 2026-06-12 | Raven shots pass through everything | A second assignment set the raven missile's solid type from the wrong constant, making it non-blocking. The line is removed. (HoT/uHexen2) |
| `ddbc82d` | 2026-06-12 | Assassin fade always on | A precedence slip made the assassin's fade-back branch always true. Parenthesized. (HoT/uHexen2) |
| `24efda5` | 2026-06-12 | Eidolon ending blocked | Killing Eidolon during his intro or transformation left him dead in an invalid state, and the ending never started. He is now invulnerable until each howl completes. (HoT/uHexen2) |
| `c36b473` | 2026-06-12 | Praevus ending blocked | The expansion's ending fired only from Praevus's health stages, so killing him fast enough to skip one left it stuck. His death now fires the chain once if the stages missed it. (HoT/uHexen2) |
| `9afccb3` | 2026-06-12 | Deathmatch level change on custom maps | Deathmatch on a custom map with no exit overwrote the current map name with "demo1". It now uses the next-map variable and records where an exit leads. (HoT/uHexen2) |
| `10cdf83` | 2026-06-12 | Summoned monster in a wall | A summoned creature that spawned in a wall removed itself, then kept initializing. It now stops. (HoT/uHexen2) |
| `25962aa` | 2026-06-12 | Tibet5 prayer wheel timer | A timer used 999999999999, too large for a float, which broke the prayer wheel. Replaced with the "never think again" value. (HoT/uHexen2) |
| `25962aa` | 2026-06-12 | Temple of Mars prize trigger | Spawnflag 8 means "trigger 4" on cross-level triggers but "start inactive" elsewhere, so the prize trigger started dead. Cleared on spawn. (HoT/uHexen2) |
| `d78477a` | 2026-06-12 | Scarab Staff deletes the world | A stray semicolon made the scarab's death remove its chained model unconditionally, which removed the world entity when there was none. Fixed. (HoT/uHexen2) |
| `f49860e` | 2026-06-12 | Unkillable monsters | A player-only camera invulnerability check applied to every entity, so a monster with a stray value in that field could not be damaged. Players only now. (HoT/uHexen2) |
| `f49860e` | 2026-06-12 | Tibet1 pentacles heal from hits | A player-only damage bonus was read from monsters too, turning their damage negative, so the catapult pentacles healed. Players only now. (HoT/uHexen2) |
| `09450d3` | 2026-06-12 | Mezzoman crash | The "assignment to world entity" crash: the mezzoman's reflection trigger kept running after removing itself when its owner died. It now stops. (HoT/uHexen2) |
| `09450d3` | 2026-06-12 | Tibet7 yakman never spawns | Removing a mezzoman's shield left a stale reference, and a later removal deleted whatever entity reused the slot; on tibet7 that was the yakman's spawner. References are now cleared. (HoT/uHexen2) |
| `03db4a6`, `2081855`, `e537687` | 2026-06-12 | Tempest Staff fixes | **[JSH2 REDESIGN]** With the Tome of Power, holding fire could skip every other lightning strike. The staff now strikes about every 0.2 seconds. The draw spin takes about 0.8 seconds. The shot sound no longer plays twice. With charging off, the ball's flight hum no longer doubles up either. Switching weapons mid-shot clears the staff's light without putting out a torch. |
| `9bf5d28` | 2026-06-12 | Scorpion claw misses on slopes | The scorpion's claw traced straight from its floor-level origin, so on slopes and steps it hit terrain and never connected. A miss now retries aimed at the target's center with the same reach. Flat ground is unchanged. (Shanjaq/uhexen2-progs) |
| `68cc25e` | 2026-06-12 | Water douses the torch | Raven wrote a water-douse function and never called it (`//Never called?!`). Restored: going fully under water puts out a lit torch, and a torch can't be lit with your head under water (no torch is used). Always on. |
| `f997888` | 2026-06-12 | Infinite-torch exploit | A torch was used up only at burn-out, and refreshing it near the end postponed that forever. It is now used up when lit, like other artifacts. (Math; same fix as SoT) |
| `660f17b` | 2026-06-12 | Torch light bug | `EF_TORCHLIGHT` was 6, two other effect flags combined, so firing the Tempest Staff or catching fire could turn the torch into a wide white light or put its light out. It is now its own flag, and other code no longer strips the torch's light. |
| `e872eb7` | 2026-06-12 | Version print | The console prints `jsHexen2+ Progs 1.0.0 (based on Raven v1.12a)` on connect. |
| `78436a8` | 2026-06-12 | Vanilla import | Raven's mission-pack source v1.12a, unmodified. |

</details>

## Building

The source is in `portals/`. Build it with [jsHexen2-hcc](https://github.com/KoMiKoZa/jsHexen2-hcc)
1.0.2 or later; a ready-built `hcc.exe` for Windows is on its
[Releases](https://github.com/KoMiKoZa/jsHexen2-hcc/releases) page:

```
cd portals
hcc
```

The program is written to `portals/progs.dat`, and the compiler writes `files.dat` in the same
folder. jsHexen2-hcc 1.0.1 builds it too, with `hcc -ot -name Progs.src`.

Older compilers can't build this source. Raven's HCC, NHCC and jsHexen2-hcc 1.0.0 don't accept
`\\` (a backslash) in a string, which the bag list uses for the `\1` lettering escape. Keep
temporary sharing enabled. With `-noot`, both jsHexen2-hcc 1.0.2 and 1.0.3 exceed the 65,536 globals
the format allows.

Keep the first 16 characters of the connect message in `Client.hc` (`ClientConnect`) exactly
`jsHexen2+ Progs `. jsHexen2 looks for them to recognize a build of these progs; without them it
treats your build as someone else's program.

## License

GPL v2, the license of Raven's Hexen II source release that this code is based on.
