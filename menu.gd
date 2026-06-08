extends Control


func _on_crear_pressed() -> void:
	get_tree().change_scene_to_file("res://editor/editor.tscn")


func _on_file_dialog_file_selected(path: String) -> void:
	Global.mapa = path
	get_tree().change_scene_to_file("res://lanzador/lanzador.tscn")


func _on_jugar_pressed() -> void:
	$FileDialog.visible = true
