extends "res://pruebas/partida.gd"
## Las mismas escenas que /tmp/web.js, para ponerlas al lado de la versión web
func _ready() -> void:
	RenderingServer.render_loop_enabled = false
	var a := OS.get_cmdline_user_args()
	carpeta = a[1]
	Partida.ajustes.tema = "" if a[2] == "-" else a[2]
	j = load("res://juego.tscn").instantiate()
	add_child(j)
	if a.size() > 4: j.pon_luces(true)
	await _w(40)
	await foto("titulo")
	j.empieza(a[3].to_int())
	await _w(30)
	await foto("caso")
	Partida.E.sucesos = 3
	j.cierra()
	Partida.E.x = 218.0
	await _w(50)
	await foto("calle")
	j.entra(Partida.C.gente[0].casa)
	Partida.E.x = 295.0
	await _w(40)
	await foto("dentro")
	j.habla(Partida.C.gente[0])
	await foto("habla")
	for x in Partida.C.gente: Partida.E.habl[x.i] = {ya = 1, ruta = 1, rumor = 1}
	for i in 8:
		for k in 3: Partida.E.visto["%d-%d" % [i, k]] = 1
	j._calla()
	j._abre_libreta("horas")
	await _w(5)
	await foto("horas")
	j._abre_libreta("gente")
	await _w(5)
	await foto("gente")
	get_tree().quit()
