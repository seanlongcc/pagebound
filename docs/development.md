# Working on the game

Use **Godot 4.6.2** with GDScript. Open [project.godot](../project.godot) and run the main scene, or use the commands below from the repo root. On Windows, use the console executable to see errors and exit codes. The [Godot AI add-on](../addons/godot_ai/README.md) is for editor integration. Headless checks run without a live editor or MCP server.

## Find the moving parts

[Main.tscn](../Main.tscn) owns the node tree. [GameBootstrap](../src/shell/game_bootstrap.gd) validates it and keeps the [scene references](../src/shell/shell_refs.gd) in `boot_refs`. [FirstPlayableRuntime](../src/runtime/first_playable_runtime.gd) connects services once. [RunParty](../src/runtime/run_party.gd) recreates the player and Dog and retargets the camera for each run. The HUD and modals live under `UI`.

| Change | Look here first | Smoke check prefix |
| --- | --- | --- |
| Start, retry, pause | [Menu](../src/runtime/run_menu_controller.gd), [starter selection](../src/runtime/starter_weapon_selection.gd) | `run_lifecycle`, `starter_weapon_select`, `pause_menu`, `player_death_flow` |
| Movement and view | [Bindings](../src/input/input_actions.gd), [player](../src/player/player_controller.gd), [camera setup](../src/runtime/first_playable_camera_controller.gd) | `player_movement`, `camera_readability`, `page_bounds` |
| Balance or new data | [Resources](../data/), [content factory](../src/data/prototype_content_factory.gd), [schemas](../src/data/schema_registry.gd) | `schema`, `weapon_base_stats`, `prototype_weapon_pool_gdd_guard` |
| Spawns and queries | [Director](../src/runtime/run_director.gd), [registry](../src/runtime/active_enemy_registry.gd), [enemy pool](../src/enemies/enemy_pool.gd) | `director_time_bands`, `active_enemy_registry`, `enemy_pool` |
| Attacks and marks | [Weapon manager](../src/weapons/auto_weapon_manager.gd), [Star network](../src/weapons/star_sticker_network.gd), [Pagecraft](../src/pagecraft/pagecraft_manager.gd) | `star_sticker_loop`, `waxlight_l10_duration`, `pagecraft` |
| Damage and feedback | [Damage model](../src/combat/damage_model.gd), [event bus](../src/events/runtime_event_bus.gd), [numbers](../src/feedback/damage_number_manager.gd) | `damage_model`, `damage_numbers` |
| XP and fetches | [Mote pool](../src/pickups/xp_pickup_pool.gd), [Dog](../src/runtime/dog_support_pet.gd), [level tracker](../src/runtime/run_level_tracker.gd) | `xp_pickup_pool`, `dog_support_pet`, `run_level` |
| Card selection and effects | [Picker](../src/runtime/draft_choice_picker.gd), [upgrade pool](../src/runtime/weapon_upgrade_pool.gd), [run stats](../src/runtime/run_upgrade_state.gd) | `draft_rarity_weights`, `upgrade_effects`, `overflow_crumb` |
| Events and encounters | [Color Well](../src/runtime/page_event_controller.gd), [Echo](../src/runtime/crownless_echo_controller.gd) | `color_well_page_event`, `crownless_echo` |
| Presentation | [HUD](../src/runtime/first_playable_run_ui.gd), [control references](../src/runtime/run_hud_controls.gd), [draft UI](../src/runtime/run_draft_controller.gd) | `hud_counters`, `first_playable_run_ui`, `draft_layout_scaling` |

## Change a rule once

- Start with the relevant [game rule](game.md) or catalog entry. Existing `.tres` files contain the live base values. Check the factory fallback as well. A passing fallback can hide a broken resource path. Keep temporary levels, bonuses and timers off shared resources.
- Route hits through `DamageModel.apply_damage()`. Health changes once, then the bus emits `damage_resolved` and, on a kill, `entity_died`. Use the event's world position for drops and objectives. A pooled node can represent another enemy by the next frame.
- Death drops XP. Collection credits it. The tracker carries surplus into the next level. Drafts pause play and queue additional level gains. Check the resulting stats after selection and after retry.
- Use `debug_presented_count()` to check damage feedback. The pool preallocates 16 labels before the first hit. Check `debug_active_count()` for stale numbers on retry.
- The HUD binds its controls on setup. Health and progress update during play. Refresh equipment when the run starts or the build changes. Keep diagnostic counts in the [profiler](../src/runtime/performance_profile_snapshot.gd).
- Keep the runtime focused on wiring. Put a new rule in the owning script above. If a node moves, check shell validation, scene paths and tests together.

## Run checks

Import once on a fresh checkout. Replace `godot` with the path to your executable if needed.

```sh
godot --headless --path . --import
godot --headless --path . --script res://tests/smoke/first_playable_smoke_check.gd
```

For the whole suite in PowerShell, set `GODOT_EXE` to the console executable or put `godot` on PATH.

```powershell
$engine = if ($env:GODOT_EXE) { $env:GODOT_EXE } else { "godot" }
$checks = Get-ChildItem tests/smoke, tests/performance -File -Filter "*.gd"
foreach ($check in $checks) {
    & $engine --headless --path . --script $check.FullName
    if ($LASTEXITCODE -ne 0) { throw "Failed $($check.Name)" }
}
```

For a manual smoke test, try both starters, level one to 5, dash, collect XP, pause, resolve the Well, fight the Echo, die and retry. Watch for stale marks, event banners, camera targets and duplicate rewards.

## Performance

```sh
godot --headless --path . --script res://tests/performance/end_game_profile_check.gd -- --scenario=baseline --run-time=1620
```

Compare `PROFILE_SUMMARY` and `PROFILE_JSON` with the same warmup, kill and sample counts. Try `no_shadows`, `no_damage_numbers`, `no_pickups`, `no_vfx_pagecraft`, `low_enemy_cap` or `minimal_presentation` to isolate costs. Set `--output=user://profile.json` after the separator to save the report.

- Forcing 27:00 resets spawn credit. Check actual enemies and kills before interpreting results. Increase `--warmup-frames` and compare the initial and final pool counts.
- Current caps are 350 director enemies, 350 XP pickups (merge within 1 m) and 500 damage numbers. Level 10 Star segments and connected Waxlight ticks each drain up to four jobs per physics frame. Keep direct hits and level 5 feedback immediate.
- Headless timings include waits between frames. Measure rendering separately at 1080p with 300+ active enemies. Aim for 60 FPS on desktop. Keep hazards visible when reducing cosmetic effects.

## Work tracking

Use the [Beads work queue](../.beads/README.md) to find ready tasks, inspect blockers and record results.
