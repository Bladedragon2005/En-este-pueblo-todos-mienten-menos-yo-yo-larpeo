extends Control
## El juego: título, bucle, controles, conversaciones y reconstrucción final.

enum {TITULO, JUEGO, FINAL, DUELO}

var mundo := Mundo.new()
var modo := TITULO
var hoja: Hoja
var pantalla: TextureRect
var hud: Control
var eti: PanelContainer
var boc: PanelContainer ## bocadillo de quien está más cerca en la calle
var titulo: Control
var informe: PanelContainer
var ajustes: PanelContainer
var velo: ColorRect
var p := {}           ## piezas sueltas de la interfaz

var dlg := {}         ## conversación abierta: x, texto, n, ops, nervio
var rep := {}         ## reconstrucción: escenas, i, t
var meta := {}        ## adónde camina: x, f
var dir := 1
var anda := false
var cerca := {}
var nadie := {}         ## sombra que huye en el modo historia: x, v
var vida := Vida.new()  ## vecinos en la calle
var tiembla := 0.0
var opciones := false  ## el menú de entrada enseña temática y dificultad
var gato := {x = 700.0, v = 0.0}

func _ready() -> void:
	theme = Estilo.tema()
	set_anchors_preset(PRESET_FULL_RECT)
	get_window().min_size = Vector2i(960, 540)
	get_window().title = "Liar's Town"
	mundo.mejorado = Partida.ajustes.mejorado
	add_child(mundo)
	_monta()
	pon_pantalla_completa(Partida.ajustes.completa and not Partida.prueba)
	inicio()

# ---------- montaje de la interfaz ----------
func _lleno(c: Control, en_: Control = self) -> Control:
	en_.add_child(c)
	c.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	return c

func _monta() -> void:
	var f := ColorRect.new()
	f.color = Estilo.NOCHE
	_lleno(f)
	pantalla = TextureRect.new()
	pantalla.texture = mundo.get_texture()
	pantalla.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pantalla.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	pantalla.material = ShaderMaterial.new()
	pantalla.material.shader = load("res://guiones/pantalla.gdshader")
	pantalla.material.set_shader_parameter("dibujo", mundo.get_texture())
	pantalla.gui_input.connect(_clic_mundo)
	_lleno(pantalla)
	_monta_bocadillo()
	eti = PanelContainer.new()
	eti.add_theme_stylebox_override("panel", Estilo.caja(Estilo.PAPEL, Vector4(10, 3, 10, 5)))
	eti.mouse_filter = MOUSE_FILTER_IGNORE
	p.eti = Label.new()
	eti.add_child(p.eti)
	add_child(eti)
	_monta_hud()
	_monta_dialogo()
	titulo = Control.new()
	titulo.mouse_filter = MOUSE_FILTER_IGNORE
	_lleno(titulo)
	informe = PanelContainer.new()
	informe.add_theme_stylebox_override("panel", Estilo.caja(Estilo.PAPEL, Vector4(28, 28, 28, 28), false, 4))
	informe.draw.connect(_marco.bind(informe))
	add_child(informe)
	velo = ColorRect.new()
	velo.color = Color("070714b8")
	velo.gui_input.connect(func(e):
		if e is InputEventMouseButton and e.pressed and not hoja.fija: cierra())
	_lleno(velo)
	hoja = Hoja.new(self)
	add_child(hoja)
	_monta_ajustes()
	velo.hide()
	hoja.hide()

func _monta_bocadillo() -> void:
	boc = PanelContainer.new()
	boc.add_theme_stylebox_override("panel", Estilo.caja(Estilo.PAPEL, Vector4(12, 6, 12, 8), false, 3))
	boc.mouse_filter = MOUSE_FILTER_IGNORE
	p.boc = Label.new()
	p.boc.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p.boc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	p.boc.add_theme_constant_override("line_spacing", 0)
	boc.add_child(p.boc)
	boc.draw.connect(func(): # el pico
		var o := Vector2(floorf(boc.size.x / 2) - 5, boc.size.y + 3)
		boc.draw_rect(Rect2(o + Vector2(-3, 0), Vector2(16, 8)), Estilo.TINTA)
		boc.draw_rect(Rect2(o + Vector2(0, 8), Vector2(10, 3)), Estilo.TINTA)
		boc.draw_rect(Rect2(o, Vector2(10, 8)), Estilo.PAPEL))
	add_child(boc)

func _monta_hud() -> void:
	hud = Control.new()
	hud.mouse_filter = MOUSE_FILTER_IGNORE
	_lleno(hud)
	var h := HBoxContainer.new()
	h.mouse_filter = MOUSE_FILTER_IGNORE
	h.add_theme_constant_override("separation", 8)
	hud.add_child(h)
	h.set_anchors_and_offsets_preset(PRESET_TOP_WIDE, PRESET_MODE_MINSIZE, 12)
	var caja := PanelContainer.new()
	caja.add_theme_stylebox_override("panel", Estilo.caja(Estilo.PAPEL, Vector4(14, 5, 14, 8)))
	caja.custom_minimum_size.x = 330
	caja.size_flags_vertical = SIZE_SHRINK_BEGIN
	p.reloj = Estilo.titulo("", 34)
	p.reloj.autowrap_mode = TextServer.AUTOWRAP_OFF
	p.donde = Label.new()
	p.donde.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	p.donde.size_flags_horizontal = SIZE_EXPAND_FILL
	p.donde.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	p.donde.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var r := HBoxContainer.new()
	r.add_child(p.reloj)
	r.add_child(p.donde)
	p.barra = ProgressBar.new()
	p.barra.show_percentage = false
	p.barra.max_value = 1
	p.barra.step = 0
	p.barra.custom_minimum_size.y = 5
	p.barra.add_theme_stylebox_override("background", Estilo.caja(Estilo.BOTON, Vector4()))
	p.barra.add_theme_stylebox_override("fill", Estilo.caja(Estilo.ROJO, Vector4()))
	p.objetivo = Label.new()
	p.objetivo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	p.objetivo.add_theme_constant_override("line_spacing", -4)
	caja.add_child(Estilo.columna([r, p.barra, p.objetivo], 4))
	h.add_child(caja)
	p.pistas = Estilo.boton("Libreta", func(): _abre_libreta())
	p.consejo = Estilo.boton("Consejo", func(): _pide_consejo())
	var esp := Control.new()
	esp.size_flags_horizontal = SIZE_EXPAND_FILL
	esp.mouse_filter = MOUSE_FILTER_IGNORE
	for b in [Estilo.boton("El caso", func():
			if dlg.is_empty(): _abre(hoja.parte)), p.pistas, Estilo.boton("Mapa", func(): _abre_libreta("mapa")), p.consejo, esp,
			Estilo.boton("Ajustes", func(): ajustes.visible = not ajustes.visible), Estilo.boton("Salir", inicio), Estilo.boton("Acusar", func():
			if dlg.is_empty(): _abre(hoja.acusa), true)]:
		b.size_flags_vertical = SIZE_SHRINK_BEGIN
		h.add_child(b)
	Partida.cambio.connect(_pinta_hud)

