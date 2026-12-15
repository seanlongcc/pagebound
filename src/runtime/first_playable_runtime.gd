class_name FirstPlayableRuntime
extends Node

const Shell := preload("res://src/shell/shell_refs.gd")
const InputActionsScript := preload("res://src/input/input_actions.gd")
const DamageModelScript := preload("res://src/combat/damage_model.gd")
const DamageNumberManagerScript := preload("res://src/feedback/damage_number_manager.gd")
const PagecraftManagerScript := preload("res://src/pagecraft/pagecraft_manager.gd")
const AutoWeaponManagerScript := preload("res://src/weapons/auto_weapon_manager.gd")
const FirstPlayablePageEventOrchestratorScript := preload("res://src/runtime/first_playable_page_event_orchestrator.gd")
const FirstPlayableRunUiScript := preload("res://src/runtime/first_playable_run_ui.gd")
const ActiveEnemyRegistryScript := preload("res://src/runtime/active_enemy_registry.gd")
const CrownlessEchoControllerScript := preload("res://src/runtime/crownless_echo_controller.gd")
const RunDirectorScript := preload("res://src/runtime/run_director.gd")
const RunDraftControllerScript := preload("res://src/runtime/run_draft_controller.gd")
const RunLevelTrackerScript := preload("res://src/runtime/run_level_tracker.gd")
const RunMenuControllerScript := preload("res://src/runtime/run_menu_controller.gd")
const RunPartyScript := preload("res://src/runtime/run_party.gd")
const RunPauseSummaryBuilderScript := preload("res://src/runtime/run_pause_summary_builder.gd")
const RunUpgradeStateScript := preload("res://src/runtime/run_upgrade_state.gd")
const StarterWeaponSelectionScript := preload("res://src/runtime/starter_weapon_selection.gd")
const XpPickupPoolScript := preload("res://src/pickups/xp_pickup_pool.gd")
const PrototypeContentFactoryScript := preload("res://src/data/prototype_content_factory.gd")
const RuntimeEventBusScript := preload("res://src/events/runtime_event_bus.gd")
const PAGE_HALF_EXTENTS := Vector2(32.0, 20.0)

@export var enable_first_playable_loop := true

var _shell: Shell
var _party := RunPartyScript.new()
var _content_factory := PrototypeContentFactoryScript.new()
var _damage_model := DamageModelScript.new()
var _level_tracker := RunLevelTrackerScript.new()
var _page_event_orchestrator := FirstPlayablePageEventOrchestratorScript.new()
var _boss_controller := CrownlessEchoControllerScript.new()
var _run_ui := FirstPlayableRunUiScript.new()
var _upgrade_state := RunUpgradeStateScript.new()
var _starter_weapon_selection := StarterWeaponSelectionScript.new()
var _event_bus: RuntimeEventBusScript
var _registry: ActiveEnemyRegistryScript
var _xp_pool: XpPickupPoolScript
var _damage_numbers: DamageNumberManagerScript
var _pagecraft: PagecraftManagerScript
var _director: RunDirectorScript
var _weapons: AutoWeaponManagerScript
var _draft_controller: RunDraftControllerScript
var _menu_controller: RunMenuControllerScript
var _contact_damage_cooldown_remaining := 0.0
var _run_started := false
var _run_ended := false
var _enemies_defeated := 0
var _dog_feedback_text := "Dog"
var _dog_feedback_remaining := 0.0


func _ready() -> void:
	if enable_first_playable_loop:
		call_deferred("_initialize_first_playable_loop")


func _physics_process(delta: float) -> void:
	if not enable_first_playable_loop or not _run_started or _run_ended:
		return
	_tick_contact_damage(delta)
	_tick_dog_feedback(delta)
	_party.ranges.update()
	_tick_encounters(_director.debug_run_time(), delta)
	_update_hud()


func _tick_encounters(seconds: float, delta: float) -> void:
	_page_event_orchestrator.tick(seconds, delta, _director)
	_boss_controller.tick(seconds, _page_event_orchestrator.is_active())


