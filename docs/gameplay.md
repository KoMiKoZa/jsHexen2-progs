<p align="center">
  <a href="https://github.com/jshexen2"><img src="../.github/icon.png" width="144" height="144" alt="Gold XII logo"></a>
  <br>
  <strong>This is part of the <a href="https://github.com/jshexen2">jsHexen2 project</a></strong><br>
  Status: <strong>Unreleased (WIP)</strong>
</p>

<p align="center">
  <a href="../README.md"><img src="../.github/nav/readme.svg" alt="README"></a>
  <a href="../CHANGELOG.md"><img src="../.github/nav/changes.svg" alt="Changelog"></a>
  <a href="gameplay.md"><img src="../.github/nav/gameplay-active.svg" alt="Gameplay"></a>
  <a href="porting.md"><img src="../.github/nav/porting.svg" alt="Porting guide"></a>
  <a href="../LICENSE"><img src="../.github/nav/license.svg" alt="License"></a>
</p>

# Gameplay settings

In [jsHexen2](https://github.com/jshexen2), open **Options > jsHexen2 Progs** for the 16 switches below.
They start on, as does [Enhanced physics](#enhanced-physics) in the Gameplay menu.
Saved settings take precedence. In multiplayer, the host chooses the rules.

The [changelog](../CHANGELOG.md) marks optional changes with **[JSH2 REDESIGN]**.
Turning off a redesign keeps the bug fixes in that code. Other engines may support only some of these settings.

| Switch | What it covers |
|---|---|
| `jsp_baglist` | On a supporting protocol 2026 host, aiming at a backpack within reach lists what's inside. |
| `jsp_goldarrows` | With **Gold Mummy Arrows** on, mummies fire bright gold arrows. Off restores their original green color. This setting works independently of particle effects. |
| `jsp_golembox` | Iron golems use a 64 × 64 × 80 movement box with a matching engine. Off restores Raven’s larger hull when it fits. Stone and crystal golems can use 48 × 48 × 80 with either setting. Fitted boxes need engine support, a suitable map hull and room to fit. Otherwise the smaller player hull can still apply. |
| `jsp_hammerreturn` | The Crusader's tomed hammer can hit enemies on its way back. It won't hit the same enemy twice in a row. |
| `jsp_levelup` | On a supporting protocol 2026 host, one centered message shows your class, new level, health and mana gains, and any new ability. The console keeps a copy. |
| `jsp_loosedrops` | Monsters and containers scatter drops of up to eight items. Larger drops and players' backpacks stay intact. |
| `jsp_monstermovement` | [Advanced Monster Movement](#advanced-monster-movement) helps ground monsters turn, get around obstacles and find routes up or down. Imps and fallen angels steer in flight. Eidolon can take detours along his arena paths. With a matching engine, pursuing spiders avoid walking onto each other. Route searches can briefly increase CPU usage. |
| `jsp_monsterdetection` | [Advanced Detection](#detection-and-breakable-cover) helps monsters notice exposed players sooner. |
| `jsp_monstercover` | [Monsters Destroy Cover](#detection-and-breakable-cover) lets archers shoot at breakable cover on the third and fourth difficulties with Advanced Monster Movement on. |
| `jsp_monsterdamage` | [Monster Breakable Damage](#detection-and-breakable-cover) increases monster damage to breakable scenery and lets charging golems smash through obstacles. |
| `jsp_spiderlatch` | **Spider Latch** works independently of Spider Climbing. Small spiders can grab your face with a leap or by landing on your head. They use their normal bite attacks for up to three seconds. You can move and use artifacts, but firing stops. A Disc of Repulsion works before and during the grab. Teleporting, becoming invincible, activating flight, submerging your head, touching damaging flames or lava, or landing hard can also free you. In co-op a teammate can kill the spider. |
| `jsp_spiderclimbing` | **Spider Climbing** lets spiders waiting on a flat wall or ceiling crawl toward you along that surface before they jump. When spiders spot you above them, they compare nearby routes. These checks can use extra CPU time. With a matching engine and Advanced Monster Movement on, spiders chasing the same target weigh travel time and crowding when choosing between walking, jumping and climbing. With a matching engine they can climb stationary solid objects, turn corners and leap to higher ground. They can also follow steep banks and turn under a walkway to climb over a clear side edge. With Advanced Monster Movement on, they can cross several surfaces to search the spot where they last saw you. Spiders can climb a pool wall to breathe. With Advanced Monster Movement on, they keep looking for a way onto dry ground. If they cannot find one, they can wait above the water and pounce when you surface. They follow collision surfaces, so some models and irregular shapes are out of reach. Engines that support the switch but lack the extra route checks keep the straight climb to a flat ledge. Spiders can still use stairs or ramps. With the latest engine they can crawl down to a dry landing, cross a gentle slope to reach another wall, or turn and leap at you from a wall or ceiling. Spider Latch lets small spiders try to grab your face from these surfaces too. Triggered ambushes keep their scripted launch. |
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

With Enhanced physics on, current [jsHexen2](https://github.com/jshexen2) hosts also keep stationary players from drifting
down ordinary ramps. Players can still slide on slippery surfaces. Scripted traps and multiplayer
chunk effects keep their original behavior. The extra physics requires engine support.

### Advanced Monster Movement

Ground monsters could zigzag on open ground, turn back and forth at a wall or pace along a
ledge while you stood below. **Advanced Monster Movement** changes how they chase you.

- **Archers.** Between volleys, an archer pauses for about half a second to a second
  before drawing again. An archer can fire immediately or hold the bow drawn while
  tracking you or backing away. A clear shot is released when the aiming animation
  finishes if the archer hasn't already fired. Turning this option off restores the original timing.
  Archers keep facing a visible target either way.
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
- **Stone of Summoning.** Between fights, the Imp Lord tries to stay behind one shoulder.
  It tries to move aside when you turn toward it. It stays solid even with this option off.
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