func _monta_dialogo() -> void:
	p.dlg = PanelContainer.new()
	p.dlg.add_theme_stylebox_override("panel", Estilo.caja(Estilo.PAPEL, Vector4(16, 16, 16, 16), false, 4))
	p.dlg.gui_input.connect(func(e):
		if e is InputEventMouseButton and e.pressed: _salta())
	p.dlg.draw.connect(_marco.bind(p.dlg))
	var h := HBoxContainer.new()
	h.mouse_filter = MOUSE_FILTER_PASS
	h.add_theme_constant_override("separation", 18)
	p.cara = Retrato.new(mundo, {cuerpo = "clasico/40_0"}, 192)
	p.cara.vivo = true
	h.add_child(p.cara)
	p.quien = Estilo.titulo("", 28)
	p.texto = Label.new()
	p.texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	p.texto.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	p.texto.add_theme_font_size_override("font_size", 23)
	p.texto.custom_minimum_size.y = 80
	p.ops = Estilo.fila([])
	p.ops.custom_minimum_size.y = 44
	p.ag = ProgressBar.new()
	p.ag.show_percentage = false
	p.ag.max_value = 1
	p.ag.step = 0
	p.ag.custom_minimum_size.y = 8
	p.ag.add_theme_stylebox_override("background", Estilo.caja(Estilo.BOTON, Vector4()))
	p.ag.add_theme_stylebox_override("fill", Estilo.caja(Estilo.ROJO, Vector4()))
	h.add_child(Estilo.columna([p.quien, p.ag, p.texto, p.ops], 6))
	p.dlg.add_child(h)
	add_child(p.dlg)
	p.dlg.hide()

## Segundo filo de papel alrededor del borde oscuro
func _marco(c: Control) -> void: c.draw_rect(Rect2(Vector2(-6, -6), c.size + Vector2(12, 12)), Estilo.PAPEL, false, 4)

func _monta_ajustes() -> void:
	ajustes = PanelContainer.new()
	ajustes.add_theme_stylebox_override("panel", Estilo.caja(Estilo.PAPEL, Vector4(18, 14, 18, 16), false, 4))
	add_child(ajustes)
	ajustes.set_anchors_and_offsets_preset(PRESET_TOP_RIGHT)
	var l := []
	for b in [["Musica", "Música"], ["Efectos", "Lluvia y efectos"]]:
		var n := Label.new()
		var s := HSlider.new()
		s.max_value = 100
		s.step = 5
		s.focus_mode = FOCUS_NONE
		s.custom_minimum_size = Vector2(290, 28)
		var pon := func(v: float):
			Sonido.pon_volumen(b[0], int(v))
			n.text = "%s: %s" % [b[1], "%d %%" % v if v else "apagado"]
		s.value = Sonido.volumen[b[0]]
		pon.call(s.value)
		s.value_changed.connect(pon)
		s.drag_ended.connect(func(_c):
			Partida.ajustes.volumen = Sonido.volumen.duplicate()
			Partida.guarda_ajustes()
			if b[0] == "Efectos": Sonido.toca("pista"))
		l.append(Estilo.columna([n, s], 2))
	p.b_completa = Estilo.boton("", func(): pon_pantalla_completa(not Partida.ajustes.completa))
	p.b_luces = Estilo.boton("", func(): pon_luces(not mundo.mejorado))
	l += [p.b_completa, p.b_luces, Estilo.texto(Estilo.gris("F11 cambia la pantalla completa. F4 enciende y apaga las luces mejoradas."), 19)]
	ajustes.add_child(Estilo.columna(l, 10))
	ajustes.hide()
	pon_luces(mundo.mejorado)

func pon_pantalla_completa(si: bool) -> void:
	Partida.ajustes.completa = si
	Partida.guarda_ajustes()
	p.b_completa.text = "Pantalla completa: " + ("sí" if si else "no")
	if not Partida.prueba: get_window().mode = Window.MODE_FULLSCREEN if si else Window.MODE_WINDOWED

func pon_luces(si: bool) -> void:
	mundo.mejorado = si
	Partida.ajustes.mejorado = si
	Partida.guarda_ajustes()
	pantalla.material.set_shader_parameter("brillo", 1.5 if si else 0.0)
	p.b_luces.text = "Luces mejoradas: " + ("sí" if si else "no")

# ---------- título ----------
func inicio() -> void:
	modo = TITULO
	opciones = false
	dlg = {}
	rep = {}
	for c in [hud, p.dlg, informe, eti, ajustes]: c.hide()
	cierra()
	_pinta_titulo()
	titulo.show()

func _pinta_titulo() -> void:
	Datos.pon_tema(Partida.ajustes.tema, int(Time.get_unix_time_from_system() / 60))
	mundo.nueva_calle(0)
	Sonido.lluvia(.11)
	Estilo.vacia(titulo)
	var deg := TextureRect.new()
	var g := Gradient.new()
	g.offsets = [.12, .38, .66]
	g.colors = [Color("0b0e22"), Color("0b0e22c0"), Color("0b0e2200")]
	deg.texture = GradientTexture2D.new()
	deg.texture.gradient = g
	deg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	deg.mouse_filter = MOUSE_FILTER_IGNORE
	_lleno(deg, titulo)
	var hijos := _opciones() if opciones else _menu()
	var col := Estilo.columna(hijos, 12 if opciones else 31)
	col.alignment = BoxContainer.ALIGNMENT_CENTER
	titulo.add_child(col)
	col.set_anchors_and_offsets_preset(PRESET_LEFT_WIDE)
	col.offset_left = 82
	col.offset_right = 722
	_pinta_diario()

func _menu() -> Array:
	var letra := Estilo.tema().get_font("titulo", "Label")
	var t := Estilo.titulo("Liar's\nTown", 176, Estilo.PAPEL)
	t.autowrap_mode = TextServer.AUTOWRAP_OFF
	t.add_theme_constant_override("line_spacing", int(123 - letra.get_height(176)))
	t.add_theme_color_override("font_shadow_color", Estilo.ROJO)
	for k in ["shadow_offset_x", "shadow_offset_y"]: t.add_theme_constant_override(k, 6)
	t.position.y = (123 - letra.get_height(176)) / 2
	var h := Control.new() # las letras se salen de su línea, como en la web
	h.custom_minimum_size.y = 246
	h.add_child(t)
	var l := []
	var antes := Partida.pendiente()
	if antes: l.append(Estilo.entrada("Seguir el caso", "¿Quién mató a %s?" % _victima(antes), func(): empieza(antes.semilla, antes)))
	l.append(Estilo.entrada("Caso nuevo", "%s, %s" % [Datos.nombre_tema(Partida.ajustes.tema), Partida.DIFICULTAD[Partida.ajustes.dificultad].n.to_lower()], func(): empieza(randi_range(1, 99999))))
	var d := Estilo.entrada("Caso diario", " ", func(): juega_dia(Diario.hoy()))
	p.nota_diario = d.get_child(0)
	p.nota_diario.add_to_group("falta")
	l.append(d)
	l.append(Estilo.entrada("Modo historia", Historia.estado(), abre_historia))
	l.append(Estilo.entrada("Temática y dificultad", "", func(): _pon_opciones(true)))
	p.menu = l
	var pie := Estilo.fila([Estilo.enlace("Calendario", func(): _abre(hoja.diario)),
		Estilo.enlace("Álbum", func(): _abre(hoja.album.bind(Partida.ajustes.tema if Partida.ajustes.tema else "anime"))), Estilo.enlace("Carrera", func(): _abre(hoja.carrera)),
		Estilo.enlace("Ajustes", func(): ajustes.visible = not ajustes.visible), Estilo.enlace("Salir del juego", func(): get_tree().quit())], 4)
	return [h, Estilo.columna(l, 4), pie]

