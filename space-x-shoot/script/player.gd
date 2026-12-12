extends CharacterBody2D

const SPEED = 400.0
const FIRE_RATE = 0.25

@export var bullet_scene: PackedScene
var can_shoot = true

func _physics_process(delta):
	var dir = Input.get_axis("left", "right")
	velocity.x = dir * SPEED
	move_and_slide()
	if Input.is_action_pressed("shoot") and can_shoot:
		shoot()
		
func shoot():
	can_shoot = false
	var bullet = bullet_scene.instantiate()
	bullet.global_position = $Muzzle.global_position
	get_tree().current_scene.add_child(bullet)
	await get_tree().create_timer(FIRE_RATE).timeout
	can_shoot = true
