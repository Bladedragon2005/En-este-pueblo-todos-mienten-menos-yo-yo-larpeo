class_name Lupa
extends Control
## Una prueba vista de cerca: hay que dejar la lente quieta sobre el detalle. Ratón, dedo, flechas o WASD.

signal vista(con_lente: bool)  ## se ha encontrado, o se ha pedido verla ya
signal fin(con_lente: bool)    ## ha terminado de abrirse la lente

const CERCA := 11.0     ## distancia al detalle que vale, en píxeles del dibujo
const QUIETA := .55     ## segundos que hay que aguantar
const RADIO := 21.0

var d: Dictionary       ## el dibujo (ver detalle.gd)
var lente: Vector2
var t := 0.0
var k := 0.0            ## segundos aguantados
var r := RADIO
var abierta := 0.0      ## segundos desde que se encontró; 0 si aún no
var salto := false
var _base: Texture2D
var _vidrio := Node2D.new()
var _dentro := Node2D.new()
var _aro := Node2D.new()

func _init(prueba: Dictionary) -> void:
	d = Detalle.de(prueba)
	lente = Vector2(40 if d.m.x > Detalle.AN / 2.0 else Detalle.AN - 40, Detalle.AL - 34)
	clip_contents = true
	focus_mode = Control.FOCUS_ALL
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_base = ImageTexture.create_from_image(d.base)
	_vidrio.clip_children = CanvasItem.CLIP_CHILDREN_ONLY
	_vidrio.draw.connect(func(): _vidrio.draw_circle(lente * _s(), r * _s(), Color.WHITE))
	add_child(_vidrio)
	_vidrio.add_child(_dentro)
	_dentro.draw.connect(func():
		_dentro.draw_texture(_base, Vector2.ZERO)
		if d.silueta: _dentro.draw_texture(_sil, Vector2.ZERO))
	if d.silueta: _sil = ImageTexture.create_from_image(d.silueta)
	var fino := Node2D.new()
	fino.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	var veces := func() -> float: return maxf(1, _s() * 1.4)
	fino.draw.connect(func(): d.fino.call(Detalle.Pincel.new(fino, veces.call())))
	resized.connect(func():
		fino.scale = Vector2.ONE / veces.call()
		fino.queue_redraw())
	_dentro.add_child(fino)
	_aro.draw.connect(_pinta_aro)
	add_child(_aro)
	mouse_entered.connect(_raton)
	mouse_exited.connect(_raton.bind(true))
	visibility_changed.connect(_raton)
	tree_exiting.connect(_raton.bind(true))

var _sil: Texture2D

func _ready() -> void: grab_focus()

## Encima del dibujo, el puntero es la lupa
func _raton(fuera := false) -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if fuera or not is_visible_in_tree() else Input.MOUSE_MODE_HIDDEN

func _s() -> float: return size.x / Detalle.AN

func _gui_input(e: InputEvent) -> void:
	if e is InputEventMouseMotion or (e is InputEventMouseButton and e.pressed):
		if not abierta: lente = e.position / _s() - Vector2(0, 16 if e.device == InputEvent.DEVICE_ID_EMULATION else 0) # el dedo no tapa la lente
	elif e is InputEventKey and e.keycode in [KEY_LEFT, KEY_RIGHT, KEY_UP, KEY_DOWN]: accept_event() # que no salten a los botones

func _tecla(a: Key, b: Key) -> int: return int(Input.is_physical_key_pressed(a) or Input.is_physical_key_pressed(b))

func halla(ya := false) -> void:
	if abierta: return
	abierta = 1e-4
	salto = ya
	vista.emit(not ya)

func _process(dt: float) -> void:
	if not is_visible_in_tree() or _s() == 0: return
	dt = minf(dt, .05)
	t += dt
	if not abierta:
		lente += Vector2(_tecla(KEY_RIGHT, KEY_D) - _tecla(KEY_LEFT, KEY_A), _tecla(KEY_DOWN, KEY_S) - _tecla(KEY_UP, KEY_W)) * 70 * dt
		lente = lente.clamp(Vector2.ZERO, Vector2(Detalle.AN, Detalle.AL))
		k = k + dt if lente.distance_to(d.m) < CERCA else maxf(0, k - dt * 2)
		if k > QUIETA: halla()
	else:
		abierta += dt
		r += dt * 170
		lente += (d.m - lente) * minf(1, dt * 9)
		if abierta > (.5 if salto else 1.5):
			set_process(false)
			fin.emit(not salto)
			return
	var z := 1 + .7 / (1 + abierta * 9) if abierta else 1.7
	_dentro.scale = Vector2.ONE * z * _s()
	_dentro.position = lente * _s() * (1 - z)
	_vidrio.queue_redraw()
	_aro.queue_redraw()
	queue_redraw()

func _draw() -> void:
	var s := _s()
	draw_texture_rect(_base, Rect2(Vector2.ZERO, size), false)
	draw_rect(Rect2(Vector2.ZERO, size), Color(8 / 255.0, 8 / 255.0, 26 / 255.0, .42))
	# un destello marca de vez en cuando dónde mirar
	var f := fmod(t, 3) / .5
	if not abierta and t > 2 and f < 1:
		var a: float = (6.0 if t > 9 else 3.5) * sin(f * 3.14)
		draw_rect(Rect2((d.m - Vector2(a, .5)) * s, Vector2(a * 2, 1) * s), Color("fff6d8"))
		draw_rect(Rect2((d.m - Vector2(.5, a)) * s, Vector2(1, a * 2) * s), Color("fff6d8"))

func _pinta_aro() -> void:
	if r >= 190: return
	var s := _s()
	var c := lente * s
	var palo := func(w: float, col: String, a: float, b: float) -> void:
		var p := c + Vector2.ONE * a * s
		var q := c + Vector2.ONE * b * s
		_aro.draw_line(p, q, Color(col), w * s, true)
		for x in [p, q]: _aro.draw_circle(x, w * s / 2, Color(col), true, -1, true)
	palo.call(5, "1f1a2c", r * .72, r * .72 + 19)
	palo.call(3, "8a5a34", r * .75, r * .72 + 18.5)
	_aro.draw_arc(c, r * s, 0, TAU, 96, Color("1f1a2c"), 3.4 * s, true)
	_aro.draw_arc(c, r * s, 0, TAU, 96, Color("d8b050"), 2 * s, true)
	if k > 0: _aro.draw_arc(c, r * s, -PI / 2, -PI / 2 + TAU * minf(1, k / QUIETA), 96, Color("a92f3a"), 2 * s, true)
	_aro.draw_arc(c, (r - 4) * s, 3.5, 4.4, 24, Color("ffffff66"), 1.4 * s, true)
