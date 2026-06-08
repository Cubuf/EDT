extends CharacterBody2D

@export var mapa: TileMapLayer
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var ver1 = true
func _ready() -> void:
	mapa = get_parent().mapa_i
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	if velocity.x == 0:
		$AnimatedSprite2D.play("idle")
	if velocity.x < 0:
		$AnimatedSprite2D.play("run")
		$AnimatedSprite2D.flip_h = true
	if velocity.x > 0:
		$AnimatedSprite2D.play("run")
		$AnimatedSprite2D.flip_h = false




func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("pincho"):
		get_tree().reload_current_scene()
