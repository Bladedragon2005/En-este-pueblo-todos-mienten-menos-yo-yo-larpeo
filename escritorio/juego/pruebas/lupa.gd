extends "res://pruebas/partida.gd"
## La lupa, con teclado, botones y capturas: ESCENA=lupa pruebas/juega.sh carpeta tema caso
## Además vuelca los dibujos en carpeta/lupa.bin para compararlos con pruebas/web_lupa.js

func _ready() -> void:
	RenderingServer.render_loop_enabled = false
	var a := OS.get_cmdline_user_args()
	carpeta = a[1]
	await _vuelca()
	Partida.ajustes.tema = "" if a[2] == "-" else a[2]
	j = load("res://juego.tscn").instantiate()
	add_child(j)
	await _w(6)
	j.empieza(a[3].to_int())
	Partida.E.sucesos = 3
	Partida.E.corrillo = true
	await pulsa("Bajar del tren")
	var E: Dictionary = Partida.E
	j.entra(Partida.C.lugar)
	E.x = 96.0
	await _w(30)
	if a.size() > 4: # la mueve un ratón de fuera: escribe dónde está el detalle y espera
		RenderingServer.render_loop_enabled = true
		await tecla(KEY_E)
		await _w(30)
		var x := lente()
		print("detalle ", (x.get_global_transform_with_canvas() * (x.d.m * x._s())).round())
		for i in 1800:
			await _w(1)
			if x.abierta: break
		print("ratón ", "BIEN" if x.abierta else "MAL")
		await foto("raton")
		get_tree().quit()
		return
	# dejarlo no cuesta nada
	await tecla(KEY_E)
	assert(lente() != null)
	await foto("busca")
	await pulsa("Dejarlo", j.hoja)
	assert(not j.hoja.visible and E.min == 0 and E.visto.is_empty())
	await _w(3)
	assert(lente() == null)
	# con el ratón de verdad: la primera; quedarse lejos no vale
	await tecla(KEY_E)
	var l := lente()
	raton(l, l.d.m + Vector2(14, 0))
	await _w(60)
	assert(not l.abierta and l.k == 0)
	raton(l, l.d.m + Vector2(6, 4))
	await _w(20)
	assert(l.lente.distance_to(l.d.m) < 8 and l.k > 0)
	await foto("encima")
	await _w(60)
	assert(l.abierta)
	await foto("hallada")
	await _w(60)
	# la segunda, con las flechas
	l = lente()
	assert(l != null and not l.abierta)
	for eje in [[KEY_RIGHT, KEY_LEFT, 0], [KEY_DOWN, KEY_UP, 1]]:
		var falta: float = (l.d.m - l.lente)[eje[2]]
		var que: Key = eje[0] if falta > 0 else eje[1]
		aprieta(que, true)
		for i in 400:
			await _w(1)
			if absf((l.d.m - l.lente)[eje[2]]) < 3: break
		aprieta(que, false)
		await _w(1)
	assert(lente() == l)
	await _w(170)
	assert(lente() == null and not j.hoja.visible)
	assert(E.lupa == 2 and E.min == 10 and E.visto.size() == 1 and j.dlg)
	assert(Input.mouse_mode == Input.MOUSE_MODE_VISIBLE)
	await foto("texto")
	# verla ya: no cuenta para el logro
	await pulsa("Registrar:")
	assert(lente() != null and j.dlg.is_empty())
	await pulsa("Ver la pista ya", j.hoja)
	await _w(45)
	assert(lente() == null and E.lupa == 2 and E.visto.size() == 2)
	await pulsa("Seguir")
	# lo ya visto se lee sin lupa
	E.x = 96.0
	await _w(2)
	await tecla(KEY_E)
	assert(lente() == null and "(ya registrado)" in j.p.quien.text)
	await pulsa("Seguir")
	for p in Partida.C.pruebas.filter(func(q): return q.tipo in ["motivo", "registro", "intacta", "hora"]).slice(0, 4):
		j._abre(j.hoja.lupa.bind([p], "Prueba", j.cierra))
		await _w(4)
		lente().lente = lente().d.m + Vector2(4, 3)
		await _w(10)
		await foto("letras_" + p.tipo)
		j.cierra()
	# ventana baja: cabe entera
	get_window().size = Vector2i(960, 540)
	E.visto.clear()
	await _w(3)
	await tecla(KEY_E)
	await foto("baja")
	assert(j.hoja.size.y <= j.size.y - 23 and j.hoja.rueda.get_v_scroll_bar().max_value <= j.hoja.rueda.size.y + 1)
	E.lupa = 8
	assert(Partida._logro("Vista de lince", {}))
	print("lupa BIEN")
	get_tree().quit()

func lente() -> Lupa:
	for l in j.hoja.find_children("*", "Control", true, false):
		if l is Lupa and l.is_visible_in_tree(): return l
	return null

func raton(l: Lupa, donde: Vector2) -> void:
	var e := InputEventMouseMotion.new()
	e.position = l.get_global_transform_with_canvas() * (donde * l._s())
	e.global_position = e.position
	get_viewport().push_input(e, true)

func aprieta(k: Key, si: bool) -> void:
	var e := InputEventKey.new()
	e.keycode = k
	e.physical_keycode = k
	e.pressed = si
	Input.parse_input_event(e)

func tecla(k: Key) -> void:
	aprieta(k, true)
	await _w(2)
	aprieta(k, false)
	await _w(4)

func _vuelca() -> void:
	var f := FileAccess.open(carpeta + "/lupa.bin", FileAccess.WRITE)
	var txt := FileAccess.open(carpeta + "/lupa.txt", FileAccess.WRITE)
	var vistas := {}
	var peor := 0
	for z in [["", 1], ["", 7], ["", 57], ["cerezo", 9], ["rodaje", 9], ["capas", 9], ["cruce", 9], ["anime", 12], ["cine", 5], ["marvel", 9], ["multi", 9], ["multi", 20270101]]:
		Partida.ajustes.tema = z[0]
		Partida.empieza(z[1])
		for p in Partida.C.pruebas:
			var t := Time.get_ticks_msec()
			var d := Detalle.de(p)
			peor = maxi(peor, Time.get_ticks_msec() - t)
			f.store_buffer(d.base.get_data())
			txt.store_line("%s %d %d" % [p.tipo, roundi(d.m.x), roundi(d.m.y)])
			var clase: String = p.tipo + str(p.get("rasgo", "")) + ("guante" if "guante" in p.texto else "reloj" if "reloj" in p.texto and p.tipo == "hora" else "vela" if "vela" in p.texto and p.tipo == "hora" else "")
			if p.tipo in ["herida", "hueco", "arma", "intacta"]: clase += Datos.sitios[Partida.C.arma].herida
			if vistas.has(clase) or vistas.size() >= 25: continue
			var l := Lupa.new(p)
			l.size = Vector2(272, 153)
			l.position = Vector2(vistas.size() % 5 * 273, vistas.size() / 5 * 154)
			l.r = 200
			l.abierta = 1.49
			l.lente = l.d.m
			add_child(l)
			l.resized.emit()
			l._process(0)
			l.set_process(false)
			vistas[clase] = l
	print("dibujo más lento: ", peor, " ms")
	await _w(3)
	RenderingServer.render_loop_enabled = true
	await _w(3)
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(carpeta + "/detalles.png")
	RenderingServer.render_loop_enabled = false
	for l in vistas.values(): l.queue_free()
	await _w(2)