## Nombre de la víctima de una partida guardada. Rehace el caso, así que se recuerda.
var _victimas := {}
func _victima(e: Dictionary) -> String:
	var k := [e.semilla, e.tema]
	if not _victimas.has(k):
		Datos.pon_tema(e.tema, e.semilla)
		_victimas[k] = Caso.crea(e.semilla).victima.nombre
		Datos.pon_tema(Partida.ajustes.tema, int(Time.get_unix_time_from_system() / 60))
	return _victimas[k]

## Flechas arriba y abajo, dando la vuelta al llegar al final
func _mueve_menu(v: int) -> void:
	var l: Array = p.menu
	var i := l.find(get_viewport().gui_get_focus_owner())
	l[(0 if v > 0 else -1) if i < 0 else (i + v + l.size()) % l.size()].grab_focus()

func _pon_opciones(si: bool) -> void:
	opciones = si
	_pinta_titulo()

func _opciones() -> Array:
	var pon := func(k: String, v) -> void:
		Partida.ajustes[k] = v
		Partida.guarda_ajustes()
		if k == "tema": mundo.fundido = 1
		_pinta_titulo()
	var temas := func(claves: Array) -> Control: return Estilo.fila(claves.map(func(k): return Estilo.opcion(Datos.nombre_tema(k), k == Partida.ajustes.tema, func(): pon.call("tema", k))))
	var dif := []
	for k in Partida.DIFICULTAD: dif.append(Estilo.tarjeta(Partida.DIFICULTAD[k].n, Partida.DIFICULTAD[k].cambia, k == Partida.ajustes.dificultad, func(): pon.call("dificultad", k)))
	var dice := func(s: String, alto: int) -> Control:
		var l := Estilo.texto(s, 21, Estilo.BOTON)
		l.custom_minimum_size = Vector2(640, alto)
		l.size_flags_horizontal = SIZE_SHRINK_BEGIN
		return l
	var rotulo := Label.new()
	rotulo.text = "Jugar un caso por su número"
	rotulo.add_theme_color_override("font_color", Estilo.PAPEL)
	rotulo.custom_minimum_size.y = 44
	rotulo.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var num := LineEdit.new()
	num.max_length = 9
	num.custom_minimum_size = Vector2(150, 44)
	var abre_num := func(_x = ""):
		var n := num.text.strip_edges().to_int()
		if n > 0: empieza(n)
		else: num.grab_focus()
	num.text_submitted.connect(abre_num)
	var aire := Control.new()
	return [Estilo.titulo("Temática", 40, Estilo.PAPEL), Estilo.titulo("Vecinos de Liar's Town", 20, Estilo.BOTON), temas.call(Datos.PROPIAS),
		Estilo.titulo("Personajes conocidos", 20, Estilo.BOTON), temas.call(Datos.CONOCIDAS), dice.call(Datos.LEMAS[Partida.ajustes.tema], 34),
		Estilo.titulo("Dificultad", 40, Estilo.PAPEL), Estilo.rejilla(3, dif, 8), dice.call("El crimen y las pistas no cambian.\nEl caso diario siempre es del Multiverso y en Normal.", 58),
		Estilo.fila([rotulo, num, Estilo.boton("Abrir", abre_num)]), aire, Estilo.fila([Estilo.boton("Listo", func(): _pon_opciones(false), true)])]

# ---------- caso diario ----------
## Si el de ese día está a medias, se sigue donde estaba
func juega_dia(k: int) -> void:
	if k > Diario.hoy(): return
	empieza(k, Partida.pendiente() if Diario.a_medias(k) else {}, k)

func _pinta_diario() -> void:
	var s := Diario.estado(Diario.hoy())
	if is_instance_valid(p.get("nota_diario")): p.nota_diario.set_meta("antes", (Caso.may(s) + ". " if s else "") + "Siguiente en ")
	_reloj_diario(true)

var _seg := -1
var _hoy := 0
## Pone al día todas las cuentas atrás que haya a la vista
func _reloj_diario(ya := false) -> void:
	var s := Diario.segundos()
	if s == _seg and not ya: return
	_seg = s
	for l in get_tree().get_nodes_in_group("falta"): l.text = l.get_meta("antes", "") + Diario.falta() + l.get_meta("tras", "")
	var h := Diario.hoy()
	if h == _hoy: return
	var primera := _hoy == 0
	_hoy = h
	if primera: return
	_pinta_diario()
	if hoja.visible and hoja.mes: hoja.diario()

# ---------- modo historia ----------
func abre_historia() -> void:
	if Partida.historia.is_empty():
		await _un_momento()
		Partida.historia = Historia.plan(randi_range(1, 99999))
		Partida.guarda_historia()
	_abre(hoja.historia)

func juega_historia() -> void:
	var H: Dictionary = Partida.historia
	empieza(H.sem[H.cap], Partida.capitulo_pendiente(), 0, H.cap)

func pasa_capitulo() -> void:
	Partida.historia.cap += 1
	Partida.guarda_historia()
	juega_historia()

func repite_capitulo() -> void:
	await _un_momento()
	Historia.otro(Partida.historia)
	Partida.guarda_historia()
	juega_historia()

func nueva_historia() -> void:
	await _un_momento()
	Partida.historia = Historia.plan(randi_range(1, 99999))
	Partida.guarda_historia()
	juega_historia()

## Buscar casos puede tardar un poco: se avisa y se espera a que el aviso esté en pantalla
func _un_momento() -> void:
	informe.hide()
	_abre(hoja.un_momento)
	for i in 5: await get_tree().process_frame

func _voz_de_nadie() -> void:
	var E: Dictionary = Partida.E
	E.nadie = true
	meta = {}
	nadie = {x = E.x + (-150 if E.x > Mundo.LARGO / 2.0 else 150), v = 0}
	Sonido.toca("mal")
	var t := Historia.frase("voz")
	Partida.apunta_extra("Nadie", t)
	_dice({}, t, [], {titulo = "Nadie"})

# ---------- partida ----------
func empieza(semilla: int, antes := {}, dia := 0, his := -1) -> void:
	Partida.empieza(semilla, antes, dia, his)
	nadie = {}
	vida.saca_gente()
	mundo.nueva_calle(semilla)
	modo = JUEGO
	titulo.hide()
	informe.hide()
	ajustes.hide()
	hud.show()
	dlg = {}
	meta = {}
	mundo.oscuro = 0
	mundo.trueno = 0
	cierra()
	mundo.cam = clampf(Partida.E.x - 240, 0, Mundo.LARGO - 480)
	Sonido.lluvia(.035 if Partida.E.lugar in range(6) else .11)
	_pinta_hud()
	if not Partida.E.duelo.is_empty(): duelo()
	elif antes.is_empty():
		Partida.conoce(Partida.C.victima)
		_abre(hoja.parte)
	elif Partida.sin_tiempo(): _tarde()

func _pinta_hud() -> void:
	if modo != JUEGO: return
	var E: Dictionary = Partida.E
	p.reloj.text = "Sin prisa" if E.dif == "tranquilo" else Partida.reloj()
	p.barra.value = 1 - E.min / float(Partida.fin_min())
	p.donde.text = Partida.C.pueblo if E.lugar < 0 else Caso.may(Datos.sitios[E.lugar].n)
	p.objetivo.text = Partida.objetivo()
	p.consejo.visible = E.dif != "experto"
	p.pistas.text = "Libreta (%d)" % (Partida.halladas().size() + Partida.testigos().size())

