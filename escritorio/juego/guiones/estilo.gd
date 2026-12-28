class_name Estilo
## Colores, letras y piezas de los menús. Cambiar aquí cambia todo el juego.

const NOCHE := Color("0b0e22")
const PAPEL := Color("ece3cf")
const TINTA := Color("1f1a2c")
const ROJO := Color("a92f3a")
const BOTON := Color("d9ccb0")
const GRIS := Color("6b6078")
const CLARO := Color("f8f2e4")
const VERDE := Color("2f6b3c")

static var _tema: Theme

static func caja(k: Color, pad := Vector4(14, 9, 14, 11), sombra := false, borde := 0, kb := TINTA) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = k
	s.content_margin_left = pad.x
	s.content_margin_top = pad.y
	s.content_margin_right = pad.z
	s.content_margin_bottom = pad.w
	s.anti_aliasing = false
	if sombra:
		s.border_width_bottom = 4
		s.border_color = k.darkened(.18)
	if borde:
		s.set_border_width_all(borde)
		s.border_color = kb
		s.set_expand_margin_all(borde)
	return s

static func tema() -> Theme:
	if _tema: return _tema
	var t := Theme.new()
	t.default_font = load("res://fuentes/VT323.ttf")
	t.default_font_size = 21
	t.set_font("titulo", "Label", load("res://fuentes/Jersey15.ttf"))
	t.set_color("font_color", "Label", TINTA)
	t.set_color("default_color", "RichTextLabel", TINTA)
	var negra := FontVariation.new() # VT323 no trae negrita
	negra.base_font = t.default_font
	negra.variation_embolden = .7
	t.set_font("bold_font", "RichTextLabel", negra)
	t.set_constant("line_separation", "RichTextLabel", 2)
	t.set_constant("line_spacing", "Label", 1)
	for c in ["Button", "OptionButton"]:
		t.set_stylebox("normal", c, caja(BOTON, Vector4(14, 9, 14, 13), true))
		t.set_stylebox("hover", c, caja(Color("c9b993"), Vector4(14, 9, 14, 13), true))
		t.set_stylebox("pressed", c, caja(PAPEL, Vector4(14, 9, 14, 13), true))
		t.set_stylebox("disabled", c, caja(BOTON.lerp(PAPEL, .5), Vector4(14, 9, 14, 13), true))
		t.set_stylebox("focus", c, StyleBoxEmpty.new())
		for e in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_hover_pressed_color", "font_disabled_color"]: t.set_color(e, c, TINTA)
	var rj := caja(ROJO, Vector4(14, 9, 14, 13), true)
	t.set_type_variation("Rojo", "Button")
	t.set_stylebox("normal", "Rojo", rj)
	t.set_stylebox("pressed", "Rojo", rj)
	t.set_stylebox("hover", "Rojo", caja(ROJO.lightened(.12), Vector4(14, 9, 14, 13), true))
	for e in ["font_color", "font_hover_color", "font_pressed_color", "font_hover_pressed_color"]: t.set_color(e, "Rojo", Color("fff6e6"))
	for c in ["LineEdit", "TextEdit"]:
		t.set_stylebox("normal", c, caja(CLARO, Vector4(12, 8, 12, 10)))
		t.set_stylebox("focus", c, StyleBoxEmpty.new())
		t.set_color("font_color", c, TINTA)
		t.set_color("caret_color", c, TINTA)
		t.set_color("font_placeholder_color", c, GRIS)
	t.set_stylebox("panel", "PopupMenu", caja(CLARO, Vector4(6, 6, 6, 6), false, 3))
	t.set_stylebox("hover", "PopupMenu", caja(BOTON, Vector4(4, 2, 4, 2)))
	t.set_color("font_color", "PopupMenu", TINTA)
	t.set_color("font_hover_color", "PopupMenu", TINTA)
	t.set_constant("v_separation", "PopupMenu", 8)
	t.set_stylebox("panel", "PanelContainer", caja(PAPEL, Vector4(16, 16, 16, 16)))
	var barra := caja(BOTON, Vector4(5, 0, 5, 0))
	t.set_stylebox("scroll", "VScrollBar", barra)
	for e in ["grabber", "grabber_highlight", "grabber_pressed"]: t.set_stylebox(e, "VScrollBar", caja(GRIS, Vector4(5, 5, 5, 5)))
	t.set_stylebox("slider", "HSlider", caja(BOTON, Vector4(0, 4, 0, 4)))
	t.set_stylebox("grabber_area", "HSlider", caja(ROJO, Vector4(0, 4, 0, 4)))
	t.set_stylebox("grabber_area_highlight", "HSlider", caja(ROJO, Vector4(0, 4, 0, 4)))
	var im := Image.create(14, 24, false, Image.FORMAT_RGBA8)
	im.fill(TINTA)
	var tx := ImageTexture.create_from_image(im)
	for e in ["grabber", "grabber_highlight"]: t.set_icon(e, "HSlider", tx)
	_tema = t
	return t

