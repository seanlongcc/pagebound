# Passive items and the Wonder Box

[Draft rules](game.md#drafts) govern how items appear. Start with zero, equip up to five unique items and level each through five ranks. Each table entry is the **total at that rank**. Candle Spark L2 gives +20% in total.

## In-run items

Rows **1–5** have [playable resources](../data/passives/). Their base ladders and Moon Button's low-health bonus work. The other four special L5 effects are targets. Rows **6–23** are planned.

- Apply ordinary bonuses globally to eligible player-owned effects. Catalyst tags are for [evolutions](weapons.md#evolutions). L5 activates them, including all ten families on Foundational Keepsake.
- Chance bonuses add percentage points up to the effect's cap. Critical chance caps at 75%. Crit damage adds to the 2× multiplier up to 4×.
- Cadence increases rate. Divide base cooldown by the rate multiplier. Limit extra effects, active objects and dash charges to explicitly supported channels. Recharge refills spent charges.
- Foundational Keepsake scales damage, size, duration, range, cadence and control strength only.
- Find rarity is metadata. The provisional weights for Common through Legendary are 60, 25, 9, 5 and 1. Item finds currently ignore them. Weapon upgrade rolls use their own [rarity table](weapons.md#upgrade-cards).

| # | Item | Rarity | Stat | Catalysts | L1 | L2 | L3 | L4 | L5 |
|---:|---|---|---|---|---:|---:|---:|---:|---:|
| 1 | Candle Spark | Common | damage | Firelight, Light | +10% | +20% | +30% | +40% | +50%, first player-owned hit per enemy deals +10% damage |
| 2 | Cloud Seed | Common | size | Bloom, Wonder | +10% | +20% | +30% | +40% | +50%, every 5th eligible cast gets extra +50% size |
| 3 | Dream Thread | Common | duration | Dream, Thread | +10% | +20% | +30% | +40% | +50%, every 5th eligible timed effect gets extra +50% duration |
| 4 | Ribbon Spool | Common | range | Thread, Star | +10% | +20% | +30% | +40% | +50%, outer 25% range hits/effects are 10% stronger |
| 5 | Moon Button | Common | cadence | Moon, Echo | +10% | +20% | +30% | +40% | +50%, +10% cadence while HP is at or below 50% |
| 6 | Firefly Charm | Uncommon | proc_chance | Light, Wonder | +10% chance | +20% chance | +30% chance | +40% chance | +50% chance, first failed eligible trigger retries after cooldown |
| 7 | Seashell Lullaby | Uncommon | control_strength | Water, Echo | +10% | +20% | +30% | +40% | +50%, eligible control touch applies +10% damage taken for 1s |
| 8 | Acorn Charm | Epic | effect_count | Bloom, Star | +1 | +2 | +3 | +4 | +5, eligible casts have 20% chance for one extra effect |
| 9 | Pocket Locket | Epic | active_cap | Dream, Wonder | +2 | +4 | +6 | +8 | +10, cap-replaced objects persist as faded echoes for 2s |
| 10 | Lucky Pebble | Rare | luck | Star, Wonder | +20% Luck | +40% Luck | +60% Luck | +80% Luck | +100% Luck, promote one weapon-upgrade draft card to Epic once per run |
| 11 | Blanket Pin | Common | armor | Thread, Light | 10% mitigation | 20% mitigation | 30% mitigation | 40% mitigation | 50% mitigation, post-hit 1s invulnerability, 60s cooldown |
| 12 | Paper Heart | Common | max_health | Bloom, Light | +100 HP | +200 HP | +300 HP | +400 HP | +500 HP, later run level-ups heal 100 HP |
| 13 | Dewdrop Thimble | Uncommon | health_regen | Water, Bloom | +5 HP/s | +10 HP/s | +15 HP/s | +20 HP/s | +25 HP/s, drops 100 HP dewdrop every 60s, max 3 active |
| 14 | Firefly Jar | Uncommon | xp_magnet_range | Light, Wonder | +10% | +20% | +30% | +40% | +50%, pulls Color Motes from Page Event area after event |
| 15 | Storybook Key | Uncommon | xp_gain_rate | Dream, Star | +10% | +20% | +30% | +40% | +50%, Page Event success tags current enemies for 30s, tagged kills drop double XP |
| 16 | Wooden Star | Rare | crit_chance | Star, Light | +10% chance | +20% chance | +30% chance | +40% chance | +50% chance, crits have 1% execute chance on normal non-elite, non-boss enemies |
| 17 | Tiny Crown | Rare | crit_damage | Light, Wonder | +10% | +20% | +30% | +40% | +50%, crit kills splash 50% overkill damage in a small area |
| 18 | Feather Cape | Uncommon | dash_range | Thread, Moon | +10% | +20% | +30% | +40% | +50%, dash leaves a 2s slow trail |
| 19 | Button Boots | Rare | dash_count | Wonder, Thread | +1 charge | +1 charge | +2 charges | +2 charges | +3 charges, dashing through player Pagecraft refunds 1 charge, 10s cooldown |
| 20 | Moonlace Stopwatch | Rare | dash_recharge | Moon, Echo | -10% | -20% | -30% | -40% | -50%, next player-owned hit after dash deals +50% damage |
| 21 | Paper Pinwheel | Common | movement_speed | Water, Bloom | +10% | +20% | +30% | +40% | +50%, after dash ends, +25% movement speed for 1s |
| 22 | Foundational Keepsake | Legendary | base_stat_boost | All 10 at L5 | +2% | +4% | +6% | +8% | +10%, all catalyst tags active and opens one Legendary weapon-upgrade draft |
| 23 | Second Bookmark | Epic | low_health_ward | Dream, Light | 20% HP trigger, 100 HP/s for 2s, 60s cooldown, 0.5s invuln | 30% trigger, 3s regen, 55s cooldown, 0.6s invuln | 40% trigger, 4s regen, 50s cooldown, 0.7s invuln | 50% trigger, 5s regen, 45s cooldown, 0.8s invuln | 60% trigger, 6s regen, 40s cooldown, 1s invuln, one full-HP revive, cleanse, 2s invuln |

## Wonder Box

These planned permanent bonuses apply once at run start. Add them to item bonuses unless a track says otherwise. Use the same critical caps. Luck has no current effect on draft categories. Keep revive, base stat boost, effect count, active cap and extra dash charges exclusive to in-run rewards.

| Stat Track | Tier 1 | Tier 2 | Tier 3 | Tier 4 | Tier 5 | Notes |
|---|---:|---:|---:|---:|---:|---|
| damage | +5% | +10% | +15% | +20% | +25% | Applies to player-owned damage. |
| size | +5% | +10% | +15% | +20% | +25% | Area, width, footprint. |
| duration | +5% | +10% | +15% | +20% | +25% | Includes lifetime. |
| range | +5% | +10% | +15% | +20% | +25% | Target, placement, travel, link, seek reach. |
| cadence | +5% | +10% | +15% | +20% | +25% | Faster weapon attack/cast rate. |
| proc_chance | +5% chance | +10% chance | +15% chance | +20% chance | +25% chance | Additive trigger chance, per-effect caps still apply. |
| control_strength | +5% | +10% | +15% | +20% | +25% | Slow, pull, push, snare, knockback. |
| luck | +10% Luck | +20% Luck | +30% Luck | +40% Luck | +50% Luck | Draft rarity raffle modifier only. |
| armor | 5% mitigation | 10% mitigation | 15% mitigation | 20% mitigation | 25% mitigation | Incoming damage mitigation. |
| max_health | +50 HP | +100 HP | +150 HP | +200 HP | +250 HP | Starting max health. |
| health_regen | +2 HP/s | +4 HP/s | +6 HP/s | +8 HP/s | +10 HP/s | Passive health recovery. |
| xp_magnet_range | +5% | +10% | +15% | +20% | +25% | Pickup radius for XP motes. |
| xp_gain_rate | +5% | +10% | +15% | +20% | +25% | Multiplies XP gained. |
| crit_chance | +5% chance | +10% chance | +15% chance | +20% chance | +25% chance | Global crit chance, cap 75%. |
| crit_damage | +5% | +10% | +15% | +20% | +25% | Adds to crit multiplier bonus, final cap 4x. |
| dash_range | +5% | +10% | +15% | +20% | +25% | Dash distance. |
| dash_recharge | -5% | -10% | -15% | -20% | -25% | Dash charge recharge time only. Does not affect weapon cadence. |
| movement_speed | +5% | +10% | +15% | +20% | +25% | Player movement speed. |
