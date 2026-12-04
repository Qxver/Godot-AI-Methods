extends CharacterBody2D
class_name Enemy

# Move enemy
func _physics_process(delta: float) -> void:
	move_and_slide()
