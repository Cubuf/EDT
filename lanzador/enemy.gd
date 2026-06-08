extends CharacterBody2D
var direccion = 1
var ver = false
func _physics_process(delta: float) -> void:
	if direccion == 1:
		velocity.x = 150
	if direccion == 0:
		velocity.x = -150
	if $RayCast2D.is_colliding():
		direccion = 0
		$AnimatedSprite2D.flip_h = true
	if $RayCast2D2.is_colliding():
		direccion = 1
		$AnimatedSprite2D.flip_h = false
	if ver == false:
		$AnimatedSprite2D.position.y += 0.1
	if ver == true:
		$AnimatedSprite2D.position.y -= 0.1
	if $AnimatedSprite2D.position.y <= -12:#true
		ver = false
	if $AnimatedSprite2D.position.y >= -4:#false
		ver = true
	move_and_slide()
