class_name RunParty
extends RefCounted

const Shell := preload("res://src/shell/shell_refs.gd")
const PlayerScript := preload("res://src/player/player_controller.gd")
const HealthScript := preload("res://src/combat/health_component.gd")
const DogScript := preload("res://src/runtime/dog_support_pet.gd")
const CameraController := preload("res://src/runtime/first_playable_camera_controller.gd")
const RangeCircles := preload("res://src/runtime/xp_range_debug_circles.gd")

var player: PlayerScript
var health: HealthScript
var dog: DogScript
var ranges := RangeCircles.new()
var _camera := CameraController.new()


## These nodes live for one run. The shell and camera rig survive retries.
func spawn(shell: Shell, half_extents: Vector2) -> void:
	player = PlayerScript.new()
	player.name = "Player"
	shell.players.add_child(player)
	player.page_half_extents = half_extents
	player.reset_to_spawn_position(Vector3.ZERO)
	player.set_follow_camera(shell.camera)
	health = HealthScript.new()
	health.name = "HealthComponent"
	player.add_child(health)
	health.configure(&"player_hero", 1000.0, &"player")
	_camera.ensure_follow(player, shell.camera_rig)
	_camera.snap_to_target(player, shell.camera_rig, shell.camera)
	_spawn_dog(shell)


func _spawn_dog(shell: Shell) -> void:
	dog = DogScript.new()
	dog.name = "Dog"
	shell.pets.add_child(dog)
	dog.configure(player, shell.pickups)
	ranges.configure(shell.vfx, player, dog)


func reset(shell: Shell) -> void:
	ranges.configure(null, null, null)
	_camera.clear_follow(shell.camera_rig)
	for parent in [shell.players, shell.pets]:
		for child in parent.get_children():
			parent.remove_child(child)
			child.queue_free()
	player = null
	health = null
	dog = null
