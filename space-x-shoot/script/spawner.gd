extends Node2D

@export var enemy_scene: PackedScene

func _ready():
	spawn_loop()
	
func spawn_loop():
	while true:
		await get_tree().create_timer(1.5, false).timeout
		var enemy = enemy_scene.instantiate()
		enemy.position = Vector2(randf_range(40, 360), -50)
		get_tree().current_scene.add_child(enemy)
