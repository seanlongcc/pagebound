# Building the first chapter

Blankness drains color and memory from a storybook. Each restored spread should change the hub visibly, reveal a clue and introduce a new way to use the page. Keep story beats short enough to read between fights.

**Scope.** The [prototype](game.md#playable-today) has two starters, five items, Dog, two imps, one Page Event and a mini-boss. Everything below describes the intended chapter or later concepts. Build and test one complete route from selection to victory and back to the hub before expanding the roster.

## Waxlight Castle

- Build a 120 × 90 m page with castle paths, folded walls, waxlit bridges, towers, crown sigils and torn gates. Use a visible boundary. Leave at least 40 × 30 m clear for the boss.
- Spread event anchors across reachable lanes. Avoid spawning enemies on the player, even when they camp a corner. Prefer distant gates outside the view. Delay a spawn when no fair position exists.
- **Crownless Knight** telegraphs straight charges. **Moat Mote** floats and leaves slowing Dreamsap droplets. These are the two chapter-specific enemies.
- Aim for 8–12 shared enemies. Candidates include Scribble Imp (chase), Ink Wisp (ranged), Tornling (zigzag), Smudge Slime (corruption), Crooked Knight (charge), Faded Fox (flank), Nightmare Bunny (hop), Paper Bat (crossing), Hollow Star (burst), Weeping Cloud (puddles), Thorn Doodle (roots), Folded Gremlin (ambush), Color-Eater (mark consumption), Blot Beast (elite) and Blank Husk (suppression).
- **Finale decision open.** The chapter pitch uses **The Crooked Crown** with knight waves and blank royal sigils. The boss roster proposes **The Crownless Scribble** with charges, crown marks and Blankness pools. Pick one identity before assigning a permanent ID. Keep [Crownless Echo](../src/runtime/crownless_echo_controller.gd) as the short encounter.

### Event pool

Select five events during a [standard run](game.md#standard-chapter-target). The theme guides the visuals and reward flavor. Use the normal successful-event draft guarantee. Only the Well exists in the current run.

| Event | Objective | Theme |
| --- | --- | --- |
| Fill the Color Well | Defeat enemies inside the ring | Color Bloom |
| Patch the Torn Path | Hold near the tear or collect patches | Paperfold |
| Rescue the Lost Sticker | Clear enemies and dash across the sticker | Star Sticker |
| Chase the Runaway Moon | Keep up with the moving moon | Moonlight |
| Defend the Tiny Crown | Protect the crown | Royal |
| Clean the Blank Spot | Clear corruption nodes | Clean Page |
| Wake the Pop-Up Tower | Dash across fold lines | Paperfold |
| Save the Pet Doodle | Escort or rescue a companion | Pet quest |
| Light the Firefly Jar | Collect light motes under pressure | Dreamlight |
| Bind the Storythread | Connect three anchors | Storythread |

## Heroes and mastery

First implement Waxlight Knight, Paint Witch and Sticker Mage. The broader five-hero target adds Dreamsap Goblin and Mender Monk. Confirm that scope and starter choices against the [weapon shortlist](weapons.md#candidates). Today's weapon picker is independent of heroes.

Mastery uses cumulative XP from survival, Page Events, boss kills and milestones. Each rank adds gameplay value. The first three tracks below are proposals. In particular, Ribbon Whip was cut, Fairy Ring and Watercolor Wave lack current rows, and Sticker Mage's old attachment bonuses need to fit the current node rules.

| Rank | XP | Waxlight Knight | Paint Witch | Sticker Mage |
| ---: | ---: | --- | --- | --- |
| 1 | 0 | Waxlight Comet, trail dash, thicker marks | Color Bloom, smear dash, mix colors | Star Sticker Swarm, decoy dash |
| 2 | 50 | +5% mark lifetime | +5% bloom area | +5% attachment duration |
| 3 | 125 | Alternate starter pending | Watercolor Wave proposal | Fairy Ring proposal |
| 4 | 250 | Slash through wax every 5 s | Splash through bloom every 5 s | Decoy expires into three mines |
| 5 | 500 | Royal Waxblade | Garden Witchstorm | Holographic Familiar Storm |
| 6 | 800 | Choose thickness, length or water resistance | Choose area, pulse speed or water spread | Choose orbit speed, pop strength or shield chance |
| 7 | 1,200 | +10% wax damage on marks | +10% bloom damage against slows or snares | +10% pet and projectile damage on tagged foes |
| 8 | 1,700 | +10% dash trail length and 1 s slow | Longer streak and clearer pickups | −10% decoy cooldown after an event |
| 9 | 2,300 | Crownfire Dragonline | Prismatic Cauldron | Peeling Moon Court |
| 10 | 3,000 | Free Waxlight upgrade at run level 5 | First Bloom upgrade adds 5% Pagecraft duration | First sticker weapon offered gains a level |

Ranks 5 and 9 unlock exclusive evolution paths. Normal [eligibility](weapons.md#evolutions) still applies. Later hero concepts include Moonline Ranger (piercing lines), Paper Prince (fold walls), Watercolor Kid (puddle dash) and Pet Warden (command dash).

## Doodle Den

Equip one pet outside gear slots. Give it visible support, a recognizable action and feedback when it helps. Start with [Dog](../src/runtime/dog_support_pet.gd). It never deals damage. Tier 1 fetches XP within 6 m. Tier 2 can also fetch health once those pickups exist. Tier 3 reaches 8.625 m.

Next are Cat, Duck, Frog and Bunny. Quest ideas include surviving three ambushes, finishing the Pond chain, triggering 50 puddle combos and completing a dash challenge respectively. These need support behaviors and a first-chapter unlock route. Dog starts equipped in the prototype. Its permanent unlock and price are undecided.

Prefer rescues and quests. Provisional fallback purchases cost 50/75/100/125 Treats for Common/Uncommon/Rare/Legendary pets. Suggested tier costs are 0/10/25/50/100 Treats. The last two tiers belong to the future roster.

Pet Warden is a later exception. Unlock five pets, raise three to tier 5, finish **Gather the Lost Companions** and then beat a boss on Hard. Its mastery ranks 1, 5 and 10 allow two, three and five pets.

## Returning to the hub

- **Pigment** funds restoration, unlocks and the [Wonder Box](items.md#wonder-box). Sample restoration costs are 50, 100, 150, 250 and 500 for the page, events, quest, Hard mode and boss collectible. Example pickup-radius rank costs are 25, 50, 100, 200 and 400. Prices need playtesting.
- **Treats** fund pet tiers and fallback purchases. **Stickers** are album discoveries with lore, cosmetics and milestones.
- Save a versioned profile with balances, restoration, unlocked chapters and gear, mastery, pet tiers and quests, permanent ranks, discovered evolutions, album entries, settings, records and mode milestones. Apply each run result once. Keep the current hand, cooldowns, XP and pooled actors out of the profile.
- Future spreads, in chapter order, are Moonlit Watercolor Pond, Ribbon Road, Buttonwood Forest, Pop-Up Kingdom, Torn Margin and The Blank Page. Prove the solo chapter before tackling co-op.

## Readability and sound

Use a lit 3D paper diorama with angled perspective and cohesive top-down pixel sprites or cards. Keep the warm ink-and-paper look clear of school props and dense parchment textures.

The external `../assets` library has Kenney's Tiny Dungeon and Tiny Town for early art tests, Input Prompts for controls and RPG Audio for cues. Check each pack's license before importing selected files. Record creator, source URL, license, allowed use, cost and required credit with them. Keep the library out of the game tree.

- **HUD** — kills top left, clock top center, one event or boss banner top right. Show event percentage above count and timer, or boss HP percentage. Keep HP and dash prominent, XP full-width along the bottom, level and Dog bottom left and both five-slot gear rows visible.
- **Draft** — show icon, name, category, current and next level, effect, rarity, slot use, catalysts and compatibility. Give keyboard and gamepad a visible initial focus. Teach collection on the first mote and the dash payoff when it unlocks.
- **Combat** — player danger and telegraphs outrank marks and numbers. Pair color with shape. Use gold for Waxlight, rose for Bloom, amber for Dreamsap, blue for Moonlight and violet-black for Blankness. Offer reduced motion, high contrast and scalable damage numbers with full, reduced, boss/crit and off modes.
- **Audio** — distinguish wax swishes, sticker peels, wet blooms, sap snaps, cleansing bells and muffled Blankness. Protect hurt, dash, objective and boss cues from repeated hits. Layer music for combat, events and boss pressure with short evolution and outcome stings.
