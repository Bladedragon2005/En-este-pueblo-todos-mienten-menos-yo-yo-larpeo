extends Node
## Juega un caso entero pulsando los botones de verdad y guarda capturas.
## godot --fixed-fps 60 res://pruebas/partida.tscn -- --prueba <carpeta> <tema|-> <caso> [luces]
var j: Control
var n := 0
var carpeta := ""

func _ready() -> void:
	# Solo se dibuja al hacer capturas. Necesita --fixed-fps; quitarlo si algún día hay partículas de GPU.
	RenderingServer.render_loop_enabled = false
	var a := OS.get_cmdline_user_args()
	carpeta = a[1]
	Partida.ajustes.tema = "" if a[2] == "-" else a[2]
	j = load("res://juego.tscn").instantiate()
	add_child(j)
	await _w(6)
	if a.size() > 4: j.pon_luces(true)
	await foto("titulo")
	j.empieza(a[3].to_int())
	await foto("caso")
	Partida.E.sucesos = 3
	await pulsa("Bajar del tren")
	j.meta = {x = 700.0}
	await _w(40)
	await foto("calle")
	var C: Caso = Partida.C
	for i in 8:
		j._abre_libreta("mapa")
		j.cierra()
		Partida.E.x = Mundo.cx(i)
		j.entra(i)
		for k in 3:
			await camina(Mundo.PUES[k])
			if i == C.lugar and k == 0: await foto("escena")
			await pulsa("Seguir")
		var v := Partida.vecino(i)
		if v:
			await camina(Mundo.NPC)
			if v.i == 0: await foto("saludo")
			await pulsa("¿Dónde")
			if v.i == 0: await foto("ruta")
			await pulsa("Volver")
			await pulsa("¿Qué se")
			await pulsa("Volver")
			if C.vinculos(v):
				await pulsa("¿Con quién")
				await pulsa("Volver")
			await pulsa("Marcharse")
	j._sale()
	print("reloj ", Partida.reloj(), " | ", Partida.objetivo())
	for t in ["pistas", "horas", "gente", "corcho", "notas", "mapa"]:
		j._abre_libreta(t)
		await _w(4)
		if t == "corcho":
			for id in ["g0", "g3", "p2", "g4"]: j.hoja.caben.get_child(1)._chincheta(id)
		await foto(t)
	j.cierra()
	j._pide_consejo()
	await pulsa("Sí, dame uno")
	await foto("consejo")
	await pulsa("Entendido")
	for x in C.gente:
		if x.i != C.culpable and not x.has("miente"): continue
		j.habla(x)
		await pulsa("Eso es mentira")
		await _w(3)
		if x.i == C.culpable: await foto("enfrenta")
		j.hoja._que_lo_demuestra(x, C.hora)
		var pr: Array = Partida.pruebas_hora(x.i).filter(func(q): return C.contradice(x.i, C.hora, q))
		assert(not pr.is_empty())
		j.desmonta(x, C.hora, pr[0])
		await pulsa("Apuntarlo")
		await pulsa("Marcharse")
	print("rotas ", Partida.E.rotas)
	j._abre(j.hoja.acusa)
	await _w(4)
	var o: Array = j.hoja.find_children("*", "OptionButton", true, false)
	o[0].select(C.culpable + 1)
	o[1].select(C.hora + 1)
	o[2].select(C.arma + 1)
	o[3].select(Datos.motivos().keys().find(C.gente[C.culpable].motivo) + 1)
	for i in range(1, o[4].item_count):
		if C.contradice(C.culpable, C.hora, Partida.pruebas_hora(-1)[o[4].get_item_id(i) - 1]):
			o[4].select(i)
			break
	await foto("acusa")
	await pulsa("Acusar", j.hoja)
	while not j.informe.visible:
		await _w(30)
		await foto("final")
		j._salta()
		await _w(1)
		j.dlg.ops[0][1].call()
	await foto("informe")
	print("nota ", Partida.E.fin.n, " logros ", Partida.E.fin.logros)
	assert(Partida.E.fin.n == 95)
	await pulsa("Volver al inicio")
	if Datos.clave != "":
		await pulsa("Álbum")
		await foto("album")
		j.cierra()
	await pulsa("Carrera")
	await foto("carrera")
	j.cierra()
	for s in ["nota", "apagon", "gato", "testigo", "trato"]:
		j.empieza(a[3].to_int())
		j.cierra()
		j.suceso(s)
		await _w(3)
		if s in ["apagon", "trato"]: await foto(s)
		j._salta()
		j.dlg.ops[0][1].call()
		j._salta()
		if not j.dlg.is_empty(): j.dlg.ops[0][1].call()
	print("BIEN, capturas: ", n)
	get_tree().quit()

func _w(k: int) -> void:
	for i in k: await get_tree().process_frame

func camina(x: float) -> void:
	j.meta = {x = x}
	Partida.E.x = x - 6
	await _w(1)
	for z in j._puntos():
		if z.x == x: z.f.call()
	await _w(1)

func pulsa(texto: String, donde: Node = null) -> void:
	j._salta()
	await _w(2)
	for b in (donde if donde else j).find_children("*", "Button", true, false):
		if b.is_visible_in_tree() and b.text.begins_with(texto):
			b.pressed.emit()
			await _w(1)
			return
	push_error("No está el botón " + texto)
	get_tree().quit(1)

func foto(nombre: String) -> void:
	await _w(4)
	if j.dlg and nombre != "final": j._salta()
	RenderingServer.render_loop_enabled = true
	await _w(3)
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%02d_%s.png" % [carpeta, n, nombre])
	RenderingServer.render_loop_enabled = false
	n += 1
