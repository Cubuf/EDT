extends Camera2D

@export var obj:Node2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if obj != null:
		global_position = lerp(global_position, obj.global_position, 0.1)
