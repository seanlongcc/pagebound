extends SceneTree

const MAIN := preload("res://Main.tscn")

var _failures: Array[String] = []


func _initialize() -> void:
	var main := MAIN.instantiate()
	var handoffs: Array = []
	main.get_node("GameBootstrap").shell_ready.connect(func(refs): handoffs.append(refs))
	get_root().add_child(main)
	await process_frame
	_check(handoffs.size() == 1, "bootstrap must hand off the shell once")
	if handoffs.size() == 1:
		await _check_restarts(handoffs[0])
	_check(handoffs.size() == 1, "restarts must reuse the original shell")
	main.queue_free()
	await process_frame
	await _check_unvalidated_boot()
	if _failures.is_empty():
		print("run lifecycle smoke check passed")
		quit(0)
	else:
		push_error("run lifecycle smoke check failed:\n- " + "\n- ".join(_failures))
		quit(1)


func _check_unvalidated_boot() -> void:
	var main := MAIN.instantiate()
	main.get_node("GameBootstrap").boot_validation_enabled = false
	get_root().add_child(main)
	await process_frame
	var runtime := main.get_node("RunRoot/FirstPlayableRuntime")
	_check(runtime.event_bus() != null, "disabling validation must still allow runtime startup")
	main.queue_free()
	await process_frame


func _check_restarts(shell) -> void:
	var runtime: Node = shell.run_root.get_node("FirstPlayableRuntime")
	var bus: Node = runtime.event_bus()
	var pool: Node = shell.run_root.get_node("XpPickupPool")
	_check(runtime.player() == null, "start menu must not spawn a player")
	runtime.debug_start_run()
	var last_well := Vector3.ZERO
	for attempt in 3:
		_check(shell.players.get_child_count() == 1, "each run must have one player")
		_check(shell.pets.get_child_count() == 1, "each run must have one pet")
		_check(shell.projectiles.has_node("WeaponManager"), "each run needs a weapon manager")
		_check(runtime.event_bus() == bus, "event bus must survive retries")
		_check(shell.run_root.get_node("XpPickupPool") == pool, "pickup pool must survive retries")
		await _check_single_pickup(runtime)
		last_well = _check_event_origin(shell.run_root, runtime, last_well)
		await _restart(shell, runtime, attempt == 1)
	await _check_fresh_draft(runtime)


func _restart(shell, runtime: Node, via_menu: bool) -> void:
	var old_player: Node = runtime.player()
	var old_pet: Node = shell.pets.get_node("Dog")
	var old_weapons: Node = shell.projectiles.get_node("WeaponManager")
	await _collect_for_draft(runtime, 100)
	_check(runtime.debug_run_level() == 3, "the interrupted run needs two drafts")
	if via_menu:
		runtime.debug_return_to_main_menu()
		_check(runtime.player() == null and not shell.hud.visible, "menu must clear the run")
		_check(not runtime.debug_draft_is_open(), "menu must dismiss the current draft")
		runtime.debug_start_run()
	else:
		runtime.debug_retry_run()
	_check(not runtime.debug_draft_is_open() and not paused, "old drafts must not intercept controls")
	_check(runtime.debug_draft_choice_count() == 0, "new runs must not inherit choices")
	_check(runtime.debug_xp_total() == 0, "new runs start without XP")
	_check(runtime.player() != old_player, "new runs need a new player")
	await process_frame
	for actor in [old_player, old_pet, old_weapons]:
		_check(not is_instance_valid(actor), "previous actors must be released")


func _collect_for_draft(runtime: Node, amount: int) -> void:
	runtime.debug_spawn_xp_pickup(runtime.player().global_position, amount)
	for frame in 3:
		await physics_frame
	_check(runtime.debug_draft_is_open() and paused, "level up must open a draft and pause")


func _check_fresh_draft(runtime: Node) -> void:
	await _collect_for_draft(runtime, 25)
	runtime.debug_accept_focused_draft_choice()
	_check(not runtime.debug_draft_is_open() and not paused, "only the new level can grant a choice")
	paused = false


func _check_event_origin(run_root: Node, runtime: Node, last_well: Vector3) -> Vector3:
	# Present the same candidate sites, now standing where the last Well spawned.
	run_root.get_node("PageEventController")._rng.seed = 42
	runtime.player().global_position = Vector3(last_well.x, 0.0, last_well.z)
	runtime.debug_force_run_time(60.0)
	var event: Dictionary = runtime.debug_page_event_state()
	var well: Vector3 = event.get("world_position", Vector3.ZERO)
	_check(event.get("active", false), "each run must start its own Well")
	_check(well.distance_to(last_well) > event.get("radius", 0.0), "Well must avoid the current player on retry")
	return well


func _check_single_pickup(runtime: Node) -> void:
	runtime.debug_spawn_xp_pickup(runtime.player().global_position, 5)
	for frame in 3:
		await physics_frame
	_check(runtime.debug_xp_total() == 5, "pickup must credit exactly once after restart")


func _check(condition: bool, message: String) -> void:
	if not condition:
		_failures.append(message)