func _abre(f: Callable) -> void:
	get_viewport().gui_release_focus() # que Intro no pulse un botón del menú que ha quedado debajo
	velo.show()
	ajustes.hide()
	f.call()

func cierra() -> void:
	velo.hide()
	hoja.hide()
	if modo == JUEGO and dlg.is_empty(): _tarde()

func _abre_libreta(pest := "") -> void:
	if modo != JUEGO or not dlg.is_empty(): return
	if hoja.visible and (pest == "" or hoja.pestana == pest): cierra()
	else: _abre(hoja.libreta.bind(pest))

func _pide_consejo() -> void:
	if modo == JUEGO and dlg.is_empty() and Partida.E.dif != "experto": _abre(hoja.consejo)

func _tarde() -> bool:
	if Partida.E.is_empty() or not Partida.sin_tiempo() or not Partida.E.fin.is_empty() or not Partida.E.duelo.is_empty(): return false
	_dice({}, "Son las %s. El tren silba en la estación y la gente empieza a recoger. Tienes que acusar a alguien ahora." % Partida.hora_fin(), [["Acusar", func():
		_calla(false)
		_abre(hoja.acusa)]])
	return true

func entra(l: int) -> void:
	Partida.E.lugar = l
	Partida.E.x = 50.0
	_cruza(.035 if l < 6 else .11)

func _sale() -> void:
	Partida.E.x = float(Mundo.cx(Partida.E.lugar))
	Partida.E.lugar = -1
	mundo.cam = clampf(Partida.E.x - 240, 0, Mundo.LARGO - 480)
	_cruza(.11)

func _cruza(ruido: float) -> void:
	meta = {}
	mundo.fundido = 1
	Sonido.toca("puerta")
	Sonido.lluvia(ruido)
	Partida.guarda()
	_pinta_hud()

# ---------- conversación ----------
func _dice(x: Dictionary, texto: String, ops := [], o := {}) -> void:
	dlg = {x = x, texto = texto, n = 0.0, ops = ops if ops else [["Seguir", _calla]], puestas = false}
	p.cara.visible = not x.is_empty()
	if x: p.cara.x = x
	p.cara.nervio = o.get("nervio", false)
	p.quien.text = "%s, %s" % [x.nombre, x.oficio] if x else o.get("titulo", "")
	p.quien.visible = p.quien.text != ""
	p.texto.text = texto
	var largo: bool = o.get("largo", false)
	dlg.largo = largo
	p.texto.custom_minimum_size.y = 26 if largo else 80
	p.ag.visible = o.has("ag")
	if o.has("ag"): create_tween().tween_property(p.ag, "value", float(o.ag), .5)
	p.texto.visible_characters = 0
	Estilo.vacia(p.ops)
	p.dlg.show()
	_coloca_dialogo()

func _coloca_dialogo() -> void:
	p.dlg.size = Vector2(minf(980, size.x - 24), 0)
	p.dlg.position = Vector2(floorf((size.x - p.dlg.size.x) / 2), 82 if hud.visible else 20)

func _calla(mira := true) -> void:
	dlg = {}
	p.dlg.hide()
	if mira: _tarde()

func _salta() -> bool:
	if dlg.is_empty() or dlg.puestas: return false
	dlg.n = float(dlg.texto.length())
	p.texto.visible_characters = -1
	_pon_ops()
	return true

func _pon_ops() -> void:
	dlg.puestas = true
	for o in dlg.ops:
		var b := Estilo.boton(o[0], o[1], o.size() > 2)
		if dlg.largo: Estilo.renglon(b, p.ops.size.x)
		p.ops.add_child(b)

func habla(x: Dictionary, texto := "") -> void:
	var C: Caso = Partida.C
	if not Partida.E.habl.has(x.i): Partida.E.habl[x.i] = {}
	var h: Dictionary = Partida.E.habl[x.i]
	var primera := not h.has("ya")
	h.ya = 1
	Partida.guarda()
	Partida.conoce(x)
	var vuelve := [["Volver", func(): habla(x, "¿Algo más?")]]
	var ops := [["Repíteme dónde estuviste" if h.has("ruta") else "¿Dónde estuviste anoche? (10 min)", func():
		if not h.has("ruta"):
			h.ruta = 1
			Partida.gasta(10)
			Sonido.toca("pista")
		var l := []
		for s in 5: l.append("%s%s: %s. %s." % [Datos.base.horas[s], " (hora del crimen)" if s == C.hora and Partida.sabe_hora() else "", Caso.en(x.dice[s]), Partida.vistos(x, s)])
		_dice(x, "\n".join(l), vuelve)],
	["¿Qué se contaba del resto?" if h.has("rumor") else "¿Qué se cuenta del resto? (10 min)", func():
		if not h.has("rumor"):
			h.rumor = 1
			Partida.gasta(10)
			Sonido.toca("pista")
		var l := []
		for j in x.sabe:
			Partida.descubre(C.gente[j].vinculo)
			l.append(C.chisme(C.gente[j]))
		_dice(x, " ".join(l) + " Pero yo no te he dicho nada.", vuelve)]]
	var vi := C.vinculos(x)
	if vi: ops.append(["¿Con quién tienes historia aquí?", func():
		if not h.has("vinculo"):
			h.vinculo = 1
			Partida.guarda()
			Sonido.toca("pista")
		for v in vi: Partida.descubre(v)
		_dice(x, "\n".join(vi.map(func(v): return v.texto + ".")) + "\nPero eso no me convierte en culpable de nada.", vuelve)])
	if h.has("ruta"): ops.append(["Eso es mentira", func(): _abre(hoja.enfrenta.bind(x)), true])
	ops.append(["Marcharse", _calla])
	if texto == "": texto = x.temple + (" Te fijas: es %s." % Partida.rasgos(x) if primera else "")
	_dice(x, texto, ops, {nervio = Partida.E.rotas.has(x.i)})

func desmonta(x: Dictionary, s: int, prueba: Dictionary) -> void:
	velo.hide()
	hoja.hide()
	var C: Caso = Partida.C
	if not C.contradice(x.i, s, prueba):
		Partida.E.fallos += 1
		Partida.gasta(20)
		Sonido.toca("mal")
		_dice(x, "¿Y eso qué tiene que ver? Me estás haciendo perder el tiempo, y a ti también.", [["Volver", func(): habla(x, "¿Algo más?")]])
		return
	Partida.E.rotas[x.i] = s
	Partida.gasta(10)
	Sonido.toca("golpe")
	mundo.trueno = 1
	_dice(x, "…Me habré equivocado de hora. Salí a dar un paseo. ¿Desde cuándo es delito pasear? No, no me vio nadie. Y no pienso decir nada más." if x.i == C.culpable
		else "Está bien, mentí. A las %s estaba %s. %s. Si buscas bien allí, verás que es verdad." % [Datos.base.horas[s], Caso.en(x.ruta[s]), x.secreto],
		[["Apuntarlo", func(): habla(x, "¿Contento?")]], {nervio = true})