func _initialize_first_playable_loop() -> void:
	_shell = get_node("../../GameBootstrap").boot_refs
	if _shell == null:
		return
	InputActionsScript.new().ensure_default_actions()
	_upgrade_state.configure(_content_factory)
	_bind_services()
	_run_ui.ensure_hud(_shell.hud)
	_run_ui.set_hud_visible(false)
	_bind_menus()
	_page_event_orchestrator.ensure(_shell.run_root, _shell.hud, null, PAGE_HALF_EXTENTS)
	_page_event_orchestrator.event_completed.connect(_on_page_event_completed)
	_menu_controller.show_start_menu()


## These scene-owned services and their signal connections survive retries.
func _bind_services() -> void:
	_event_bus = _mount(_shell.run_root, "RuntimeEventBus", RuntimeEventBusScript)
	_damage_model.configure(_event_bus)
	_event_bus.entity_died.connect(_on_entity_died)
	_event_bus.draft_choice_selected.connect(_on_draft_choice_selected)
	_level_tracker.configure(_event_bus)
	_registry = _mount(_shell.run_root, "ActiveEnemyRegistry", ActiveEnemyRegistryScript)
	_registry.configure(_shell.enemies)
	_xp_pool = _mount(_shell.run_root, "XpPickupPool", XpPickupPoolScript)
	_xp_pool.configure(_shell.pickups, null)
	_xp_pool.collected.connect(_on_xp_pickup_collected)
	_damage_numbers = _mount(_shell.damage_numbers, "DamageNumberManager", DamageNumberManagerScript)
	_damage_numbers.configure(_event_bus, _shell.damage_numbers)
	_pagecraft = _mount(_shell.pagecraft, "PagecraftManager", PagecraftManagerScript)
	_pagecraft.configure(_event_bus, _shell.pagecraft, _damage_model, _shell.enemies, _upgrade_state)


func _bind_menus() -> void:
	_draft_controller = _mount(_shell.run_root, "RunDraftController", RunDraftControllerScript)
	_draft_controller.configure(_event_bus, _shell.modal_layer, _shell.level_up_screen, _upgrade_state, _shell.hud)
	_menu_controller = _mount(_shell.run_root, "RunMenuController", RunMenuControllerScript)
	_menu_controller.configure(_shell.modal_layer)
	_menu_controller.start_requested.connect(_show_starter_weapon_select)
	_menu_controller.starter_weapon_selected.connect(_start_run_with_starter_weapon)
	_menu_controller.retry_requested.connect(_show_starter_weapon_select)
	_menu_controller.main_menu_requested.connect(_return_to_main_menu)
	_menu_controller.pause_requested.connect(_show_pause_menu)
	_menu_controller.resume_requested.connect(_resume_from_pause)


func _mount(parent: Node, node_name: String, script: GDScript) -> Node:
	var child := parent.get_node_or_null(node_name)
	if child == null:
		child = script.new()
		child.name = node_name
		parent.add_child(child)
	return child


func _start_run() -> void:
	_prepare_clean_run_state()
	_run_started = true
	_run_ended = false
	_enemies_defeated = 0
	get_tree().paused = false
	_party.spawn(_shell, PAGE_HALF_EXTENTS)
	_party.player.dash_path_sampled.connect(_on_player_dash_path_sampled)
	_party.dog.pickup_assisted.connect(_on_dog_pickup_assisted)
	_xp_pool.configure(_shell.pickups, player())
	_start_combat()
	_run_ui.update_loadout(_loadout_context())
	_run_ui.set_hud_visible(true)
	_menu_controller.hide_all()
	_update_hud()


func _start_combat() -> void:
	_page_event_orchestrator.ensure(_shell.run_root, _shell.hud, player(), PAGE_HALF_EXTENTS)
	_boss_controller.configure(_shell.enemies, player(), _damage_model, PAGE_HALF_EXTENTS)
	_director = _mount(_shell.run_root, "RunDirector", RunDirectorScript)
	_director.configure(_shell.enemies, player(), _content_factory, PAGE_HALF_EXTENTS)
	_weapons = _mount(_shell.projectiles, "WeaponManager", AutoWeaponManagerScript)
	_weapons.configure(player(), _shell.enemies, _damage_model, _starter_weapon_data(), _pagecraft, _upgrade_state, _content_factory)
	_director.start()


func _show_starter_weapon_select() -> void:
	_menu_controller.show_starter_weapon_select(_starter_weapon_selection.starter_weapon_options(_content_factory))


