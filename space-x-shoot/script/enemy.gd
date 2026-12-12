extends Area2D

var speed = 150.0

func _ready():
	area_entered.connect(_on_area_entered)

	add_to_group("enemy")
	
func _physics_process(delta):
	position.y += speed * delta
	if position.y > 1000:
		get_tree().current_scene.game_over()
		queue_free()
		
func _on_area_entered(area):
	if area.is_in_group("bullet"):
		area.queue_free()
		get_tree().current_scene.add_score()
		queue_free()
		
func _on_body_entered(body):
	get_tree().current_scene.game_over()
	queue_free
	
