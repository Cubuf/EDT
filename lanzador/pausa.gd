extends CanvasLayer


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("esq"):
		get_tree().paused = not get_tree().paused
		visible = not visible

func _on_continuar_pressed() -> void:
	get_tree().paused = not get_tree().paused
	visible = not visible


func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Menu/Menu.tscn")


func _on_reiniciar_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()