func _start_run_with_starter_weapon(weapon_id: StringName) -> void:
	if _upgrade_state.set_starter_weapon(weapon_id):
		_start_run()


func _starter_weapon_data() -> Resource:
	return _starter_weapon_selection.starter_weapon_data(_content_factory, _upgrade_state)


## Returns the current player instance if one exists.
func player() -> CharacterBody3D:
	return _party.player


## Returns the scene-owned runtime event bus.
func event_bus() -> Node:
	return _event_bus


## Returns the injected damage model service.
func damage_model():
	return _damage_model


## Returns first-playable XP total for smoke/debug checks.
func debug_xp_total() -> int:
	return _level_tracker.total_xp()


## Returns true only while gameplay systems are running.
func debug_run_started() -> bool:
	return _run_started


## Starts the run from start menu for smoke/debug checks.
func debug_start_run() -> void:
	_start_run()


## Retries the run from death/victory menus for smoke/debug checks.
func debug_retry_run() -> void:
	_start_run()


## Returns to idle start menu for smoke/debug checks.
func debug_return_to_main_menu() -> void:
	_return_to_main_menu()


## Returns first-playable run level for smoke/debug checks.
func debug_run_level() -> int:
	return _level_tracker.run_level()


## Returns XP progress within current run level.
func debug_current_level_xp() -> int:
	return _level_tracker.current_level_xp()


## Returns XP needed for the next run level.
func debug_xp_threshold() -> int:
	return _level_tracker.xp_threshold_for_next_level()


## Returns count of emitted level-ups for smoke/debug checks.
func debug_level_up_count() -> int:
	return _level_tracker.level_up_count()


## Spawns a Color Mote for smoke checks.
func debug_spawn_xp_pickup(world_position: Vector3, amount: int) -> void:
	_spawn_xp_pickup(world_position, amount)


## Returns XP pickup pool stats for smoke/debug checks.
func debug_xp_pickup_pool_stats() -> Dictionary:
	var pool := _xp_pool
	if pool == null:
		return {}
	return {
		"active": pool.debug_active_count(),
		"inactive": pool.debug_inactive_count(),
		"total": pool.debug_total_count(),
		"hard_cap": pool.debug_hard_cap(),
		"spawned": pool.debug_spawned_count(),
		"reused": pool.debug_reused_count(),
		"returned": pool.debug_returned_count(),
		"merged": pool.debug_merged_count(),
		"dropped": pool.debug_dropped_count(),
	}


## Returns true after player death/victory ends the run.
func debug_run_ended() -> bool:
	return _run_ended


## Returns true while prototype draft UI is open.
func debug_draft_is_open() -> bool:
	return _draft_controller != null and _draft_controller.is_draft_open()


## Returns current prototype draft choice count.
func debug_draft_choice_count() -> int:
	return _draft_controller.debug_choice_count() if _draft_controller != null else 0


## Returns visible draft choice ID at index for smoke checks.
func debug_draft_choice_id_at(choice_index: int) -> StringName:
	return _draft_controller.debug_choice_id_at(choice_index) if _draft_controller != null else &""


## Accepts the focused/default draft choice for smoke checks.
func debug_accept_focused_draft_choice() -> void:
	if _draft_controller != null:
		_draft_controller.accept_focused_choice()


## Focuses a draft choice for smoke checks.
func debug_focus_draft_choice_index(choice_index: int) -> void:
	if _draft_controller != null:
		_draft_controller.focus_choice_index(choice_index)


## Focuses a visible draft choice by ID for smoke checks.
func debug_focus_draft_choice_id(choice_id: StringName) -> void:
	if _draft_controller != null:
		_draft_controller.focus_choice_id(choice_id)


## Returns last selected draft choice ID for smoke checks.
func debug_selected_draft_choice_id() -> StringName:
	return _draft_controller.debug_selected_choice_id() if _draft_controller != null else &""


## Applies a prototype upgrade choice for smoke/debug checks.
func debug_apply_upgrade_choice(choice_id: StringName) -> void:
	_apply_upgrade_choice(choice_id)