## Antes de anotar una prueba hay que encontrarla con la lupa
func registra(k: int, vista := false) -> void:
	var E: Dictionary = Partida.E
	var l: int = E.lugar
	var id := "%d-%d" % [l, k]
	var ya: bool = E.visto.has(id)
	var ps := Partida.C.pruebas.filter(func(q): return q.sitio == l and q.rincon == k)
	if ps and not ya and not vista:
		_calla(false)
		_abre(hoja.lupa.bind(ps, Datos.sitios[l].rincones[k], func():
			cierra()
			registra(k, true)))
		return
	if not ya:
		E.visto[id] = 1
		Partida.gasta(10)
		Sonido.toca("pista" if ps else "paso")
	var nada: String = ["Polvo, telarañas y nada que sirva.", "Lo miras dos veces. Nada fuera de lugar.", "Alguien lo ha usado hace poco, pero no cuenta nada nuevo."][(l + k) % 3]
	var ops := [["Seguir", _calla]]
	for j in 3:
		if not E.visto.has("%d-%d" % [l, j]):
			ops.append(["Registrar: %s (10 min)" % Datos.sitios[l].rincones[j].to_lower(), func():
				E.x = float(Mundo.PUES[j])
				registra(j)])
			break
	var tarjeta := ""
	if E.his >= 0 and l == Partida.C.lugar and k == 0 and not ya:
		var t := Historia.frase("tarj")
		Partida.apunta_extra("Una tarjeta de Nadie", "«%s»" % t)
		tarjeta = "\nDebajo hay una tarjeta: «%s»" % t
	_dice({}, " ".join(ps.map(func(q): return q.texto)) + tarjeta if ps else nada, ops, {titulo = Datos.sitios[l].rincones[k] + (" (ya registrado)" if ya else "")})

# ---------- sucesos de la noche: tres por caso, y nunca mienten ----------
func suceso(cual := "") -> void:
	var E: Dictionary = Partida.E
	var i: int = E.sucesos
	E.sucesos += 1
	meta = {}
	Partida.guarda()
	if cual == "": cual = Azar.new(Partida.C.semilla * 31 + 7).mezcla(["nota", "apagon", "gato", "testigo", "trato"])[i]
	call("_suceso_" + cual, Azar.new(Partida.C.semilla * 31 + i + 20))

func _suceso_nota(q: Azar) -> void:
	var x: Dictionary = q.elige(Partida.C.gente)
	var t := Partida.C.chisme(x)
	Partida.descubre(x.vinculo)
	Partida.apunta_extra("Nota anónima", t)
	_dice({}, "Alguien ha metido un papel en tu bolsillo. La letra es de otra persona y no lleva firma.\n«%s»" % t, [], {titulo = "Una nota anónima"})

func _suceso_apagon(_q: Azar) -> void:
	mundo.oscuro = 28
	mundo.trueno = 1
	Sonido.toca("golpe")
	Partida.gana(20)
	_dice({}, "Se va la luz en todo %s. Un farolero te presta su linterna y te enseña un atajo.%s" % [Partida.C.pueblo, "" if Partida.E.dif == "tranquilo" else " Ganas 20 minutos."], [], {titulo = "Apagón"})

func _suceso_gato(q: Azar) -> void:
	for r in q.mezcla(Partida.C.pruebas):
		if Partida.E.visto.has("%d-%d" % [r.sitio, r.rincon]): continue
		var S: Dictionary = Datos.sitios[r.sitio]
		var que: String = S.rincones[r.rincon].to_lower()
		Partida.apunta_extra("El gato", "El gato negro se sentó delante de esto, %s: %s." % [Caso.en(r.sitio), que])
		Sonido.toca("gato")
		_dice({}, "El gato negro del pueblo te espera en la puerta. Le sigues hasta %s y se sienta delante de un sitio: %s. Maúlla una vez y se marcha." % [S.n, que], [], {titulo = "El gato sabe algo"})
		return
	_suceso_testigo(q)

func _suceso_testigo(_q: Azar) -> void:
	var C: Caso = Partida.C
	var t := "A las %s, %s seguía con vida %s." % [Datos.base.horas[C.hora - 1], C.victima.corto, Caso.en(C.victima.ruta[C.hora - 1])]
	Partida.apunta_extra("Testigo de paso", t)
	_dice({}, "Una persona mayor te para por la calle. «No quiero líos, pero lo vi con mis propios ojos. %s» Y se va sin decir su nombre." % t, [], {titulo = "Un testigo de paso"})

func _suceso_trato(q: Azar) -> void:
	var x: Dictionary = q.elige(Partida.C.gente)
	var sin_prisa: bool = Partida.E.dif == "tranquilo"
	Partida.conoce(x)
	_dice(x, "Escucha. Yo me olvido de lo que he visto esta noche y tú te olvidas de mi nombre. %s ¿Trato?" % ("Te invito a cenar." if sin_prisa else "Te consigo media hora más antes del tren."),
		[["Aceptar (%s-10 puntos)" % ("" if sin_prisa else "+30 min, "), func():
			Partida.E.trato = 1
			Partida.gana(30)
			_dice(x, "Sabía que nos entenderíamos. Aquí no ha pasado nada.")],
		["Rechazar", func():
			Partida.E.trato = -1
			Partida.guarda()
			_dice(x, "Tú verás. Que conste que lo he intentado por las buenas."), true]], {nervio = true})

# ---------- confrontación ----------
func acusa(quien: int) -> void:
	Partida.E.duelo = {quien = quien, r = {}}
	Partida.guarda()
	velo.hide()
	hoja.hide()
	duelo()

## Siguiente pregunta de la persona acusada. Cada respuesta se guarda al momento: no se puede repetir.
func duelo() -> void:
	modo = DUELO
	for c in [hud, eti, velo, hoja, ajustes]: c.hide()
	var l := Duelo.pasos()
	var D: Dictionary = Partida.E.duelo
	var x: Dictionary = Partida.C.gente[D.quien]
	var queda := func() -> float: return 1 - Duelo.golpes() / float(l.size())
	for z in l:
		if D.r.has(z.k): continue
		var responde := func(ok: bool, t: String) -> void:
			D.r[z.k] = ok
			Partida.guarda()
			Sonido.toca("golpe" if ok else "mal")
			if ok:
				mundo.trueno = 1
				tiembla = 1
			_dice(x, t, [["Seguir", duelo]], {nervio = Duelo.golpes() > 1, ag = queda.call()})
		var ops := []
		for o in z.ops: ops.append([o.t, responde.bind(o.ok, o.r)])
		ops.append(["No lo sé", responde.bind(false, "Ya me parecía.")])
		ops.append(["Mirar la libreta", func(): _abre(hoja.libreta)])
		_dice(x, z.p, ops, {nervio = Duelo.golpes() > 1, ag = queda.call(), largo = z.get("largo", false)})
		return
	var d := Duelo.desenlace(l.size())
	Sonido.toca("golpe" if d.golpe else "mal")
	if d.golpe:
		mundo.trueno = 1
		tiembla = 2
	var o := {nervio = d.x == x, titulo = "Una voz entre la gente"}
	if d.x == x: o.ag = 0.0
	_dice(d.x, d.texto, [["Seguir", func():
		Partida.resuelve()
		reconstruye()]], o)

