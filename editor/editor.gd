extends Control
var modo = 0
var bloque = Vector2i(0,0)
@onready var tilemaplayer = $TileMapLayer
@onready var jugador = null
func _ready() -> void:
	tilemaplayer = get_tree().get_first_node_in_group("mapa")
func _on_anadir_pressed() -> void:
	$"(anadir)".visible = not $"(anadir)".visible
	if $HBoxContainer/anadir.text == "Añadir":
		$HBoxContainer/anadir.text = "Cerrar"
	else:
		$HBoxContainer/anadir.text = "Añadir"


func _on_pintar_pressed() -> void:
	modo = 1


func _on_borrar_pressed() -> void:
	modo = 2


func _on_no_hacer_nada_pressed() -> void:
	modo = 0
func _process(delta: float) -> void:
	$Node2D.global_position = tilemaplayer.global_position
	if modo == 1:
		if Input.is_action_pressed("click"):
			var mouse_pos = get_global_mouse_position()
			mouse_pos = tilemaplayer.to_local(mouse_pos)
			var coordenadas = tilemaplayer.local_to_map(mouse_pos)
			if get_local_mouse_position().x > 200 and get_local_mouse_position().y > 50:
				tilemaplayer.set_cell(coordenadas, 0, bloque)
	if modo == 2:
		if Input.is_action_pressed("click"):
			var mouse_pos = get_global_mouse_position()
			mouse_pos = tilemaplayer.to_local(mouse_pos)
			var coordenadas = tilemaplayer.local_to_map(mouse_pos)
			tilemaplayer.set_cell(coordenadas, -1)
	if modo == 3:
		if Input.is_action_pressed("click"):
			var mouse_pos = get_global_mouse_position()
			if jugador == null:
				var marc_j = preload("res://editor/marcar_jugador.tscn")
				var marcar_jugador = marc_j.instantiate()
				marcar_jugador.global_position = mouse_pos
				$Node2D.add_child(marcar_jugador)
				jugador = marcar_jugador
			if jugador:
				if mouse_pos.y > 50:
					jugador.global_position = mouse_pos
	if modo == 4:
		$CanvasLayer/color/ColorPicker.visible = true
	else:
		$CanvasLayer/color/ColorPicker.visible = false
	$ColorRect.color = $CanvasLayer/color/ColorPicker.color

func _on_pasto_1_pressed() -> void:
	bloque = Vector2i(0,0)


func _on_pasto_2_pressed() -> void:
	bloque = Vector2i(1,0)


func _on_pasto_3_pressed() -> void:
	bloque = Vector2i(2,0)


func _on_pasto_4_pressed() -> void:
	bloque = Vector2i(0,1)


func _on_pasto_5_pressed() -> void:
	bloque = Vector2i(1,1)


func _on_pasto_6_pressed() -> void:
	bloque = Vector2i(2,1)


func _on_pasto_7_pressed() -> void:
	bloque = Vector2i(0,2)


func _on_pasto_8_pressed() -> void:
	bloque = Vector2i(1,2)


func _on_pasto_9_pressed() -> void:
	bloque = Vector2i(2,2)


func _on_guardar_pressed() -> void:
	var data = Mapa.new()
	data.mapa = PackedScene.new()
	data.mapa.pack(tilemaplayer)
	var pos_original = $Node2D.global_position
	if jugador != null:
		$Node2D.global_position = Vector2(0,0)
		data.player_pos = jugador.global_position
		$Node2D.global_position = pos_original
		data.player_pos_original = pos_original
	data.color = $CanvasLayer/color/ColorPicker.color
	ResourceSaver.save(data, "./map_data.res")


func _on_cargar_pressed() -> void:
	$CanvasLayer/HBoxContainer/FileDialog.visible = true


func _on_file_dialog_file_selected(path: String) -> void:
	$CanvasLayer/HBoxContainer/FileDialog.visible = false
	tilemaplayer.queue_free()
	var data = load(path)
	var tilemap = data.mapa
	var tilemap_i = tilemap.instantiate()
	add_child(tilemap_i)
	tilemaplayer = tilemap_i
	if data.player_pos != null:
		if jugador != null:
			jugador.global_position = data.player_pos
			$Node2D.global_position = data.player_pos_original
		if jugador == null:
			var marc_j = preload("res://editor/marcar_jugador.tscn")
			var marcar_jugador = marc_j.instantiate()
			marcar_jugador.global_position = data.player_pos
			$Node2D.add_child(marcar_jugador)
			jugador = marcar_jugador
	$CanvasLayer/color/ColorPicker.color = data.color
	


func _on_jugador_pressed() -> void:
	modo = 3


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/Menu.tscn")
func _input(event: InputEvent) -> void:
	if Input.is_action_pressed("mov"):
		if event is InputEventMouseMotion:
			tilemaplayer.global_position.y = (tilemaplayer.global_position.y + event.relative.y* 2)
			tilemaplayer.global_position.x = (tilemaplayer.global_position.x +event.relative.x* 2)


func _on_roca_pressed() -> void:
	bloque = Vector2(3,0)


func _on_pinchos_pressed() -> void:
	bloque = Vector2(3,1)


func _on_color_pressed() -> void:
	if modo == 4:
		modo = 0
	elif modo != 4:
		modo = 4


func _on_pepo_pressed() -> void:
	bloque = Vector2i(4,0)