## Applies a specific rolled weapon upgrade stat for smoke/debug checks.
func debug_apply_weapon_upgrade_stat(weapon_id: StringName, stat_id: StringName) -> void:
	var choice_id: StringName = _upgrade_state.debug_weapon_upgrade_choice_id(weapon_id, stat_id)
	if choice_id != &"":
		_apply_upgrade_choice(choice_id)


## Returns current Waxlight damage bonus.
func debug_waxlight_damage_bonus() -> float:
	return _upgrade_state.waxlight_damage_bonus()


## Returns current Waxlight cooldown multiplier.
func debug_waxlight_cooldown_multiplier() -> float:
	return _upgrade_state.waxlight_cooldown_multiplier()


## Returns first-playable player health for smoke/debug checks.
func debug_player_health() -> float:
	return _party.health.current_health if _party.health != null else 0.0


## Returns first-playable player max health for smoke/debug checks.
func debug_player_max_health() -> float:
	return _party.health.max_health if _party.health != null else 0.0


## Returns currently owned weapon IDs for smoke/debug checks.
func debug_owned_weapon_ids() -> Array[StringName]:
	return _upgrade_state.owned_weapon_ids()


## Returns current weapon level for smoke/debug checks.
func debug_weapon_level(weapon_id: StringName) -> int:
	return _upgrade_state.weapon_level(weapon_id)


## Returns currently owned passive IDs for smoke/debug checks.
func debug_owned_passive_ids() -> Array[StringName]:
	return _upgrade_state.owned_passive_ids()


## Returns enemy defeat count for summary smoke checks.
func debug_enemies_defeated() -> int:
	return _enemies_defeated


## Kills the player through normal damage flow for smoke checks.
func debug_kill_player() -> void:
	var health := _party.health
	if health != null:
		_damage_model.apply_damage(health, &"debug_kill", 99999.0, [&"debug"])


## Forces director run time and timeline checks for smoke tests.
func debug_force_run_time(seconds: float) -> void:
	if _director != null:
		_director.debug_force_run_time(seconds)
	_tick_encounters(seconds, 0.0)
	_update_hud()


## Returns active or resolved Page Event ID for smoke checks.
func debug_active_page_event_id() -> StringName:
	return _page_event_orchestrator.active_event_id()


## Returns structured Color Well state for smoke/debug checks.
func debug_page_event_state() -> Dictionary:
	return _page_event_orchestrator.debug_state()


## Adds a debug enemy-death position to the active Color Well objective.
func debug_add_page_event_kill(death_position: Vector3) -> void:
	_page_event_orchestrator.add_kill_progress(death_position)
	_update_hud()


## Advances only the active Page Event timer for smoke checks.
func debug_advance_page_event(delta: float) -> void:
	_page_event_orchestrator.advance_time(delta)
	_boss_controller.tick(_run_time_seconds(), _page_event_orchestrator.is_active())
	_update_hud()


## Returns Crownless Echo state for smoke/debug checks.
func debug_boss_state() -> Dictionary:
	return _boss_controller.state()


## Applies direct debug damage to Crownless Echo.
func debug_damage_boss(amount: float) -> void:
	_boss_controller.damage_boss(amount)
	_update_hud()


## Returns Dog assist aura radius for smoke/debug checks.
func debug_dog_aura_radius() -> float:
	return _party.dog.aura_radius() if _party.dog != null else 0.0


## Returns Dog fetch acquisition range for smoke/debug checks.
func debug_dog_fetch_range() -> float:
	return _party.dog.fetch_range() if _party.dog != null else 0.0


## Toggles Escape pause menu for smoke/debug checks.
func debug_toggle_pause_menu() -> void:
	if _pause_menu_visible():
		_resume_from_pause()
	else:
		_show_pause_menu()


## Sets Dog support tier for smoke/debug checks.
func debug_set_dog_tier(tier: int) -> void:
	if _party.dog != null:
		_party.dog.set_tier(tier)
	_party.ranges.update()
	_update_hud()


## Returns whether Dog accepts a pickup type at its current tier.
func debug_dog_accepts_pickup_type(pickup_type: StringName) -> bool:
	return _party.dog != null and _party.dog.accepts_pickup_type(pickup_type)


## Returns current Dog HUD feedback text.
func debug_dog_feedback_text() -> String:
	return _dog_feedback_text


