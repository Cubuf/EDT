extends Node2D
@onready var mapa_i = null
func _ready() -> void:
	var map = load(Global.mapa)
	var mapa:TileMapLayer = map.mapa.instantiate()
	mapa.global_position = Vector2i(0.0,0.0)
	add_child(mapa)
	mapa_i = mapa
	$ColorRect.color = map.color
	var pos_player = map.player_pos
	var pla = load("res://lanzador/player.tscn")
	var player = pla.instantiate()
	player.global_position = pos_player
	add_child(player)
	$Camera2D.obj = player
	var collision_pinchos = load("res://lanzador/pincho_coll.tscn")
	
	for i in mapa_i.get_used_cells():
		if mapa_i.get_cell_atlas_coords(i) == Vector2i(3,1):
			var coll_pincho = collision_pinchos.instantiate()
			coll_pincho.position = mapa_i.map_to_local(i)
			
			mapa_i.add_child(coll_pincho)
		if mapa_i.get_cell_atlas_coords(i) == Vector2i(4,0):
			var enemy1 = load("res://lanzador/enemy.tscn")
			var enemigo1 = enemy1.instantiate()
			enemigo1.global_position = mapa_i.map_to_local(i)
			mapa_i.add_child(enemigo1)
			mapa_i.set_cell(i, -1)
