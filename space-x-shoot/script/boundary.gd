extends Area2D

func _ready():
	area_entered.connect(_on_area_entered)
	
func _on_area_entered(area):
	if area.is_in_group("enemy"):
		get_tree().current_scene.game_over()
		area.queue_free()