## Shows or hides developer-only XP pickup/fetch range circles.
func debug_set_xp_range_circles_visible(visible: bool) -> void:
	_party.ranges.set_visible_enabled(visible)


## Returns visible developer-only XP pickup/fetch range circles.
func debug_xp_range_circle_count() -> int:
	return _party.ranges.circle_count()


func _on_player_dash_path_sampled(start_position: Vector3, end_position: Vector3) -> void:
	_pagecraft.activate_path(start_position, end_position)
	_weapons.trigger_dash_payoffs(start_position, end_position)


func _on_entity_died(event: Dictionary) -> void:
	var target = event.get("target", null)
	if not target is Node:
		return
	var owner := (target as Node).get_parent()
	if owner == player():
		_end_run_from_player_death(event)
		return
	var reward := 0
	if owner != null and "reward_xp" in owner:
		reward = owner.reward_xp
	if _director == null or not _director.return_enemy(owner):
		_show_enemy_death(owner)
	_enemies_defeated += 1
	_page_event_orchestrator.add_kill_progress(_event_position(event))
	if reward <= 0:
		return
	_spawn_xp_pickup(_event_position(event), reward)
	_update_hud()


func _on_xp_pickup_collected(_pickup: Node, amount: int) -> void:
	if not _run_started or _run_ended:
		return
	_level_tracker.add_xp(amount, &"color_mote")
	_update_hud()


func _on_dog_pickup_assisted(amount: int, pickup_type: StringName, _world_position: Vector3) -> void:
	if pickup_type == &"color_mote":
		_dog_feedback_text = "Dog fetch +%d XP" % amount
	else:
		_dog_feedback_text = "Dog fetch"
	_dog_feedback_remaining = 3.0
	_update_hud()


func _on_page_event_completed(event: Dictionary) -> void:
	_draft_controller.open_page_event_reward(event)
	_update_hud()


func _on_draft_choice_selected(event: Dictionary) -> void:
	_apply_upgrade_choice(event.get("choice_id", &""))


func _apply_upgrade_choice(choice_id: StringName) -> void:
	if not _run_started or _run_ended:
		return
	var upgrade_event := _upgrade_state.apply_choice(choice_id)
	if upgrade_event.is_empty():
		return
	_apply_player_upgrade_effects(upgrade_event)
	_refresh_weapon_runtime_modifiers()
	_run_ui.update_loadout(_loadout_context())
	_event_bus.emit_upgrade_applied(upgrade_event)
	_update_hud()


func _tick_contact_damage(delta: float) -> void:
	_contact_damage_cooldown_remaining = maxf(0.0, _contact_damage_cooldown_remaining - delta)
	if _contact_damage_cooldown_remaining > 0.0 or not _party.health.is_alive():
		return
	for enemy in _registry.active_enemies():
		if not _touching_player(enemy):
			continue
		_damage_model.apply_damage(_party.health, enemy.name, enemy.contact_damage, [&"contact"])
		_contact_damage_cooldown_remaining = 0.7
		_update_hud()
		return


func _touching_player(enemy: Node3D) -> bool:
	if not enemy.visible or not "contact_damage" in enemy:
		return false
	var health := enemy.get_node_or_null("HealthComponent")
	if health == null or not health.has_method("is_alive") or not health.is_alive():
		return false
	return player().global_position.distance_to(enemy.global_position) <= 0.85


func _tick_dog_feedback(delta: float) -> void:
	if _dog_feedback_remaining <= 0.0:
		return
	_dog_feedback_remaining = maxf(0.0, _dog_feedback_remaining - delta)
	if _dog_feedback_remaining <= 0.0:
		_dog_feedback_text = "Dog"
		_update_hud()


func _update_hud() -> void:
	_sync_player_health_ratio()
	_run_ui.update_status(_run_ui_context())


func _run_ui_context() -> Dictionary:
	return {
		"player_health": debug_player_health(),
		"player_max_health": debug_player_max_health(),
		"run_level": debug_run_level(),
		"current_level_xp": debug_current_level_xp(),
		"xp_threshold": debug_xp_threshold(),
		"run_time_seconds": _run_time_seconds(),
		"page_event_state": _page_event_orchestrator.debug_state(),
		"boss_state": _boss_controller.state(),
		"dog_feedback_text": _dog_feedback_text,
		"dog_tier": _party.dog.tier if _party.dog != null else 1,
		"dash_recharge_percent": roundi(_party.player.dash_recharge_percent()) if _party.player != null else 100,
		"xp_total": debug_xp_total(),
		"enemies_defeated": _enemies_defeated,
	}


