extends Node2D

@export var enemy_scene: PackedScene
var delay = 1.5
var speed = 150.0

func _ready():
	spawn_loop()
	
func spawn_loop():
	while true:
		await get_tree().create_timer(1.5, false).timeout
		var enemy = enemy_scene.instantiate()
		enemy.position = Vector2(randf_range(40, 360), -50)
		enemy.speed = speed
		get_tree().current_scene.add_child(enemy)
		delay = max(0.4, delay - 0.03)
		speed += 3
