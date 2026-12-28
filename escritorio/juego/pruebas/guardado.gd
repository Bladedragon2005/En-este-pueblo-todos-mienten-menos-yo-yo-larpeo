extends Node
## Guarda una partida a medias, la vuelve a leer y comprueba que es la misma (usa la carpeta de quien lo lanza)
func _ready() -> void:
	Partida.ajustes.tema = "multi"
	Partida.ajustes.dificultad = "experto"
	Partida.guarda_ajustes()
	Partida.empieza(4321)
	var h := Partida.C.huella()
	Partida.E.visto["2-1"] = 1
	Partida.E.habl[3] = {ya = 1, ruta = 1}
	Partida.E.pos["g1"] = Vector2(.2, .3)
	Partida.gasta(10)
	var j: Control = load("res://juego.tscn").instantiate()
	Partida.E = {}
	Partida.C = null
	add_child(j)
	await get_tree().process_frame
	Partida.conoce({origen = "anime", dibujo = "Goku"})
	var e := Partida.pendiente()
	j.empieza(e.semilla, e)
	var otra = load("res://guiones/partida.gd").new()
	print([Partida.C.huella() == h, Partida.E.min, Partida.testigos().size(), Partida.E.pos, otra.ajustes.dificultad, otra.album])
	print("guardado ", "BIEN" if Partida.C.huella() == h and Partida.E.min == 10 and Partida.testigos().size() == 1 and Partida.E.pos.g1 == Vector2(.2, .3) and otra.ajustes.dificultad == "experto" and otra.album.size() > 0 else "MAL")
	otra.free()
	get_tree().quit()