# ---------- reconstrucción e informe ----------
func reconstruye() -> void:
	var C: Caso = Partida.C
	var x: Dictionary = C.gente[C.culpable]
	var v: Dictionary = C.victima
	var T := C.hora
	var H: Array = Datos.base.horas
	var ar: String = Datos.sitios[C.arma].arma
	var f: Dictionary = Partida.E.fin
	var estan := func(i: int, s: int) -> Array: return C.gente.filter(func(y): return y.ruta[s] == i)
	var E: Dictionary = Partida.E
	var P := [{calle = true, g = C.gente, t = "Todo %s escucha en silencio%s. Esto es lo que pasó." % [C.pueblo, ", bajo la lluvia" if Datos.ambiente("clima") == "lluvia" else ""] if f.ok
		else "El tren se lleva a %s. Al fondo de la plaza, %s respira con alivio. Porque esto es lo que pasó de verdad." % [C.gente[f.quien].corto, x.corto]}]
	if T > 1: P.append({l = v.ruta[0], g = estan.call(v.ruta[0], 0) + [v], t = "A las 20:00, %s estaba %s, como cualquier otra noche." % [v.corto, Caso.en(v.ruta[0])]})
	var otros: Array = estan.call(C.arma, T - 1).filter(func(y): return y.i != x.i)
	P.append({l = C.arma, g = [x] + otros, t = "A las %s, %s pasó por %s%s. Al salir, %s ya no estaba en su sitio." % [H[T - 1], x.corto, Datos.sitios[C.arma].n,
		". Allí estaba también %s, sin sospechar nada" % Caso.lista(otros.map(func(y): return y.corto)) if otros else ", sin nadie alrededor", ar]})
	P.append({l = C.lugar, g = [v, x], t = "A las %s, %s esperaba %s. %s. %s no había venido a hablar." % [H[T], v.corto, Caso.en(C.lugar), Caso.may(Caso.rell(Datos.motivos()[x.motivo].r, {v = v.corto})), x.corto]})
	P.append({l = C.lugar, g = [v, x], oscura = true, t = "Fue muy rápido. Una luz se apagó y ya no volvió a encenderse."})
	P.append({l = C.escondite, g = [x], t = "A las %s, %s escondió %s %s y se fue a casa con una mentira preparada: que había estado %s." % [H[T + 1], x.corto, ar, Caso.en(C.escondite), Caso.en(x.dice[T])]})
	for y in C.gente:
		if y.has("miente"): P.append({l = y.ruta[y.miente], g = [y], t = "%s también mintió, pero por otra cosa. A las %s estaba %s. Te lo dijo, o te lo habría dicho: «%s»." % [y.corto, H[y.miente], Caso.en(y.ruta[y.miente]), y.secreto]})
	if E.his >= 0:
		P.append({calle = true, nadie = E.his < 4, g = C.gente if E.his < 4 else [x], t = Historia.frase("fin") if f.ok
			else "Se llevan a quien no era. Al fondo, alguien con sombrero saluda y se marcha sin prisa. Esta vez no ha dejado ningún rastro." if E.his < 4
			else "En el andén, %s se ajusta el sombrero, sube al tren y te saluda desde la ventanilla. Nadie ha ganado." % x.corto})
		if E.his < 4 and f.ok:
			var z := Historia.rastro(E.his, Partida.historia.ras)
			P.append({calle = true, g = [], t = "Nadie se escapa, pero deja algo atrás. %s: %s. Lo guardas en tu Expediente." % [z[0], z[1].left(1).to_lower() + z[1].substr(1)]})
	rep = {P = P, i = -1, t = 0.0}
	modo = FINAL
	mundo.oscuro = 0
	for c in [hud, eti, informe, velo, hoja, ajustes]: c.hide()
	_escena_siguiente()

func _escena_siguiente() -> void:
	rep.i += 1
	rep.t = 0.0
	if rep.i >= rep.P.size():
		_calla(false)
		_informe()
		return
	var e: Dictionary = rep.P[rep.i]
	mundo.fundido = 1
	if e.has("oscura"):
		Sonido.toca("golpe")
		mundo.trueno = 1
	_dice({}, e.t, [["Seguir" if rep.i < rep.P.size() - 1 else "Ver el informe", _escena_siguiente]], {titulo = "La plaza" if e.has("calle") else Caso.may(Datos.sitios[e.l].n)})

func _informe() -> void:
	var C: Caso = Partida.C
	var E: Dictionary = Partida.E
	var f: Dictionary = E.fin
	var x: Dictionary = C.gente[C.culpable]
	Estilo.vacia(informe)
	var g := Estilo.rejilla(2, [], 8)
	for l in [["Culpable: " + x.nombre, f.ok], ["Hora: " + Datos.base.horas[C.hora], f.h], ["Arma: " + Datos.sitios[C.arma].arma, f.a], ["Motivo: " + Datos.motivos()[x.motivo].n.to_lower(), f.m], ["Prueba contra su coartada", f.p]] + ([["El rastro de Nadie", f.e]] if f.has("e") else []):
		g.add_child(Estilo.texto(Estilo.esc(l[0])))
		var r := Label.new()
		r.text = "Acertaste" if l[1] else "Fallaste"
		r.add_theme_color_override("font_color", Estilo.VERDE if l[1] else Estilo.ROJO)
		g.add_child(r)
	var t := "Cerraste el %s%s%s%s%s." % [Partida.nombre_caso(), "" if E.dif == "tranquilo" else " a las " + Partida.reloj(),
		", con %d %s sin fundamento" % [E.fallos, "acusaciones" if E.fallos > 1 else "acusación"] if E.fallos else ", sin acusar a nadie en falso" if f.ok else "",
		". Pediste %d %s (%d puntos)" % [E.consejos, "consejos" if E.consejos > 1 else "consejo", E.consejos * -5] if E.consejos else "", ". El trato te costó 10 puntos" if E.trato == 1 else ""]
	var c := "[b]+%d para tu carrera.[/b] %s%s" % [f.xp, "¡Asciendes a %s!" % f.sube.to_lower() if f.sube else "Rango: %s." % Partida.rango().to_lower(), " Logros nuevos: %s." % ", ".join(f.logros) if f.logros else ""]
	var cuenta := []
	var otros := [Estilo.boton("Otro caso", func(): empieza(randi_range(1, 99999)), true)]
	if E.his >= 0: otros = hoja.botones_historia()
	if E.dia:
		cuenta = [hoja.cuenta_atras("Siguiente caso diario en")]
		otros.append(Estilo.boton("Días anteriores", func(): _abre(hoja.diario)))
	informe.add_child(Estilo.columna([Estilo.titulo("Leyenda del cuerpo" if f.n >= 95 else "Inspección de primera" if f.n >= 80 else "Buen olfato" if f.n >= 55 else "Por los pelos" if f.ok else "El tren se lleva a quien no debía", 46),
		Estilo.texto("[color=#a92f3a]%s[/color]%s" % [Estilo.negrita(str(f.n), 92), Estilo.negrita(" de 100", 24)]), g, Estilo.texto(Estilo.esc(t)), Estilo.texto(c)] + cuenta + [
		Estilo.fila(otros + [Estilo.boton("Ver otra vez qué pasó", reconstruye), Estilo.boton("Volver al inicio", inicio)])], 10))
	informe.show()
	_reloj_diario(true)
	informe.size = Vector2(600, 0)
	await get_tree().process_frame
	informe.size = Vector2(600, 0)
	informe.position = ((size - informe.size) / 2).floor()

