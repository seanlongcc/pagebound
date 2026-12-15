class_name RunHudControls
extends RefCounted

## Bound only after the HUD has built its nested controls. Rebind on a new HUD.
var health_text: Label
var health_bar: ProgressBar
var dash_text: Label
var dash_bar: ProgressBar
var xp_text: Label
var xp_bar: ProgressBar
var level: Label
var kills: Label
var timer: Label
var pet: Label
var dog_icon: Label
var event_marker: Label
var banner: Control
var banner_kicker: Label
var banner_title: Label
var banner_metric: Label
var banner_subline: Label
var banner_bar: ProgressBar
var weapon_slots: Array[Label]
var item_slots: Array[Label]


func _init(hud: Control) -> void:
	health_text = hud.find_child("HPLabel", true, false)
	health_bar = hud.find_child("HPProgress", true, false)
	dash_text = hud.find_child("DashLabel", true, false)
	dash_bar = hud.find_child("DashProgress", true, false)
	xp_text = hud.get_node("BottomXPBar/XPPercentLabel")
	xp_bar = hud.get_node("BottomXPBar/XPProgress")
	level = hud.get_node("LevelBadge")
	kills = hud.get_node("KillCounter")
	timer = hud.get_node("RunTimer")
	pet = hud.get_node("PetBadge")
	dog_icon = hud.get_node("DogPetIcon")
	event_marker = hud.get_node("PageEventEdgeMarker")
	_bind_banner(hud.get_node("TopRightBanner"))
	weapon_slots = _slots(hud.get_node("LoadoutBook/WeaponSlots"))
	item_slots = _slots(hud.get_node("LoadoutBook/ItemSlots"))


func _bind_banner(panel: Control) -> void:
	banner = panel
	var stack := panel.get_node("BannerStack")
	banner_kicker = stack.get_node("BannerKicker")
	banner_title = stack.get_node("BannerTitle")
	banner_metric = stack.get_node("BannerMetric")
	banner_subline = stack.get_node("BannerSubline")
	banner_bar = stack.get_node("BannerProgress")


func _slots(row: Node) -> Array[Label]:
	var slots: Array[Label] = []
	for child in row.get_children():
		if child is Label:
			slots.append(child)
	return slots
