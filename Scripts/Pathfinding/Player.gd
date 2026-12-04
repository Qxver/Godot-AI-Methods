extends CharacterBody2D

# Adds the player node to the Player group
func _ready() -> void:
	add_to_group("Player")

# Reads movement input and moves the player character
func _physics_process(delta: float) -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * 200
	move_and_slide()
