extends Area2D

const SPEED = 150.0

func _ready():
	area_entered.connect(_on_area_entered)
	
func _physics_process(delta):
	position.y += SPEED * delta
	if position.y > 1000:
		queue_free()
		
func _on_area_entered(area):
	if area.is_in_group("bullet"):
		area.queue_free()
		queue_free()