static func boton(texto: String, f: Callable, rojo := false) -> Button:
	var b := Button.new()
	b.text = texto
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size.y = 44
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	if rojo: b.theme_type_variation = "Rojo"
	b.pressed.connect(f)
	return b

## Botón que se queda marcado cuando está elegido
static func opcion(texto: String, puesto: bool, f: Callable, oscuro := false) -> Button:
	var b := boton(texto, f)
	if puesto:
		var s := caja(TINTA if oscuro else PAPEL, Vector4(14, 9, 14, 13), true)
		if not oscuro:
			s.border_color = ROJO
			s.border_width_bottom = 6
		for e in ["normal", "hover", "pressed"]: b.add_theme_stylebox_override(e, s)
		if oscuro:
			for e in ["font_color", "font_hover_color", "font_pressed_color"]: b.add_theme_color_override(e, PAPEL)
	return b

## Opción grande que explica debajo lo que cambia al elegirla
static func tarjeta(texto: String, lineas: Array, puesto: bool, f: Callable) -> Button:
	var b := opcion(texto, puesto, f)
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.add_theme_font_override("font", tema().get_font("titulo", "Label"))
	b.add_theme_font_size_override("font_size", 28)
	for e in ["normal", "hover", "pressed"]: # el margen de abajo deja sitio a las líneas
		var s: StyleBoxFlat = b.get_theme_stylebox(e).duplicate() if puesto else tema().get_stylebox(e, "Button").duplicate()
		s.content_margin_bottom = 14 + 25 * lineas.size()
		b.add_theme_stylebox_override(e, s)
	var l := Label.new()
	l.text = "\n".join(lineas)
	l.add_theme_font_size_override("font_size", 20)
	l.add_theme_constant_override("line_spacing", int(25 - tema().default_font.get_height(20)))
	l.position = Vector2(14, 45)
	b.add_child(l)
	return b

## Convierte un botón en un renglón a todo el ancho, para respuestas largas
static func renglon(b: Button, ancho: float) -> void:
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b.custom_minimum_size = Vector2(ancho, 0)
	for e in ["normal", "hover", "pressed"]:
		var s: StyleBoxFlat = b.get_theme_stylebox(e).duplicate() if b.has_theme_stylebox_override(e) else tema().get_stylebox(e, "Button").duplicate()
		s.content_margin_left = 12
		s.content_margin_top = 4
		s.content_margin_bottom = 8
		b.add_theme_stylebox_override(e, s)

