class_name Corcho
extends Control
## Tablero de fichas con hilos. Guarda posiciones e hilos en la partida.

var mundo: Mundo
var fichas := {}
var elegida := ""

func _init(m: Mundo) -> void:
	mundo = m
	custom_minimum_size.y = 545
	size_flags_vertical = Control.SIZE_EXPAND_FILL
	clip_contents = true

func _ready() -> void:
	await get_tree().process_frame
	var l := []
	for x in Partida.C.gente: l.append(["g%d" % x.i, x])
	for p in Partida.halladas(): l.append([p.id, p])
	var cols := maxi(3, int(size.x / 152))
	for i in l.size():
		var id: String = l[i][0]
		var j := i - 6
		var pos: Vector2 = Partida.E.pos.get(id, Vector2((i + .5) / 6 - .05, .03 + (i % 2) * .04) if i < 6 else Vector2(((j % cols) + .12) / cols, .33 + (j / cols) * .25 + (j % 2) * .03))
		_ficha(id, l[i][1], i, pos)
	queue_redraw()

func _ficha(id: String, d: Dictionary, i: int, pos: Vector2) -> void:
	var foto := id.begins_with("g")
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", Estilo.caja(Color("fbf6ea"), Vector4(4, 20, 4, 8) if foto else Vector4(8, 20, 8, 8)))
	p.custom_minimum_size.x = 104 if foto else 138
	p.mouse_default_cursor_shape = Control.CURSOR_DRAG
	if foto:
		var r := Retrato.new(mundo, d, 96)
		var n := Estilo.texto("[center]%s[/center]" % Estilo.esc(d.corto), 20)
		p.add_child(Estilo.columna([r, n], 0))
		if Partida.E.desc.get(d.i, false): p.modulate.a = .42
	else:
		var t: String = Caso.may(Datos.sitios[d.sitio].n) if d.tipo == "registro" else d.texto if d.texto.length() <= 74 else d.texto.left(72) + "…"
		p.add_child(Estilo.columna([Estilo.texto(Estilo.negrita(Estilo.esc(d.titulo), 21), 17), Estilo.texto(Estilo.esc(t), 17)], 1))
	var ch := Button.new()
	ch.flat = true
	ch.focus_mode = FOCUS_NONE
	ch.custom_minimum_size = Vector2(30, 30)
	ch.size = Vector2(30, 30)
	ch.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	ch.draw.connect(func():
		ch.draw_circle(Vector2(15, 15), 8, Color("7a1c26"))
		ch.draw_circle(Vector2(15, 15), 6, Color("e8505a")))
	ch.pressed.connect(_chincheta.bind(id))
	var n := Control.new()
	n.mouse_filter = MOUSE_FILTER_IGNORE
	n.rotation_degrees = (i * 37) % 7 - 3
	add_child(n)
	n.add_child(p)
	n.add_child(ch)
	ch.position = Vector2(p.custom_minimum_size.x / 2 - 15, -10)
	fichas[id] = n
	_coloca(id, pos)
	p.gui_input.connect(func(e):
		if e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT:
			if e.pressed: move_child(n, -1)
			else: Partida.guarda()
		elif e is InputEventMouseMotion and e.button_mask & MOUSE_BUTTON_MASK_LEFT:
			_coloca(id, (n.position + e.relative.rotated(n.rotation)) / size)
			queue_redraw())

func _coloca(id: String, pos: Vector2) -> void:
	pos = pos.clamp(Vector2(0, .015), Vector2(.92, .86))
	Partida.E.pos[id] = pos
	fichas[id].position = pos * size

func _chincheta(id: String) -> void:
	if elegida == "": elegida = id
	else:
		if elegida != id: Partida.E.hilos.append([elegida, id])
		elegida = ""
		Partida.guarda()
	queue_redraw()

func _punta(id: String) -> Vector2:
	var n: Control = fichas[id]
	return n.position + Vector2(n.get_child(0).custom_minimum_size.x / 2, 5).rotated(n.rotation)

func _curva(h: Array) -> PackedVector2Array:
	var a := _punta(h[0])
	var b := _punta(h[1])
	var m := (a + b) / 2 + Vector2(0, 22)
	var l := PackedVector2Array()
	for i in 17: l.append(a.lerp(m, i / 16.0).lerp(m.lerp(b, i / 16.0), i / 16.0))
	return l

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color("b98a58"))
	for y in range(0, int(size.y), 9):
		for x in range(0, int(size.x), 9): draw_rect(Rect2(x + 3, y + 3, 3, 3), Color("a87846"))
	draw_rect(Rect2(Vector2(5, 5), size - Vector2(10, 10)), Color("6a4030"), false, 10)
	if elegida != "": draw_circle(_punta(elegida), 16, Color("c02733"), false, 3)
	# Los hilos van por encima de las fichas
	if _hilos == null:
		_hilos = Control.new()
		_hilos.mouse_filter = MOUSE_FILTER_IGNORE
		_hilos.set_anchors_preset(PRESET_FULL_RECT)
		_hilos.z_index = 1
		_hilos.draw.connect(func():
			for h in Partida.E.hilos:
				if fichas.has(h[0]) and fichas.has(h[1]): _hilos.draw_polyline(_curva(h), Color("c02733"), 3, true))
		add_child.call_deferred(_hilos)
	_hilos.queue_redraw()
var _hilos: Control

func _gui_input(e: InputEvent) -> void:
	if not (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT): return
	for i in Partida.E.hilos.size():
		var h: Array = Partida.E.hilos[i]
		if not (fichas.has(h[0]) and fichas.has(h[1])): continue
		var l := _curva(h)
		for k in 16:
			if Geometry2D.get_closest_point_to_segment(e.position, l[k], l[k + 1]).distance_to(e.position) < 8:
				Partida.E.hilos.remove_at(i)
				Partida.guarda()
				queue_redraw()
				return
