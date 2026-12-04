extends State
class_name EnemyIdle

@export var enemy: CharacterBody2D
@export var move_speed := 25.0

var player: CharacterBody2D
var move_direction: Vector2
var wander_time: float


# Pick a random movement direction and wander duration
func randomize_wander():
	move_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	wander_time = randf_range(1, 3)
	
	
# Set the idle sprite, locate the player and start wandering
func Enter():
	%EnemySprite.texture = preload("res://Assets/enemy_idle.png")
	player = get_tree().get_first_node_in_group("Player")
	randomize_wander()
		
		
# Count down the wander timer and pick a new direction when it expires
func Update(delta: float):
	if wander_time > 0:
		wander_time -= delta
		
	else:
		randomize_wander()
		
# Apply wander velocity and transition to FOLLOW when the player is in range
func Physics_Update(delta: float):
	if enemy:
		enemy.velocity = move_direction * move_speed
		
	var direction = player.global_position - enemy.global_position
	
	if direction.length() < 100:
		Transitioned.emit(self, "Follow")
		
