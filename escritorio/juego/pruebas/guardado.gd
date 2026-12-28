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
	# un caso diario a medias se sigue donde estaba, y su nota se guarda
	Diario.fijo = {utc = float(Time.get_unix_time_from_datetime_string("2027-01-05T12:00:00")), bias = 60}
	j.juega_dia(20270105)
	Partida.gasta(10)
	j.inicio()
	var victima: String = Partida.C.victima.nombre
	var seguir: String = j.p.menu[0].get_child(0).text
	var tema_bien: bool = Datos.clave == Partida.ajustes.tema
	var nota: String = j.p.nota_diario.text
	j.juega_dia(20270105)
	var sigue: bool = Partida.E.min == 10
	j.juega_dia(20270104)
	Partida.E.duelo = {quien = 0, r = {h = false, a = false, m = false, p = false}}
	Partida.resuelve()
	otra = load("res://guiones/partida.gd").new()
	print("diario ", "BIEN" if sigue and tema_bien and seguir == "¿Quién mató a %s?" % victima and nota.begins_with("A medias. Siguiente en 11:00:00") and otra.dias.has(20270104) and Partida.E.min == 0 else "MAL", " ", nota, " ", seguir)
	otra.free()
	get_tree().quit()
