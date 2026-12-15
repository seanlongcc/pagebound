# Weapons

Two weapons are playable. The [candidate list](#candidates) holds 28 more ideas for an eventual roster of 20. Star is the opening balance reference. Both starters are Common.

| Starter and resource | Damage | Cooldown | Target range | Mark radius | Catalysts |
| --- | ---: | ---: | ---: | ---: | --- |
| [Star Sticker Swarm](../data/weapons/prototype_star_sticker_swarm.tres) | 100 | 1.0 s | 8 m | 0.6 m | Star, Moon |
| [Waxlight Comet](../data/weapons/prototype_waxlight_comet.tres) | 45 | 0.9 s | 6.5 m | 0.98 m | Firelight, Light |

**Range** starts at the player and scales acquisition and unlocked links. **Size** scales footprints. **Cadence** increases attack rate. Divide cooldown by the combined rate multiplier, with a 0.15 s minimum in the prototype.

## Star Sticker Swarm

- **L1** (`star_sticker_swarm`) fires orbiting stars at nearby enemies. Direct hits only through L4.
- **L5** places a Star node on a normal hit. Evict the oldest above the cap of five, then link to the nearest other node within range. A dash fires a free volley without creating nodes. Start its link from the existing node nearest the hit. Both forms need at least two nodes.
- **L10** visits every node once, nearest unused first. Ignore link distance for this chain. With N nodes, draw N−1 segments. Acquisition range still matters.
- Each segment pierces for 50% weapon damage with fixed 0.45 m hit width. A target can take one hit per segment, including several different segments in a single attack. Pulse the connected nodes and show each line briefly.

## Waxlight Comet

- **L1** (`waxlight_comet`) deals full impact damage to every enemy in the area. Only the attack visual remains before L5.
- **L5** leaves marks. The prototype keeps up to six inactive marks for 12 s. Dashing through one activates it for 1.0 s. Tick immediately and every 0.33 s while active, each for 35% of activation damage. Duration bonuses extend this window.
- **L10** activates the connected group of touching or overlapping inactive marks. Double the scaled L5 window (2.0 s base) and retain the same tick damage and interval. Range bonuses extend connection reach. A brief visual fade adds no damage ticks.

## Upgrade cards

New weapons start at L1. Each choice after that adds a level and its rolled effect. L5 and L10 also unlock the fixed features above. Levels alone grant no extra base stats.

| Rarity | Roll | Percentage stats | Effect count or active cap |
| --- | ---: | ---: | ---: |
| Common | 60% | +10% | +1 |
| Uncommon | 25% | +20% | +1 |
| Rare | 9% | +35% | +2 |
| Epic | 5% | +50% | +2 |
| Legendary | 1% | +75% | +3 |

Roll rarity within a weapon upgrade. Keep [draft category weights](game.md#drafts) independent. Apply `proc_chance` as additive percentage points up to the named cap. Critical stats belong to [passives](items.md) and evolutions.

| Designed pool | Cards grouped by effect |
| --- | --- |
| Star | Star Strike (direct damage), Star Reach (range), Star Node Cap (active cap), Ricochet Hit (link damage), Extra Stars (count), Dash Volley (dash damage) |
| Waxlight | Comet Burst (impact and mark damage), Wax Radius (size), Wax Duration (active time), Wax Capacity (inactive cap), Comet Count (count), Dash Ignition (ticks), Waxlight Reach (range), Slow Wax (control strength if slow is enabled) |

**Known difference.** [WeaponUpgradePool](../src/runtime/weapon_upgrade_pool.gd) lists the live cards, including Comet Cadence and Chain Burst. [RunUpgradeState](../src/runtime/run_upgrade_state.gd) currently combines damage upgrades by weapon and stat. Reconcile the two lists and test the intended scope of each card before expanding the pool.

## Evolutions

A level 10 weapon can evolve once per run when a level 5 passive matches a path's catalyst. For example, Candle Spark enables Firelight for Waxlight Comet. The item stays equipped and may enable other weapons. Replace the weapon in its existing slot at L10 and lock out its other path.

Show the enabling item, tag, resulting behavior and preview. Preserve the material identity and give the player a visible jump in power. The offer source is undecided. Today's draft and reward pools contain no evolution cards. The goal is two paths per selected weapon, 40 definitions and eight finished evolutions.

## Candidates

Choose 18 more with at least five close-range and five distinct damage-over-time weapons in the final roster. Each of the ten catalyst families appears six times across the 30 candidates. † marks concepts that needed review in the original shortlist. Crown Compass, Ribbon Whip and Bannerlight Vanguard were cut.

Cadence bands in seconds are Fast 0.6–0.9, Medium 1.0–1.4, Slow 1.5–2.2 and Heavy 2.5–4.0. Dash interactions start at L5.

| Candidate | Catalysts | Band | L1 | L5 | L10 | Dash |
| --- | --- | --- | --- | --- | --- | --- |
| Dreamsap Glob | Dream, Water | Slow | Slow and damage a pack with a puddle | Merge overlapping pools | Pulse across lanes | Stretch sap into a snare |
| Color Bloom † | Bloom, Wonder | Medium | Seed a bloom under a crowd | Kills seed nearby blooms | Chain across packs | Scatter pollen into smaller blooms |
| Moonbeam | Moon, Light | Medium | Pierce a crowd in a line | Moonlit targets reflect fragments | Sweep rotating arcs | Reflect a beam along a crossed line |
| Briar Fold | Bloom, Thread | Medium | Lay a seam that erupts when crossed | Root targets at the center | Raise a temporary maze | Prime and strengthen a seam |
| Dawn Halo | Light, Echo | Fast | Tick damage and cleanse in a ring | Convert hostile marks into bursts | Detonate after enough absorption | Send a clean pulse outward |
| Moonwash Breaker | Water, Moon | Medium | Send a returning wave along movement | Add ripples on return | Cross the page with heavy backwash | Widen the return through a wash streak |
| Rainbow Thread | Thread, Dream | Medium | Link foes to share pulses | Ride damaging thread rails | Pull linked packs into a blast | Accelerate along a link and share damage |
| Pocket Parade † | Wonder, Star | Slow | Summon sprites that ram foes | Leap through packs | March inward from page edges | Command a charge along the dash |
| Lumen Reliquary | Light, Firelight | Slow | Place a light that pulses at your feet | Link two with a beam | Form a chapel of linked lights | Beam to the next light |
| Starseed Vigil | Bloom, Star | Medium | Grow a sentry on impact | Fire arcing volleys | Grow a temporary garden | Trigger a final stronger volley |
| Resonant Hymn | Echo, Water | Fast | Pulse at close range | Spread resonance once | Chain overlapping rings | Stretch and replay the pulse at dash end |
| Emberwrit Wyrm | Firelight, Bloom | Medium | Breathe a short fire stroke | Ignite compatible marks | Circle and burn long lanes | Reignite and fork a stroke |
| Mooncourt Ring † | Moon, Dream | Slow | Place delayed blast rings | Apply Moonlit on detonation | Overlaps persist as a zone | Collapse a ring into a larger blast |
| Astral Marblefall † | Wonder, Star | Slow | Drop a marble into a crowd | Knock back small enemies | Ricochet giant marbles | Release crater shards or redirect a marble |
| Dreamwake Armada † | Water, Wonder | Heavy | Launch a ship along movement | Ripple the wake once | Sweep in parallel bands | Surge forward from the wake |
| Vesper Thread | Thread, Star | Medium | Stitch a winding path through a pack | Snap after a delay | Weave a lattice | Tighten a crossed stitch into a pulse |
| Afterglow | Light, Firelight | Fast | Leave a trail while moving | Slow crossing enemies | Weave a wide continuous path | Braid the trail into a burst line |
| Umbral Crescent | Moon, Thread | Fast | Slash around the player | Alternate left and right | Expand empowered slashes | Empower the next arc after a sweep |
| Solar Mantle | Firelight, Light | Fast | Damage in a persistent aura | Flare on dash | Flare across a large area | Expand the mantle briefly |
| Dream Veil | Dream, Bloom | Medium | Release nearby haze | Stack drowsiness until it bursts | Blanket major routes | Tear haze into a crescent trail |
| Starglass Shower † | Star, Echo | Medium | Rain shards at visible points | Refract the next nearby hit | Cover the visible page | Gather splinters into a burst |
| Mirror Waltz | Dream, Echo | Slow | Replay movement as damaging echoes | Widen recorded dashes | Replay a longer route | Leave a brighter, wider replay segment |
| Wishwell Vortex | Wonder, Water | Slow | Pull and damage enemies in wells | Count enemies touched across wells | Scale a network blast | Cross a ring to detonate all wells |
| Skykite Chorus † | Wonder, Thread | Slow | Circle then dive diagonally | Synchronize crossing dives | Dive from multiple angles | Direct every kite along the dash |
| Cloudcastle | Bloom, Echo | Heavy | Drift and rain damage | Fire cannons on dash | Drift in formation | Push castles forward and fire from all sides |
| Dream Gates | Dream, Thread | Heavy | Link damaging gates with beams | Gather foes at the oldest gate | Form a temporary network | Teleport touched foes, then explode all gates |
| Bell Tower of Stars † | Echo, Moon | Heavy | Toll expanding rings | Resonate across towers | Overlap tolls over a broad area | Trigger every tower together |
| Starrail Express † | Water, Firelight | Heavy | Cross the page by rail | Detonate fading rails | Run two parallel routes | Detonate all fading rails |

<details>
<summary>Candidate upgrade cards by weapon, with scope, stat and any chance cap</summary>

- **Dreamsap Glob** — Sap Damage (puddle, `damage`) · Sap Pool (puddle, `size`) · Sap Hold (puddle, `duration`) · Throw Reach (placement, `range`) · Glob Count (cast, `effect_count`) · Sap Slow (puddle, `control_strength`) · Snare Pulse (merged pool, `control_strength`) · Dash Snare (dash payoff, `damage`) · Active Pools (puddle network, `active_cap`)
- **Color Bloom** — Bloom Burst (bloom, `damage`) · Bloom Footprint (bloom, `size`) · Bloom Hold (bloom, `duration`) · Bloom Reach (placement, `range`) · Pollen Chance (defeat proc, `proc_chance`, cap 75%) · Pollen Count (defeat proc, `effect_count`) · Bloom Spread (propagation, `range`) · Dash Splash (dash payoff, `size`) · Bloom Field (bloom network, `active_cap`)
- **Moonbeam** — Beam Cut (main beam, `damage`) · Beam Length (main beam, `range`) · Beam Width (main beam, `size`) · Moon-Line (Pagecraft line, `duration`) · Moonlit Fragment (Moonlit effect, `damage`) · Fragment Reach (Moonlit effect, `range`) · Fork Chance (Moonlit effect, `proc_chance`, cap 75%) · Script Sweep (capstone, `size`) · Dash Reflection (dash payoff, `damage`)
- **Briar Fold** — Eruption Hit (seam eruption, `damage`) · Seam Length (armed seam, `range`) · Eruption Width (seam eruption, `size`) · Armed Hold (armed seam, `duration`) · Seam Count (cast, `effect_count`) · Root Grip (seam root, `control_strength`) · Chain Eruption (seam proc, `proc_chance`, cap 50%) · Dash Prime (dash payoff, `damage`) · Active Seams (armed seam, `active_cap`)
- **Dawn Halo** — Halo Tick (constant ring, `damage`) · Halo Radius (constant ring, `size`) · Clean Trace (Pagecraft trace, `duration`) · Clean Pulse (cleanse burst, `size`) · Pushback (constant ring, `control_strength`) · Ring Cadence (constant ring, `cadence`) · Absorb Chance (hostile-mark proc, `proc_chance`, cap 75%) · Dash Pulse (dash payoff, `damage`)
- **Moonwash Breaker** — Outgoing Wave (outgoing wave, `damage`) · Backwash (return wave, `damage`) · Breaker Width (wave path, `size`) · Wave Reach (wave path, `range`) · Wash Streak (Pagecraft streak, `duration`) · Ripple Count (return wave, `effect_count`) · Push Force (wave hit, `control_strength`) · Dash Widen (dash payoff, `size`)
- **Rainbow Thread** — Thread Pulse (linked enemies, `damage`) · Link Reach (link network, `range`) · Thread Hold (Pagecraft line, `duration`) · Link Count (link network, `effect_count`) · Web Pull (web detonation, `control_strength`) · Shared Cadence (linked enemies, `cadence`) · Rail Burst (dash payoff, `damage`) · Active Threads (link network, `active_cap`)
- **Pocket Parade** — Sprite Ram (sprite hit, `damage`) · Sprite Count (summon group, `effect_count`) · Sprite Reach (summon group, `range`) · Sprite Stay (summon group, `duration`) · Ram Cadence (summon group, `cadence`) · Stitch Trail (Pagecraft trail, `duration`) · Trail Damage (Pagecraft trail, `damage`) · Dash Charge (dash payoff, `damage`) · Active Parade (summon group, `active_cap`)
- **Lumen Reliquary** — Beacon Pulse (placed beacon, `damage`) · Beacon Radius (placed beacon, `size`) · Beacon Hold (placed beacon, `duration`) · Pulse Cadence (placed beacon, `cadence`) · Beam Hit (linked beam, `damage`) · Beam Reach (linked beam, `range`) · Beacon Count (placed beacon, `active_cap`) · Dash Link (dash payoff, `damage`)
- **Starseed Vigil** — Sentry Shot (sentry, `damage`) · Seed Impact (projectile impact, `size`) · Sentry Hold (sentry, `duration`) · Sentry Reach (sentry, `range`) · Seed Count (cast, `effect_count`) · Volley Count (sentry, `effect_count`) · Sentry Cadence (sentry, `cadence`) · Dash Volley (dash payoff, `damage`) · Active Sentries (sentry, `active_cap`)
- **Resonant Hymn** — Pulse Hit (player pulse, `damage`) · Pulse Ring (player pulse, `size`) · Resonance Hold (resonance mark, `duration`) · Pulse Cadence (player pulse, `cadence`) · Echo Count (resonance echo, `effect_count`) · Spread Reach (resonance spread, `range`) · Slow Hum (resonance mark, `control_strength`) · Harmonic Wake (dash payoff, `damage`)
- **Emberwrit Wyrm** — Breath Stroke (fire stroke, `damage`) · Stroke Width (fire stroke, `size`) · Stroke Hold (Pagecraft stroke, `duration`) · Breath Reach (fire stroke, `range`) · Bite Hit (close bite, `damage`) · Breath Cadence (wyrm, `cadence`) · Ignite Chance (compatible marks, `proc_chance`, cap 75%) · Dash Reignite (dash payoff, `damage`)
- **Mooncourt Ring** — Ring Burst (ring detonation, `damage`) · Court Circle (ring, `size`) · Ring Hold (armed ring, `duration`) · Ring Reach (placement, `range`) · Ring Count (cast, `effect_count`) · Moonlit Hold (Moonlit mark, `duration`) · Court Slow (dream circle, `control_strength`) · Dash Collapse (dash payoff, `damage`) · Active Rings (armed ring, `active_cap`)
- **Astral Marblefall** — Marble Impact (falling impact, `damage`) · Crater Ring (impact mark, `size`) · Crater Hold (Pagecraft ring, `duration`) · Drop Reach (placement, `range`) · Roll Reach (rolling marble, `range`) · Knockback (rolling marble, `control_strength`) · Shard Burst (dash payoff, `effect_count`) · Giant Marble (cast proc, `proc_chance`, cap 50%)
- **Dreamwake Armada** — Ship Hit (spectral ship, `damage`) · Wake Stripe (Pagecraft wake, `damage`) · Wake Width (Pagecraft wake, `size`) · Wake Hold (Pagecraft wake, `duration`) · Ship Reach (ship path, `range`) · Fleet Count (cast, `effect_count`) · Wake Ripple (fade ripple, `damage`) · Flagship Surge (dash payoff, `damage`)
- **Vesper Thread** — Thread Hit (weave path, `damage`) · Thread Path (weave path, `range`) · Stitch Line (Pagecraft stitch, `duration`) · Stitch Width (Pagecraft stitch, `size`) · Weave Points (weave path, `effect_count`) · Snap Pulse (stitch snap, `damage`) · Snap Reach (stitch snap, `size`) · Dash Tighten (dash payoff, `damage`)
- **Afterglow** — Trail Burn (movement trail, `damage`) · Trail Width (movement trail, `size`) · Trail Hold (movement trail, `duration`) · Trail Cadence (movement trail, `cadence`) · Bright Path (continuous movement, `proc_chance`, cap 75%) · Trail Slow (movement trail, `control_strength`) · Radiant Loop (dash proc, `proc_chance`, cap 50%) · Dash Braid (dash payoff, `damage`)
- **Umbral Crescent** — Crescent Cut (close arc, `damage`) · Crescent Arc (close arc, `size`) · Crescent Reach (close arc, `range`) · Cut Trace (Pagecraft cut, `duration`) · Sweep Cadence (close arc, `cadence`) · Double Sweep (sweep proc, `proc_chance`, cap 50%) · Full Circle (dash payoff, `size`) · Dash Cut (dash payoff, `damage`)
- **Solar Mantle** — Mantle Burn (constant aura, `damage`) · Mantle Radius (constant aura, `size`) · Mantle Cadence (constant aura, `cadence`) · Corona Trace (Pagecraft trace, `duration`) · Flare Radius (dash payoff, `size`) · Flare Burn (dash payoff, `damage`) · Flare Hold (dash payoff, `duration`) · Solar Ring (dash proc, `proc_chance`, cap 50%)
- **Dream Veil** — Haze Damage (dream haze, `damage`) · Haze Cloud (dream haze, `size`) · Haze Hold (dream haze, `duration`) · Patch Count (cast, `effect_count`) · Haze Drift (dream haze, `range`) · Drowsy Burst (drowsy stacks, `damage`) · Haze Slow (dream haze, `control_strength`) · Dash Tear (dash payoff, `damage`) · Active Veils (dream haze, `active_cap`)
- **Starglass Shower** — Shard Hit (shard rain, `damage`) · Shard Splash (shard impact, `size`) · Splinter Hold (Pagecraft splinter, `duration`) · Shower Count (cast, `effect_count`) · Shower Reach (visible scatter, `range`) · Glint Hit (splinter glint, `damage`) · Glint Chance (splinter proc, `proc_chance`, cap 75%) · Dash Gather (dash payoff, `damage`)
- **Mirror Waltz** — Replay Hit (mirror replay, `damage`) · Replay Trace (mirror replay, `size`) · Trace Hold (Pagecraft trace, `duration`) · Record Window (mirror replay, `duration`) · Replay Cadence (mirror replay, `cadence`) · Echo Replay (dash segment, `effect_count`) · Offset Dancer (replay proc, `proc_chance`, cap 50%) · Trace Crossing (trace interaction, `damage`)
- **Wishwell Vortex** — Churn Damage (active well, `damage`) · Well Radius (active well, `size`) · Well Hold (active well, `duration`) · Well Reach (placement, `range`) · Well Count (well network, `active_cap`) · Pull Force (active well, `control_strength`) · Touch Scaling (network charge, `damage`) · Ring Detonation (dash payoff, `damage`)
- **Skykite Chorus** — Kite Dive (dive path, `damage`) · Tail Streak (Pagecraft tail, `duration`) · Dive Width (dive path, `size`) · Dive Reach (dive path, `range`) · Kite Count (chorus, `effect_count`) · Dive Cadence (chorus, `cadence`) · Wind Push (dive path, `control_strength`) · Dash Tug (dash payoff, `damage`)
- **Cloudcastle** — Castle Rain (rain patch, `damage`) · Rain Footprint (rain patch, `size`) · Castle Stay (Cloudcastle, `duration`) · Castle Drift (Cloudcastle, `range`) · Rain Cadence (rain patch, `cadence`) · Cannon Count (dash payoff, `effect_count`) · Cannon Hit (dash payoff, `damage`) · Active Castles (Cloudcastle, `active_cap`)
- **Dream Gates** — Gate Aura (gate aura, `damage`) · Gate Radius (gate aura, `size`) · Gate Hold (gate, `duration`) · Gate Reach (placement, `range`) · Gate Count (gate network, `active_cap`) · Beam Hit (gate beam, `damage`) · Beam Cadence (gate beam, `cadence`) · Gate Burst (dash payoff, `damage`)
- **Bell Tower of Stars** — Toll Ring (tower ring, `damage`) · Ring Radius (tower ring, `size`) · Tower Stay (tower, `duration`) · Tower Reach (placement, `range`) · Toll Cadence (tower, `cadence`) · Ring Count (tower, `effect_count`) · Tower Count (tower network, `active_cap`) · All-Tower Toll (dash payoff, `damage`)
- **Starrail Express** — Express Hit (express route, `damage`) · Rail Width (express route, `size`) · Rail Hold (Pagecraft rail, `duration`) · Route Reach (express route, `range`) · Express Count (cast, `effect_count`) · Rail Detonation (dash payoff, `damage`) · Detonation Width (dash payoff, `size`) · Grand Express (cast proc, `proc_chance`, cap 50%)

</details>
