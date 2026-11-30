extends Node2D

@onready var nav_region : NavigationRegion2D = $NavigationRegion2D
@onready var death_screen : CanvasLayer = $DeathScreen
@onready var win_screen : CanvasLayer = $WinScreen


# Configures the navigation polygon and initiates navigation mesh baking
func _ready() -> void:
	var nav_poly := nav_region.navigation_polygon
	nav_poly.source_geometry_mode = NavigationPolygon.SOURCE_GEOMETRY_GROUPS_WITH_CHILDREN
	nav_poly.source_geometry_group_name = "navigation_obstacle"

	var world_border := $WorldBorder
	if world_border:
		world_border.add_to_group("navigation_obstacle")

	_bake_deferred()

	# Connect player death signal
	var player := $TextureRect/Player
	if player:
		player.died.connect(_on_player_died)

	# Connect each enemy's died signal to track remaining enemies
	for enemy in get_tree().get_nodes_in_group("Enemy"):
		if enemy.has_signal("died"):
			enemy.died.connect(_on_enemy_died)


# Bake navigation polygon
func _bake_deferred() -> void:
	await get_tree().physics_frame
	await get_tree().physics_frame
	nav_region.bake_navigation_polygon()


# Show death screen when player dies
func _on_player_died() -> void:
	death_screen.visible = true


# Check if all enemies are dead after each enemy death
func _on_enemy_died() -> void:
	var alive := get_tree().get_nodes_in_group("Enemy").filter(
		func(e): return not e.is_dead
	)
	if alive.is_empty():
		var player := $TextureRect/Player
		if player and not player.is_dead:
			win_screen.visible = true


# Return to main menu button
func _on_back_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")


# Restart the demo level
func _on_restart_button_pressed() -> void:
	get_tree().reload_current_scene()


# Return to main menu from death screen
func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")


# Restart the demo level from win screen
func _on_win_restart_button_pressed() -> void:
	get_tree().reload_current_scene()


# Return to main menu from win screen
func _on_win_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
