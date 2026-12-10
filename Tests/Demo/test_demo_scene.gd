extends GutTest
## Smoke tests for Demo scene script
## (res://Scripts/Demo Level/demo.gd)
##
## demo.gd extends Node2D and coordinates navigation baking, win/death screens,
## and UI button handlers (_on_back_button_pressed, _on_restart_button_pressed,
## _on_menu_button_pressed, _on_win_restart_button_pressed, _on_win_menu_button_pressed).
## We use autofree() without adding the bare Node2D to the tree so _ready()
## does not run without the full Demo scene child nodes.


func _create_demo_node() -> Node2D:
	var script = load("res://Scripts/Demo Level/demo.gd")
	var node := Node2D.new()
	node.set_script(script)
	autofree(node)
	return node


func test_demo_script_loads() -> void:
	var script = load("res://Scripts/Demo Level/demo.gd")
	assert_not_null(script, "demo.gd should load without error")


func test_demo_script_attaches_to_node2d() -> void:
	var node := _create_demo_node()
	assert_not_null(node.get_script(), "demo.gd should attach to a Node2D instance")


func test_demo_script_has_button_handlers() -> void:
	var node := _create_demo_node()
	for method_name in [
		"_on_back_button_pressed",
		"_on_restart_button_pressed",
		"_on_menu_button_pressed",
		"_on_win_restart_button_pressed",
		"_on_win_menu_button_pressed",
	]:
		assert_true(node.has_method(method_name),
			"demo.gd should define %s()" % method_name)


func test_demo_script_has_game_state_handlers() -> void:
	var node := _create_demo_node()
	for method_name in ["_on_player_died", "_on_enemy_died"]:
		assert_true(node.has_method(method_name),
			"demo.gd should define %s()" % method_name)


func test_on_player_died_shows_death_screen() -> void:
	var node := _create_demo_node()
	var death_screen := CanvasLayer.new()
	death_screen.visible = false
	autofree(death_screen)
	node.death_screen = death_screen

	node._on_player_died()

	assert_true(death_screen.visible,
		"_on_player_died() should make death_screen visible")
