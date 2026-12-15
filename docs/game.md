# How a run works

Tiny heroes defend the drawings in a fading storybook. The player decides where to move, when to dash and which cards to take. Automatic attacks change the page. A good build gives the player a reason to revisit ground they just crossed.

## Playable today

The prototype runs on a **64 × 40 m** page. Start with Dog, no passive items and one level 1 [weapon](weapons.md). Star Sticker Swarm is the opening balance reference. Waxlight Comet tests crowd damage and dash routing.

| Moment | What to verify |
| --- | --- |
| Before starting | The menu and starter picker hold the simulation. No enemies, XP or elapsed run time. |
| First fight | The opening Wax Imp dies to one base Star hit. The first level costs 25 XP. Dog visibly fetches motes. |
| 1:00 | **Fill the Color Well** (`fill_color_well`) starts a 60 s countdown immediately. Lure enemies into the 5.25 m radius. The death position counts, regardless of player location. |
| 15 kills inside the Well | Open one reward draft. A timeout gives no reward. Either outcome leaves the run active. |
| 3:30 | **Crownless Echo** (`crownless_echo`) waits for any active event. It has 2,400 HP, deals 240 contact damage and drops 1,000 XP. Killing it clears its banner and play continues. |
| 5:00 and beyond | Evaluate readability and build progress. There is no timed victory. Death stops progression. Retry should reset the camera, encounter state, upgrades and pools. |

### Movement and survival

- Move at 4.5 m/s on X/Z. Up is negative Z. Normalize diagonals and clamp to the page.
- Dash along current or last movement at 14 m/s for 0.15 s (nominally 2.1 m), with 0.14 s recovery and 2 s recharge. Sample the path between actual endpoints. The intended 0.15 s protection from hits is still missing.
- Start at 1,000 HP. Normal contact deals 90 within 0.85 m with a 0.7 s shared cooldown. The current damage path handles HP and death. Critical hits, mitigation and timed status rules are planned.
- Wax Imp (`wax_imp`) starts at 70 HP and 1.45 m/s. Flicker Imp (`flicker_imp`) joins the pressure pool after the first minute at 45 base HP and 3.2 m/s. Both drop 5 XP.

### Pressure and XP

The first minute ramps from 8 to about 25 living enemies with no extra pressure spawns. After that, refills spend the same spawn credit as pressure waves. The 30-minute curves move toward 320 living enemies, 1.0 to 0.2 s between waves and a **2 to 15 kills/s** target. Health scales by `1 + 7 × p^1.6`, where `p` is elapsed time divided by 30 minutes, clamped to 0–1.

Collect Color Motes to gain XP. The player attracts them within 3 m. Dog picks a mote within 6 m of the player and finishes the trip even if the player moves away. Collection by someone else should end the fetch. Immediate reuse of the same pickup node can currently send Dog after a different mote. Award XP once on collection, including any merged value.

[RunLevelTracker](../src/runtime/run_level_tracker.gd) owns the curve. Costs start at 25 XP, rising by 50 per level through level 20, then 65 through level 40 and 80 thereafter. Level 50 takes 67,225 XP total. Carry surplus into the next level and queue one draft per level gained.

## Drafts

1. Pause and show three choices. Each normal card rolls **70% upgrade, 30% new gear**. Within either category roll weapon or item equally.
2. Redirect an unavailable type to its sibling, then to the other category. Avoid duplicate choices while distinct legal options remain. No pity or forced weapon levels.
3. A new piece of gear enters at level 1. An upgrade adds one level. Allow five weapons up to level 10 and five [passives](items.md) up to level 5. Dog uses a separate slot.
4. Successful Page Events guarantee at least one new gear choice if any legal unowned gear fits. Current drafts exclude evolutions, chest rewards and boss rewards.
5. Once **all** normal choices are exhausted, offer repeatable global +5% damage, range, size, cadence or duration bonuses. The small prototype pool can run out before every slot fills.

## Standard chapter target

[Waxlight Castle](content.md) should take a player from the hub through a full run and back with spendable progress. These are playtest targets, separate from the short encounter schedule above.

| Run clock | 5:00 | 10:00 | 15:00 | 20:00 | 25:00 | 30:00 |
| --- | --- | --- | --- | --- | --- | --- |
| Encounter | Event 1 | Event 2 | Event 3 | Event 4 | Event 5 | Final boss |
| Player level | 5–10 | 10–20 | 20–30 | 30–40 | 40–48 | ~50 |

- Warn 10 seconds before an event. Start its 180 s timer at spawn. Pick a reachable site fully outside the camera, leaving room for the whole objective. Reject blocked, locked, clipped and boss-only sites. If none are legal, report the failure and skip unsafe placement.
- Give the player a reason to cross the page. Point at offscreen objectives and hide the marker when visible. The prototype currently has a fixed label and approximate visibility checks.
- By 20–25 minutes, a full build with a pet and an evolution should clear crowds quickly. Preserve readable danger even when strong builds skip boss phases.
- At 30:00, stop standard events and queue the boss until any active event resolves. **Defeating the final boss wins.** Resolve death and victory once, in event order. Show the outcome, time, build, events, kills and earned progress.
- Later modes can add Hard and Endless. In Endless, resume events on five-minute marks after the finale, no earlier than 35:00. Keep normal gear caps.

## Pagecraft target

Keep the two playable interactions in [Weapons](weapons.md). Add Color Bloom for spreading pulses, Dreamsap for slows and dash snares, Clean Page to cleanse and heal, and hostile Blankness to weaken friendly marks. Later materials include Paperfold walls, Moonlight beams and Storythread rails.

Use packed cell data on X/Z with separate friendly and hostile layers. Start with 1 m cells and 10 × 10 m chunks. Test 0.5 m cells only if resolution matters. Record source, density and decay. Query the full dash path and redraw dirty regions. Keep simulation independent of how many marks are drawn.