# ---------- bucle ----------
func _puntos() -> Array:
	var E: Dictionary = Partida.E
	var l := []
	if E.lugar < 0:
		for i in 8: l.append({x = Mundo.puerta(i), n = "Entrar " + Caso.en(i), f = entra.bind(i), y = Mundo.SUE - 60, r = 22})
		for g in vida.fuera():
			var lado := -1 if E.x < g.px else 1
			l.append({x = g.px, n = "Hablar con " + g.x.corto, f = func():
				dir = -lado
				habla(g.x), ir = g.px + lado * 24, y = Mundo.SUE - 42 - mundo.alto_de(g.x), r = 30})
		return l
	l.append({x = 21, n = "Salir", f = _sale, y = Mundo.PIS - 70, r = 24})
	for k in 3: l.append({x = Mundo.PUES[k], n = Datos.sitios[E.lugar].rincones[k], f = registra.bind(k), y = Mundo.PIS - 60, r = 34, nuevo = not E.visto.has("%d-%d" % [E.lugar, k])})
	var v := Partida.vecino(E.lugar)
	if v: l.append({x = Mundo.NPC, n = "Hablar con " + v.corto, f = func():
		dir = 1 if E.x < Mundo.NPC else -1
		habla(v), ir = Mundo.NPC - 27, y = Mundo.PIS - 44 - mundo.alto_de(v), r = 36, nuevo = not E.habl.has(v.i)})
	return l

func _libre() -> bool: return modo == JUEGO and dlg.is_empty() and not hoja.visible

func _process(dt: float) -> void:
	dt = minf(dt, .05)
	_reloj_diario()
	var m := mundo
	m.t += dt
	m.fundido = maxf(0, m.fundido - dt * 2.4)
	m.trueno = maxf(0, m.trueno - dt * 1.6)
	m.figuras = []
	m.marcas = []
	m.luz_de = []
	m.gato = {}
	m.velo = 0
	m.escena = false
	if not dlg.is_empty():
		p.cara.habla = not dlg.puestas
		if not dlg.puestas:
			var a := int(dlg.n)
			dlg.n += dt * 62
			p.texto.visible_characters = int(dlg.n)
			if int(dlg.n) / 4 != a / 4: Sonido.toca("voz%d" % ((72 if dlg.x.mujer else 60) + dlg.x.i % 4 if dlg.x else 65))
			if dlg.n >= dlg.texto.length(): _salta()
	if modo != DUELO: m.zoom = 0
	match modo:
		TITULO:
			m.calle = true
			m.cam = (sin(m.t * .05 - 1.2) * .5 + .5) * (Mundo.LARGO - 480)
		FINAL: _paso_final(dt)
		DUELO: _paso_duelo(dt)
		JUEGO: _paso_juego(dt)
	m.pinta()
	_pon_pantalla()

func _pon_pantalla() -> void:
	# el dibujo ocupa todo lo posible en 16:9
	var s := minf(size.x / 16, size.y / 9)
	pantalla.size = Vector2(16, 9) * s
	pantalla.position = ((size - pantalla.size) / 2).floor()
	pantalla.material.set_shader_parameter("tam", Vector2(mundo.size))
	var w := mundo.size.x - mundo.zoom * 36
	var h := w * mundo.size.y / mundo.size.x
	pantalla.material.set_shader_parameter("recorte", Vector4(maxf(0, 250 - w * .52), maxf(0, 262 - h), w, h) if mundo.zoom > 0 else Vector4(0, 0, w, h))
	ajustes.position = Vector2(size.x - ajustes.size.x - 16, 76)
	p.objetivo.visible = dlg.is_empty()
	if p.dlg.visible: _coloca_dialogo()
	_pon_bocadillo()
	eti.visible = _libre() and not cerca.is_empty()
	if eti.visible:
		p.eti.text = cerca.n
		eti.size = Vector2.ZERO
		var z := pantalla.size.x / mundo.size.x
		var x := clampf((cerca.x - mundo.ox()) * z, 70, pantalla.size.x - 70)
		eti.position = (pantalla.position + Vector2(x - eti.size.x / 2, (cerca.y - mundo.oy()) * z - eti.size.y)).floor()

func _pon_bocadillo() -> void:
	var g := vida.cercana(Partida.E.x) if _libre() and Partida.E.lugar < 0 else {}
	boc.visible = not g.is_empty()
	if g.is_empty(): return
	var t := Vida.comenta(g.x, mundo.t)
	if p.boc.text != t:
		p.boc.text = t
		var letra: Font = p.boc.get_theme_font("font")
		p.boc.custom_minimum_size.x = minf(236, ceilf(letra.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, p.boc.get_theme_font_size("font_size")).x) + 1)
	boc.size = Vector2.ZERO
	var z := pantalla.size.x / mundo.size.x
	var x := clampf((g.px - mundo.cam) * z, 130, pantalla.size.x - 130)
	boc.position = (pantalla.position + Vector2(x - boc.size.x / 2, (Mundo.SUE - 62) * z - boc.size.y)).floor()

## Dos vecinos hablan en voz baja: lo que se oye al acercarse siempre es verdad
func _escucha() -> void:
	var v: Dictionary = vida.corrillo.v
	var h: String = Datos.base.horas[v.h]
	var donde := Caso.en(v.o.ruta[v.h])
	Partida.E.corrillo = true
	meta = {}
	Partida.apunta_extra("Conversación en la calle", "A las %s, %s vio a %s %s." % [h, v.y.corto, v.o.corto, donde])
	Sonido.toca("pista")
	_dice({}, "%s y %s hablan en voz baja y no te oyen llegar.\n«Que sí, que a las %s vi a %s %s.»\n«¿Y por qué no lo dices?»\n«Porque no me lo han preguntado.»" % [v.y.corto, v.z.corto, h, v.o.corto, donde], [], {titulo = "Oyes una conversación"})

func _paso_vida(dt: float) -> void:
	var E: Dictionary = Partida.E
	if _libre() and not E.corrillo:
		if vida.corrillo.is_empty():
			if E.acc >= Vida.ACCIONES_CORRILLO and not Partida.sin_tiempo() and nadie.is_empty(): vida.junta(E.x)
		elif absf(vida.corrillo.x - E.x) < 46: _escucha()
	vida.mueve(E.x, mundo.t, dt)
	mundo.figuras.append_array(vida.figuras(E.x, mundo.cam, mundo.t))

## La plaza: la gente mira y la cámara se acerca con cada respuesta acertada
func _paso_duelo(dt: float) -> void:
	var m := mundo
	var x: Dictionary = Partida.C.gente[Partida.E.duelo.quien]
	var n := Duelo.golpes()
	m.calle = true
	m.cam = Mundo.cx(4) - 240
	m.zoom += (mini(4, n) - m.zoom) * minf(1, dt * 3)
	m.luz_de = [262, Mundo.SUE - 16]
	tiembla = maxf(0, tiembla - dt)
	var i := 0
	for y in Partida.C.gente:
		if y.i == x.i: continue
		m.figuras.append({x = y, px = 88 + i * 34 if i < 3 else 352 + (i - 3) * 36, py = Mundo.SUE + 5 + (i % 2) * 3, dir = 1 if i < 3 else -1})
		i += 1
	m.figuras.append({x = Mundo.DETECTIVE, px = 226, py = Mundo.SUE + 12, dir = 1})
	m.figuras.append({x = x, px = 270 + n * 3 + (roundi(sin(m.t * 46)) if tiembla > 0 or n > 2 else 0), py = Mundo.SUE + 10, dir = -1})