## Línea del menú de entrada: letra grande y una nota pequeña al lado. Se elige con el ratón o con las flechas.
static func entrada(texto: String, nota: String, f: Callable) -> Button:
	var b := boton(texto, f)
	var letra := tema().get_font("titulo", "Label")
	b.focus_mode = Control.FOCUS_ALL
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.custom_minimum_size = Vector2(614, 59)
	b.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	b.add_theme_font_override("font", letra)
	b.add_theme_font_size_override("font_size", 40)
	var nada := StyleBoxEmpty.new()
	nada.content_margin_left = 18
	var roja := caja(ROJO, Vector4(18, 0, 18, 0))
	b.add_theme_stylebox_override("normal", nada)
	for e in ["hover", "pressed", "focus"]: b.add_theme_stylebox_override(e, roja)
	b.add_theme_color_override("font_color", PAPEL)
	for e in ["font_hover_color", "font_pressed_color", "font_focus_color", "font_hover_pressed_color"]: b.add_theme_color_override(e, Color("fff6e6"))
	if nota:
		var l := Label.new()
		l.text = nota
		l.add_theme_font_size_override("font_size", 22)
		l.add_theme_color_override("font_color", Color.WHITE)
		l.position = Vector2(18 + letra.get_string_size(texto, HORIZONTAL_ALIGNMENT_LEFT, -1, 40).x + 24, (59 - letra.get_height(40)) / 2 + letra.get_ascent(40) - tema().default_font.get_ascent(22)).round()
		b.custom_minimum_size.x = maxf(614, l.position.x + tema().default_font.get_string_size(nota, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x + 18)
		b.add_child(l)
		b.draw.connect(func(): l.self_modulate = Color("fff6e6") if b.is_hovered() or b.has_focus() else BOTON)
	return b

## Botón pequeño sin caja, para el pie del menú
static func enlace(texto: String, f: Callable) -> Button:
	var b := boton(texto, f)
	var nada := StyleBoxEmpty.new()
	nada.content_margin_left = 14
	nada.content_margin_right = 14
	for e in ["normal", "hover", "pressed"]: b.add_theme_stylebox_override(e, nada)
	b.add_theme_color_override("font_color", BOTON)
	for e in ["font_hover_color", "font_pressed_color", "font_hover_pressed_color"]: b.add_theme_color_override(e, Color("fff6e6"))
	b.draw.connect(func():
		if b.is_hovered(): b.draw_rect(Rect2(14, b.size.y / 2 + 13, b.size.x - 28, 2), Color("fff6e6")))
	return b

static func titulo(texto: String, tam := 40, k := TINTA) -> Label:
	var l := Label.new()
	l.text = texto
	l.add_theme_font_override("font", tema().get_font("titulo", "Label"))
	l.add_theme_font_size_override("font_size", tam)
	l.add_theme_color_override("font_color", k)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_constant_override("line_spacing", -int(tam * .12))
	return l

## Texto con formato. Lo que venga de fuera se pasa antes por esc().
static func texto(bb: String, tam := 21, k := TINTA) -> RichTextLabel:
	var l := RichTextLabel.new()
	l.bbcode_enabled = true
	l.fit_content = true
	l.scroll_active = false
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	l.add_theme_font_size_override("normal_font_size", tam)
	l.add_theme_font_size_override("bold_font_size", tam)
	l.add_theme_color_override("default_color", k)
	l.text = bb
	return l

static func esc(s: String) -> String: return s.replace("[", "[lb]")
static func rojo(s: String) -> String: return "[color=#a92f3a]%s[/color]" % s
static func verde(s: String) -> String: return "[color=#2f6b3c]%s[/color]" % s
static func gris(s: String) -> String: return "[color=#6b6078]%s[/color]" % s
## Los subtítulos de las fichas usan la otra letra
static func negrita(s: String, tam := 27) -> String: return "[font=res://fuentes/Jersey15.ttf][font_size=%d]%s[/font_size][/font]" % [tam, s]

static func fila(hijos: Array, sep := 8) -> HFlowContainer:
	var h := HFlowContainer.new()
	h.add_theme_constant_override("h_separation", sep)
	h.add_theme_constant_override("v_separation", sep)
	for x in hijos: h.add_child(x)
	return h

static func columna(hijos: Array, sep := 8) -> VBoxContainer:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", sep)
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	for x in hijos: v.add_child(x)
	return v

static func rejilla(cols: int, hijos: Array, sep := 12) -> GridContainer:
	var g := GridContainer.new()
	g.columns = cols
	g.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	g.add_theme_constant_override("h_separation", sep)
	g.add_theme_constant_override("v_separation", sep)
	for x in hijos: g.add_child(x)
	return g

## Ficha de papel; si lleva f, se puede pulsar
static func ficha(hijos: Array, f := Callable(), k := CLARO, pad := Vector4(14, 12, 14, 12)) -> PanelContainer:
	var p := PanelContainer.new()
	p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	p.size_flags_vertical = Control.SIZE_FILL
	var pulsa := f.is_valid()
	var s := caja(k, pad, pulsa)
	p.add_theme_stylebox_override("panel", s)
	p.mouse_filter = Control.MOUSE_FILTER_PASS
	p.add_child(columna(hijos, 4))
	if pulsa:
		p.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		p.mouse_entered.connect(func(): p.add_theme_stylebox_override("panel", caja(k.darkened(.08), pad, true)))
		p.mouse_exited.connect(func(): p.add_theme_stylebox_override("panel", s))
		p.gui_input.connect(func(e):
			if e is InputEventMouseButton and e.button_index == MOUSE_BUTTON_LEFT and not e.pressed and p.get_global_rect().has_point(p.get_global_mouse_position()):
				p.accept_event()
				f.call())
	return p

## Quita lo que hay dentro sin destruirlo al momento: puede ser el propio botón que se está pulsando
static func vacia(c: Node) -> void:
	for x in c.get_children():
		c.remove_child(x)
		x.queue_free()
