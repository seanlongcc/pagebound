extends SceneTree

const MAIN_SCENE := "res://Main.tscn"


func _initialize() -> void:
	var failures: Array[String] = []
	var root := _load_main(failures)
	if root == null:
		_finish(failures)
		return

	await process_frame
	await physics_frame
	var runtime := root.get_node("RunRoot/FirstPlayableRuntime")
	runtime.debug_start_run()
	await process_frame
	await physics_frame

	var hud := root.get_node_or_null("UI/HUD")
	var player := root.get_node_or_null("RunRoot/Actors/Players/Player") as Node3D
	_assert_true(hud != null and hud.visible, "HUD must be visible", failures)
	_assert_true(hud.find_child("FirstPlayableHudLabel", true, false) == null, "legacy debug HUD label must be removed", failures)
	var initial_text := _visible_text(hud)
	_assert_true(initial_text.contains("HP") and initial_text.contains("1000/1000"), "HUD must show HP clearly", failures)
	_assert_true(initial_text.contains("XP"), "HUD must show XP", failures)
	_assert_true(initial_text.contains("Level"), "HUD must show level badge", failures)
	_assert_true(initial_text.contains("Kills 0"), "HUD must show top-left kill counter", failures)
	_assert_true(initial_text.contains("Dog"), "HUD must show Dog pet badge", failures)
	_assert_true(not initial_text.contains("Enemies") and not initial_text.contains("Time"), "player HUD must not show debug enemy/time counters", failures)

	runtime.debug_spawn_xp_pickup(player.global_position, 5)
	runtime.damage_model().apply_damage(player.get_node("HealthComponent"), &"hud_check", 90.0)
	for index in 3:
		await physics_frame
	var hp := hud.find_child("HPProgress", true, false) as ProgressBar
	_assert_true(hp != null and hp.value == 91.0, "HP bar must track the live hit", failures)
	_assert_true(_visible_text(hud).contains("XP 20%"), "5 of 25 XP must show 20%", failures)
	_check_loadout_and_retry(runtime, hud, failures)

	root.queue_free()
	await process_frame
	_finish(failures)


func _check_loadout_and_retry(runtime: Node, hud: Node, failures: Array[String]) -> void:
	var second_weapon := hud.get_node("LoadoutBook/WeaponSlots/Slot2") as Label
	var first_item := hud.get_node("LoadoutBook/ItemSlots/Slot1") as Label
	runtime.debug_apply_upgrade_choice(&"new_weapon_waxlight_comet")
	runtime.debug_apply_upgrade_choice(&"new_passive_candle_spark")
	_assert_true(second_weapon.text == "Waxlight Comet Lv1", "new weapon must appear immediately", failures)
	_assert_true(first_item.text == "Candle Spark Lv1", "new item must appear immediately", failures)
	runtime.debug_apply_weapon_upgrade_stat(&"waxlight_comet", &"damage")
	_assert_true(second_weapon.text == "Waxlight Comet Lv2", "loadout must show the upgraded level", failures)
	runtime.debug_retry_run()
	_assert_true(second_weapon.text == "Empty" and first_item.text == "Empty", "retry must clear old slots", failures)
	_assert_true(_visible_text(hud).contains("XP 0%"), "retry must reset XP", failures)
	_assert_true(hud.find_child("HPProgress", true, false).value == 100.0, "retry must refill HP", failures)


func _visible_text(node: Node) -> String:
	if node == null:
		return ""
	if node is CanvasItem and not (node as CanvasItem).is_visible_in_tree():
		return ""
	var text := ""
	if node is Label and node.visible:
		text += (node as Label).text + "\n"
	if node is Button and node.visible:
		text += (node as Button).text + "\n"
	for child in node.get_children():
		text += _visible_text(child)
	return text


func _load_main(failures: Array[String]) -> Node:
	var packed_scene := load(MAIN_SCENE) as PackedScene
	_assert_true(packed_scene != null, "Main.tscn must load", failures)
	if packed_scene == null:
		return null
	var root := packed_scene.instantiate()
	get_root().add_child(root)
	return root


func _assert_true(value: bool, message: String, failures: Array[String]) -> void:
	if not value:
		failures.append(message)


func _finish(failures: Array[String]) -> void:
	if failures.is_empty():
		print("hud counters smoke check passed")
		quit(0)
		return

	push_error("hud counters smoke check failed:\n- " + "\n- ".join(failures))
	quit(1)