func _paso_final(dt: float) -> void:
	var m := mundo
	rep.t += dt
	var e: Dictionary = rep.P[mini(rep.i, rep.P.size() - 1)]
	if e.has("calle"):
		m.calle = true
		m.cam = Mundo.cx(4) - 240
		if e.get("nadie", false) and rep.t < 5: m.figuras.append({x = Mundo.DETECTIVE, px = 300 + rep.t * 62, py = Mundo.SUE + 2, anda = true, dir = 1, sil = true})
		for i in e.g.size(): m.figuras.append({x = e.g[i], px = 150 + i * 36 + (28 if i > 2 else 0), py = Mundo.SUE + 6 + (i % 2) * 3, dir = -1 if i > 2 else 1})
		m.figuras.append({x = Mundo.DETECTIVE, px = 250, py = Mundo.SUE + 12, dir = 1})
		return
	m.calle = false
	m.sitio = e.l
	m.cam = 40
	var osc := e.has("oscura")
	var n: int = e.g.size()
	var k := minf(1, rep.t / 1.6)
	for i in n:
		if osc and i == 0: continue
		var fx := 230 if n == 1 else 150 + i * (70 if n == 2 else 58)
		var va: bool = e.g[i].i == Partida.C.culpable and k < 1 and not osc
		m.figuras.append({x = e.g[i], px = lerpf(40, fx, k) if va else float(fx), py = Mundo.PIS + 10 + (i % 2) * 4, anda = va, dir = -1 if i and not va else 1, sil = osc})
	if osc: m.velo = .72

func _paso_juego(dt: float) -> void:
	var m := mundo
	var E: Dictionary = Partida.E
	var L: int = E.lugar
	var ps := _puntos()
	var v := 0
	if _libre():
		if not (get_viewport().gui_get_focus_owner() is LineEdit):
			v = int(Input.is_physical_key_pressed(KEY_RIGHT) or Input.is_physical_key_pressed(KEY_D)) - int(Input.is_physical_key_pressed(KEY_LEFT) or Input.is_physical_key_pressed(KEY_A))
		if v: meta = {}
		elif not meta.is_empty():
			var d: float = meta.x - E.x
			if absf(d) < 3:
				var f = meta.get("f")
				meta = {}
				if f: f.call()
			else: v = signi(int(signf(d)))
	if _libre() and E.his >= 0 and not E.nadie and L < 0 and E.acc >= 7 and not Partida.sin_tiempo(): _voz_de_nadie()
	if _libre() and E.sucesos < 3 and E.acc >= [5, 13, 21][E.sucesos] and not Partida.sin_tiempo(): suceso()
	m.oscuro = maxf(0, m.oscuro - dt)
	if L == E.lugar:
		anda = v != 0
		if v:
			dir = v
			var a: float = E.x
			var vel := 190 if Input.is_key_pressed(KEY_SHIFT) else 150 if not meta.is_empty() and L < 0 else 105
			E.x = clampf(E.x + v * dt * vel, 20, Mundo.LARGO - 20 if L < 0 else 460)
			if int(a / 17) != int(E.x / 17): Sonido.toca("paso")
			if a == E.x: meta = {}
	else: ps = _puntos()
	cerca = {}
	for z in ps:
		var d := absf(z.x - E.x)
		if d < z.r and (cerca.is_empty() or d < absf(cerca.x - E.x)): cerca = z
	if E.lugar < 0:
		m.calle = true
		m.cam = clampf(m.cam + (clampf(E.x - 240, 0, Mundo.LARGO - 480) - m.cam) * minf(1, dt * 5), 0, Mundo.LARGO - 480)
		if absf(gato.x - E.x) < 34 and gato.v == 0:
			gato.v = 120.0 if gato.x > E.x else -120.0
			Sonido.toca("gato")
		gato.x += gato.v * dt
		if absf(gato.x - E.x) > 260:
			gato.v = 0.0
			gato.x = clampf(gato.x, 40, Mundo.LARGO - 40)
		m.gato = gato
		m.luz_de = [E.x - m.cam + dir * 14, Mundo.SUE - 14]
		_paso_vida(dt)
		if not nadie.is_empty():
			var lejos: float = absf(nadie.x - E.x)
			if lejos < 120 and nadie.v == 0 and dlg.is_empty(): nadie.v = 1 if nadie.x > E.x else -1
			nadie.x += nadie.v * 165 * dt
			if lejos > 330 or nadie.x < -20 or nadie.x > Mundo.LARGO + 20: nadie = {}
			else: m.figuras.append({x = Mundo.DETECTIVE, px = nadie.x - m.cam, py = Mundo.SUE + 3, anda = nadie.v != 0, dir = nadie.v if nadie.v else -1 if nadie.x > E.x else 1, sil = true})
		m.figuras.append({x = Mundo.DETECTIVE, px = E.x - m.cam, py = Mundo.SUE + 8, anda = anda, dir = dir})
		m.foco = Vector2(E.x - m.cam + dir * 16, Mundo.SUE - 14)
	else:
		m.calle = false
		m.sitio = E.lugar
		m.cam = E.x - 200
		m.escena = E.lugar == Partida.C.lugar
		var n := Partida.vecino(E.lugar)
		if n: m.figuras.append({x = n, px = Mundo.NPC, py = Mundo.PIS + 7, dir = -1 if E.x < Mundo.NPC else 1})
		m.figuras.append({x = Mundo.DETECTIVE, px = E.x, py = Mundo.PIS + 12, anda = anda, dir = dir})
		for z in ps:
			if z.get("nuevo", false) and z != cerca: m.marcas.append([z.x, z.y])
		m.foco = Vector2(E.x - m.ox() + dir * 16, Mundo.PIS - 45 - 14)

# ---------- controles ----------
func _clic_mundo(e: InputEvent) -> void:
	if not (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT): return
	ajustes.hide()
	if _salta() or not _libre(): return
	var x: float = e.position.x / pantalla.size.x * mundo.size.x + mundo.ox()
	var mejor := {}
	for z in _puntos():
		var d := absf(z.x - x)
		if d < z.r and (mejor.is_empty() or d < absf(mejor.x - x)): mejor = z
	meta = {x = clampf(x, 22, Mundo.LARGO - 22 if Partida.E.lugar < 0 else 458)} if mejor.is_empty() else {x = mejor.get("ir", mejor.x), f = mejor.f}

func _unhandled_key_input(e: InputEvent) -> void:
	if not e.pressed or e.echo: return
	var k: int = e.keycode
	match k:
		KEY_F11:
			pon_pantalla_completa(not Partida.ajustes.completa)
			return
		KEY_F4:
			if not e.alt_pressed: pon_luces(not mundo.mejorado)
			return
		KEY_ESCAPE:
			if ajustes.visible: ajustes.hide()
			elif hoja.visible and not hoja.fija: cierra()
			elif modo == JUEGO and dlg.is_empty(): ajustes.show()
			elif modo == TITULO and opciones: _pon_opciones(false)
			return
	var usa := k in [KEY_E, KEY_ENTER, KEY_KP_ENTER, KEY_SPACE]
	if not dlg.is_empty() and not hoja.visible:
		if usa:
			if not _salta() and dlg.ops.size() == 1: dlg.ops[0][1].call()
		elif k >= KEY_1 and k <= KEY_9 and dlg.puestas and k - KEY_1 < dlg.ops.size(): dlg.ops[k - KEY_1][1].call()
		return
	if modo == TITULO and not opciones and not hoja.visible and k in [KEY_UP, KEY_DOWN]: _mueve_menu(1 if k == KEY_DOWN else -1)
	if modo != JUEGO: return
	match k:
		KEY_L: _abre_libreta()
		KEY_M: _abre_libreta("mapa")
		KEY_C: _pide_consejo()
		_:
			if usa and _libre() and not cerca.is_empty():
				meta = {}
				cerca.f.call()

func _notification(que: int) -> void:
	if que == NOTIFICATION_WM_CLOSE_REQUEST and modo == JUEGO: Partida.guarda()
