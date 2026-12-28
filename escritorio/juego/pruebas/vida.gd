extends "res://pruebas/partida.gd"
## Vida en la calle con capturas: ESCENA=vida pruebas/juega.sh carpeta tema caso
## Además vuelca paseos, conversaciones y comentarios en carpeta/vida.txt para compararlos con pruebas/web_vida.js

func _ready() -> void:
	RenderingServer.render_loop_enabled = false
	var a := OS.get_cmdline_user_args()
	carpeta = a[1]
	_vuelca()
	Partida.ajustes.tema = "" if a[2] == "-" else a[2]
	j = load("res://juego.tscn").instantiate()
	add_child(j)
	await _w(6)
	j.empieza(a[3].to_int())
	Partida.E.sucesos = 3
	await foto("ayuda")
	await pulsa("Bajar del tren")
	var C: Caso = Partida.C
	var E: Dictionary = Partida.E
	var ner: Dictionary = C.gente.filter(Vida.nerviosa)[0]
	var tr: Dictionary = C.gente.filter(func(x): return not Vida.nerviosa(x))[0]
	assert(C.gente.filter(Vida.nerviosa).size() > 1)
	for x in [ner, tr]:
		E.x = j.vida.paseo[x.i].px - 34
		await _w(60)
		await foto("nervios" if x == ner else "tranquilo")
		assert(j.boc.visible)
	# nadie sale corriendo: siempre dentro de su tramo
	for k in 400:
		await _w(1)
		for g in j.vida.paseo: assert(g.px >= minf(g.a, g.b) - .01 and g.px <= maxf(g.a, g.b) + .01)
	# hablar en la calle con la tecla, igual que dentro
	E.x = j.vida.paseo[tr.i].px - 26
	await _w(2)
	assert(j.cerca.n == "Hablar con " + tr.corto)
	var e := InputEventKey.new()
	e.keycode = KEY_E
	e.pressed = true
	Input.parse_input_event(e)
	await _w(3)
	assert(j.dlg and j.dlg.x == tr)
	assert(not j.boc.visible)
	await pulsa("¿Dónde")
	await foto("habla")
	await pulsa("Volver")
	await pulsa("Marcharse")
	await _w(3)
	assert(j.p.boc.text == Vida.comenta(tr, j.mundo.t))
	await foto("despues")
	# al desmontar su mentira se le pasan los nervios
	E.rotas[ner.i] = C.hora
	assert(not Vida.nerviosa(ner))
	E.rotas.clear()
	# corrillo: una vez por caso
	E.acc = 11
	E.x = 700.0
	await _w(60)
	assert(j.vida.corrillo and not E.corrillo)
	assert(j.vida.fuera().size() == 4)
	await foto("corrillo")
	j.meta = {x = j.vida.corrillo.x}
	for k in 200:
		if E.corrillo: break
		await _w(1)
	assert(E.corrillo)
	await foto("oye")
	await pulsa("Seguir")
	assert(E.extra.size() == 1 and E.extra[0][0] == "Conversación en la calle")
	j._abre_libreta("pistas")
	await foto("pistas")
	j.cierra()
	E.x = 60.0
	await _w(20)
	assert(j.vida.corrillo.is_empty() and j.vida.fuera().size() == 6)
	# se sigue la partida guardada: no se repite
	var g: Dictionary = Partida.pendiente()
	assert(g.corrillo)
	j.empieza(g.semilla, g)
	await _w(20)
	assert(j.vida.corrillo.is_empty())
	# una partida de antes de esta versión
	g = Partida.pendiente()
	g.erase("corrillo")
	j.empieza(g.semilla, g)
	assert(Partida.E.corrillo == false)
	print("vida BIEN")
	get_tree().quit()

func _vuelca() -> void:
	var f := FileAccess.open(carpeta + "/vida.txt", FileAccess.WRITE)
	var falsas := 0
	for tema in ["", "cerezo", "anime", "cine", "marvel", "multi"]:
		Partida.ajustes.tema = tema
		for s in [1, 2, 3, 4, 5, 6, 7, 8, 20270101]:
			Partida.empieza(s)
			var C: Caso = Partida.C
			var v := Vida.new()
			v.saca_gente()
			f.store_line(JSON.stringify(v.paseo.map(func(g): return [g.x.corto, int(g.a), int(g.b), int(g.px), g.d, int(g.f * 1000)])))
			for con in 3:
				if con == 1:
					for q in C.pruebas: Partida.E.visto["%d-%d" % [q.sitio, q.rincon]] = 1
					for x in C.gente: Partida.E.habl[x.i] = {ya = 1, ruta = 1, rumor = 1}
				if con == 2:
					for x in C.gente: Partida.E.rotas[x.i] = 0
				for k in range(1, 20):
					var r := Vida.verdad(Azar.new(k))
					if r.o.ruta[r.h] != r.y.ruta[r.h] or r.y.dice[r.h] != r.y.ruta[r.h] or r.y == r.o or r.z == r.y or (r.o.i == C.culpable and r.h == C.hora): falsas += 1
					f.store_line(JSON.stringify([r.y.corto, r.z.corto, r.o.corto, r.h]))
				for x in C.gente: f.store_line(JSON.stringify(range(5).map(func(k): return Vida.comenta(x, k * 14 + 1)) + [Vida.nerviosa(x)]))
	print("conversaciones falsas ", falsas)
	assert(falsas == 0)