func _loadout_context() -> Dictionary:
	return {
		"weapon_ids": debug_owned_weapon_ids(),
		"passive_ids": debug_owned_passive_ids(),
		"weapon_levels": _upgrade_state.weapon_levels(),
		"passive_levels": _upgrade_state.passive_levels(),
	}


func _show_enemy_death(owner: Node) -> void:
	if owner == null:
		return
	owner.visible = false
	owner.set_physics_process(false)
	var collision := owner.get_node_or_null("CollisionShape3D") as CollisionShape3D
	if collision != null:
		collision.disabled = true


func _spawn_xp_pickup(world_position: Vector3, amount: int) -> void:
	if _run_started and not _run_ended:
		_xp_pool.spawn_pickup(world_position, amount)


func _apply_player_upgrade_effects(upgrade_event: Dictionary) -> void:
	var max_health_delta := float(upgrade_event.get("player_max_health_delta", 0.0))
	if max_health_delta != 0.0:
		_party.health.add_max_health(max_health_delta, true)


func _refresh_weapon_runtime_modifiers() -> void:
	_sync_player_health_ratio()
	_weapons.refresh_runtime_modifiers()


func _sync_player_health_ratio() -> void:
	var health := _party.health
	if health == null:
		_upgrade_state.set_player_health_ratio(1.0)
		return
	_upgrade_state.set_player_health_ratio(health.current_health / maxf(1.0, health.max_health))


func _show_pause_menu() -> void:
	if not _run_started or _run_ended or debug_draft_is_open():
		return
	_menu_controller.show_pause(_pause_summary_lines())
	get_tree().paused = true


func _resume_from_pause() -> void:
	_menu_controller.hide_all()
	if _run_started and not _run_ended:
		get_tree().paused = false


func _pause_menu_visible() -> bool:
	return _menu_controller != null and _menu_controller.pause_screen_visible()


func _pause_summary_lines() -> Array[String]:
	var context := _run_ui_context()
	context.merge(_loadout_context())
	context["weapon_applied_upgrades"] = _upgrade_state.weapon_applied_upgrades()
	context["run_ui"] = _run_ui
	context["content_factory"] = _content_factory
	return RunPauseSummaryBuilderScript.lines(context)


func _end_run_from_player_death(event: Dictionary) -> void:
	if _run_ended:
		return
	_run_ended = true
	_run_started = false
	_draft_controller.force_close(true)
	_director.stop()
	_menu_controller.show_death_menu()
	_event_bus.emit_run_ended({
		"reason": &"player_died",
		"world_position": _event_position(event),
	})
	get_tree().paused = true


func _prepare_clean_run_state() -> void:
	_draft_controller.force_close(true)
	_party.reset(_shell)
	_clear_children(_shell.enemies)
	_registry.clear()
	_clear_children(_shell.pickups)
	_xp_pool.clear()
	_damage_numbers.clear_active()
	_clear_children(_shell.projectiles)
	_weapons = null
	_pagecraft.debug_clear_marks()
	_contact_damage_cooldown_remaining = 0.0
	_level_tracker.reset()
	_upgrade_state.reset()
	_boss_controller.reset()
	_dog_feedback_text = "Dog"
	_dog_feedback_remaining = 0.0
	_page_event_orchestrator.reset()
	if _director != null:
		_director.reset()


func _clear_children(root: Node) -> void:
	for child in root.get_children():
		root.remove_child(child)
		child.queue_free()


func _return_to_main_menu() -> void:
	_run_started = false
	_run_ended = false
	get_tree().paused = false
	if _director != null:
		_director.stop()
	_prepare_clean_run_state()
	_run_ui.set_hud_visible(false)
	_menu_controller.show_start_menu()


func _event_position(event: Dictionary) -> Vector3:
	return event.get("world_position", Vector3.ZERO)


func _run_time_seconds() -> float:
	return _director.debug_run_time() if _director != null else 0.0
