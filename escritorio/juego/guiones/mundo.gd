class_name Mundo
extends SubViewport
## El dibujo del juego: calle, interiores, gente, lluvia y reflejos, a 480×270 como siempre.
## juego.gd solo le dice qué enseñar (modo, cámara, gente…) y él se encarga de pintarlo.

const AN := 480
const AL := 270
const SUE := 214            ## suelo de la calle
const PIS := 222            ## suelo de los interiores
const PASO := 180            ## de un edificio al siguiente
const LARGO := PASO * 8 + 92
const PUES := [96, 232, 398] ## rincones que se pueden registrar
const NPC := 322
const DETECTIVE := {cuerpo = "detective", i = -2}

var calle := true
var sitio := 0
var escena := false          ## cinta y silueta del lugar del crimen
var cam := 0.0
var t := 0.0
var figuras: Array = []      ## [{x (persona), px, py, anda, dir, sil, fase, sudor}]
var gato := {}               ## {x, v} o vacío
var luz_de: Array = []       ## halo que lleva el detective: [x, y]
var marcas: Array = []       ## avisos flotantes de lo que falta: [x, y]
var oscuro := 0.0
var foco := Vector2.ZERO
var trueno := 0.0
var fundido := 0.0
var zoom := 0.0             ## la cámara se acerca en la confrontación: de 0 a 4
var velo := 0.0              ## oscurece la escena en la reconstrucción
var mejorado := false        ## luces mejoradas (se apaga en Ajustes)

var _tex := {}
var _variante := 0
var _capas := {}
var _halo: Texture2D
var _bayer := PackedFloat32Array()

static func cx(i: int) -> int: return 136 + i * PASO
static func puerta(i: int) -> int: return cx(i) + (-6 if i == 7 else 18 if i == 3 and Datos.aspecto == "" else 0)

func _init() -> void:
	size = Vector2i(AN, AL)
	disable_3d = true
	canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	render_target_update_mode = SubViewport.UPDATE_ALWAYS
	for v in [0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5]: _bayer.append((v + .5) / 16)
	for n in ["fondo", "haz+", "calle", "luces+", "suelo", "halo+", "gente", "copia", "reflejo", "charcos", "aire", "motas+", "encima"]:
		var suma: bool = n.ends_with("+")
		n = n.trim_suffix("+")
		var c: Node2D
		if n == "copia":
			c = BackBufferCopy.new()
			c.copy_mode = BackBufferCopy.COPY_MODE_VIEWPORT
		else:
			c = Node2D.new()
			c.draw.connect(Callable(self, "_pinta_" + n).bind(c))
		if suma:
			c.material = CanvasItemMaterial.new()
			c.material.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
		_capas[n] = c
		add_child(c)
	var m := ShaderMaterial.new()
	m.shader = load("res://guiones/reflejo.gdshader")
	_capas.reflejo.material = m
	var s := ShaderMaterial.new()
	s.shader = load("res://guiones/silueta.gdshader")
	_capas.gente.material = s

func nueva_calle(semilla: int) -> void: _variante = semilla % 3

func pinta() -> void:
	size = Vector2i(AN, AL) if calle else Vector2i(400, 225)
	for n in _capas:
		if n != "copia": _capas[n].queue_redraw()
	_capas.copia.visible = calle
	_capas.luces.modulate = Color(1, 1, 1, .92 + .08 * sin(t * 9) * sin(t * 3.1))
	_capas.reflejo.material.set_shader_parameter("t", t)
	_capas.reflejo.material.set_shader_parameter("suave", 1.0 if mejorado else 0.0)

## Esquina de la vista dentro del dibujo del interior (480 de ancho, se ven 400)
func ox() -> int: return int(cam) if calle else int(clampf(cam, 0, 80))
func oy() -> int: return 0 if calle else 45

func tex(ruta: String) -> Texture2D:
	if not _tex.has(ruta):
		var f := "res://imagenes/%s.png" % ruta
		# Un personaje nuevo sin dibujo todavía no rompe el juego
		_tex[ruta] = load(f) if ResourceLoader.exists(f) else load("res://imagenes/personajes/clasico/40_0_%s.png" % ("cara" if ruta.ends_with("cara") else "cuerpo"))
	return _tex[ruta]

func _asp() -> String: return "clasico" if Datos.aspecto == "" else Datos.aspecto
func _r(c: Node2D, x: float, y: float, w: float, h: float, k: Color) -> void: c.draw_rect(Rect2(floorf(x), floorf(y), floorf(w), floorf(h)), k)
func _elipse(c: Node2D, x: int, y: int, rx: int, ry: int, k: Color) -> void:
	for j in range(-ry, ry + 1):
		var a := roundi(rx * sqrt(1 - pow(j / (ry + .5), 2)))
		c.draw_rect(Rect2(x - a, y + j, 2 * a + 1, 1), k)

# ---------- calle ----------
func _pinta_fondo(c: Node2D) -> void:
	if calle:
		c.draw_texture(tex("calle/%s_%d_cielo" % [_asp(), _variante]), Vector2.ZERO)
		c.draw_texture(tex("calle/%s_%d_lejos" % [_asp(), _variante]), Vector2(-int(cam * .3), SUE - 162))
		c.draw_texture(tex("calle/%s_%d_barrio" % [_asp(), _variante]), Vector2(-int(cam * .5), 0))
		c.draw_texture(tex("calle/%s_%d_tras" % [_asp(), _variante]), Vector2(-int(cam * .78), 0))
	else:
		c.draw_texture(tex("interior/%s_%d" % [_asp(), sitio]), Vector2(-ox(), -oy()))

func _pinta_haz(c: Node2D) -> void:
	if not calle: return
	var f: Array = Datos.ambiente("faro")
	var l := [[cx(7) + f[0] - cam, SUE + f[1], sin(t * .45) * 1.1 - PI / 2 - .5]]
	if Datos.ambiente("focos", false):
		for i in 5: l.append([i * 400 + 150 - cam, SUE, sin(t * .5 + i * 2) * .5 - PI / 2])
	for z in l:
		if z[0] < -900 or z[0] > AN + 900: continue
		for w in [.1, .05]:
			var o := Vector2(z[0], z[1])
			c.draw_colored_polygon(PackedVector2Array([o, o + Vector2.from_angle(z[2] - w) * 900, o + Vector2.from_angle(z[2] + w) * 900]), Color(1, .918, .627, .13))

func _pinta_calle(c: Node2D) -> void:
	if calle: c.draw_texture(tex("calle/%s_%d_calle" % [_asp(), _variante]), Vector2(-int(cam), 0))

func _pinta_luces(c: Node2D) -> void:
	if calle: c.draw_texture(tex("calle/%s_%d_luces" % [_asp(), _variante]), Vector2(-int(cam), 0))

func _pinta_suelo(c: Node2D) -> void:
	if calle:
		c.draw_rect(Rect2(0, SUE, AN, AL - SUE), Color(Datos.ambiente("suelo")))
		if not gato.is_empty():
			var x := int(gato.x - cam)
			var s := -1 if gato.v < 0 else 1
			var g := Color("0c0d1c")
			for z in [[-5, -5, 10, 4], [4 if s > 0 else -8, -9, 5, 5], [4 if s > 0 else -8, -11, 1, 2], [8 if s > 0 else -4, -11, 1, 2],
				[-7 if s > 0 else 6, -11 if sin(t * 3) > 0 else -10, 1, 6], [-4, -1, 2, 2], [3, -1, 2, 2]]: _r(c, x + z[0], SUE + z[1], z[2], z[3], g)
			_r(c, x + (7 if s > 0 else -7), SUE - 8, 1, 1, Color("e8d050"))
	else:
		if sitio < 6:
			# por la ventana también se ve el tiempo que hace
			var v := Rect2(152 - ox(), 59 - oy(), 24, 52)
			_clima(c, false, v)
		if escena: _escena(c)

func _escena(c: Node2D) -> void:
	var x := 165 - ox()
	var y := PIS + 22 - oy()
	var k := Color("f0ece4", .95)
	_elipse(c, x - 30, y, 6, 4, k)
	_elipse(c, x - 30, y, 4, 2, Color("3a2430"))
	for z in [[-24, -5, 40, 1], [-24, 6, 40, 1], [14, -9, 24, 1], [14, 10, 26, 1], [-18, -14, 14, 1], [-12, 14, 18, 1], [-24, -5, 1, 11], [16, -5, 1, 12]]: _r(c, x + z[0], y + z[1], z[2], z[3], k)
	for e in range(44, 300): _r(c, e - ox(), PIS - 20 + sin((e - 44) / 256.0 * PI) * 7 - oy(), 1, 5, Color("e8c040") if (e >> 3) & 1 else Color("1a1424"))

func _pinta_halo(c: Node2D) -> void:
	if luz_de.is_empty(): return
	if _halo == null:
		# halo escalonado con tramado, como el resto de luces
		var im := Image.create(68, 68, false, Image.FORMAT_RGBA8)
		for j in 68:
			for i in 68:
				var d := Vector2(i - 33.5, j - 33.5).length() / 34
				if d < 1: im.set_pixel(i, j, Color(.541, .416, .251, maxi(0, int(pow(1 - d, 1.6) * 5 + _bayer[(j & 3) * 4 + (i & 3)])) * .05))
		_halo = ImageTexture.create_from_image(im)
	c.draw_texture(_halo, Vector2(int(luz_de[0]) - 34, int(luz_de[1]) - 34))

# ---------- gente ----------
func _pinta_gente(c: Node2D) -> void:
	for f in figuras:
		var dibujo := tex("personajes/%s_cuerpo" % f.x.cuerpo)
		var alto := 60
		var fila := 0
		var k := 0
		var tt: float = t + f.get("fase", 0.0)
		if detallado(f.x):
			alto = 64
			# la capa de los héroes ondea y el pelo de llamas arde: cada gesto va en su fila
			if dibujo.get_height() > 64: fila = int(sin(tt * 3) > 0)
			if dibujo.get_height() > 128: fila += int(tt * 8) % 2 * 2
			k = (int(tt * 9) % 6 + (6 if _parpadea(tt, f.px) else 0)) if f.get("anda", false) else 12 + int(sin(tt * 2 + int(f.px)) > .5) + (2 if _parpadea(tt, f.px) else 0)
		elif f.get("anda", false): k = int(tt * 8) % 4
		else: k = 5 if sin(tt * 2 + f.px) > .6 else 4
		var p := Vector2(int(f.px) - (0 if calle else ox()), int(f.py) - oy())
		c.draw_set_transform(p, 0, Vector2(f.dir, 1))
		c.draw_texture_rect_region(dibujo, Rect2(-16, 4 - alto, 32, alto), Rect2(k * 32, fila * alto, 32, alto), Color.BLACK if f.get("sil", false) else _tinte(f.px) if mejorado else Color.WHITE)
		if f.get("sudor", false):
			c.draw_set_transform(Vector2.ZERO)
			_r(c, p.x - f.dir * 7, SUE - 33 - alto_de(f.x) + fmod(t * 1.3, 1) * 7, 2, 3, Color("9fd8f0"))
	c.draw_set_transform(Vector2.ZERO)
	for m in marcas:
		var y := int(m[1] - 10 + sin(t * 4 + m[0]) * 2) - oy()
		_r(c, m[0] - 1 - ox(), y, 3, 5, Color("fff0c4"))
		_r(c, m[0] - 1 - ox(), y + 7, 3, 2, Color("fff0c4"))

## Los personajes dibujados con más detalle (detective y vecinos del pueblo clásico y de las temáticas propias) traen 16 posturas; el resto, 6
func detallado(x: Dictionary) -> bool: return tex("personajes/%s_cuerpo" % x.cuerpo).get_width() > 6 * 32
## Lo que sobresale su cabeza, para etiquetas y sudor
func alto_de(x: Dictionary) -> int: return 9 if detallado(x) else 0
func _parpadea(tt: float, px: float) -> bool: return fmod(tt + int(px) * .13, 3.9) < .13

## Con las luces mejoradas, la gente se aclara bajo las farolas y se apaga entre ellas
func _tinte(px: float) -> Color:
	var d := 1e9
	if calle:
		var x := px + cam
		for i in 9: d = minf(d, absf(x - (47 + i * PASO)))
		for i in 8: d = minf(d, absf(x - puerta(i)) + 18)
		return Color(.66, .70, .92).lerp(Color(1.12, 1.03, .92), 1 - smoothstep(12, 78, d))
	for x in [280, 430]: d = minf(d, absf(px - x))
	return Color(.80, .78, .92).lerp(Color(1.12, 1.04, .94), 1 - smoothstep(20, 150, d))

# ---------- suelo mojado y tiempo ----------
func _pinta_reflejo(c: Node2D) -> void:
	if calle: c.draw_rect(Rect2(0, SUE, AN, AL - SUE), Color.WHITE)

func _pinta_charcos(c: Node2D) -> void:
	if not calle: return
	var o := int(cam)
	var y := SUE + 2
	var j := 0
	while y < AL:
		var p := 12 + j * 3
		var x := -(o % p) - p + (j & 1) * p / 2.0
		while x < AN:
			_r(c, x, y, p - 3, 1, Color(.039, .047, .133, .55))
			_r(c, x + p - 3, y, 1, 3 + j, Color(.039, .047, .133, .45))
			x += p
		j += 1
		y += 4 + j
	c.draw_rect(Rect2(0, SUE, AN, 2), Color(Datos.ambiente("suelo")).lerp(Color("8090d0"), .22))
	for i in 7: _elipse(c, int(fposmod(i * 131 - o * .8 + t * 7, 700) - 120), SUE - 4 + (i % 3) * 8, 90, 7, Color(.624, .69, .91, .07))
	if mejorado and Datos.ambiente("clima") == "lluvia":
		# ondas de las gotas en los charcos
		for i in 22:
			var f := fposmod(t * 1.3 + i * .37, 1)
			var k := int(floor(t * 1.3 + i * .37))
			var x := fposmod(k * 73 + i * 41 - cam, AN)
			var h := SUE + 6 + (k * 31 + i * 17) % 46
			var a := (1 - f) * .32
			for q in 10:
				var an := q * TAU / 10
				_r(c, x + cos(an) * f * 9, h + sin(an) * f * 3, 2, 1, Color(.75, .82, 1, a))

func _pinta_aire(c: Node2D) -> void:
	if calle or sitio > 5: _clima(c, calle, Rect2(0, 0, AN, AL))

func _clima(c: Node2D, salpica: bool, v: Rect2) -> void:
	var cl: String = Datos.ambiente("clima", "lluvia")
	var dx := -ox() if not calle else 0
	var dy := -oy()
	var p := func(x: float, y: float, w: int, h: int, k: Color) -> void:
		var r := Rect2(floorf(x) + dx, floorf(y) + dy, w, h).intersection(v)
		if r.has_area(): c.draw_rect(r, k)
	if cl == "petalos":
		for i in 46: p.call(fposmod(i * 61.7 - t * (16 + i % 7 * 3) + sin(t * 1.3 + i) * 14, AN), fposmod(i * 97.3 + t * (14 + (i % 5) * 6), AL), 3 if sin(t * 3 + i) > 0 else 2, 2, Color("f8a8c0") if i % 3 else Color("ffd8e0"))
		return
	if cl == "polvo":
		for i in 34: p.call(fposmod(i * 61.7 + sin(t * .4 + i) * 20, AN), fposmod(i * 97.3 - t * (3 + i % 4), AL), 1, 1, Color(1, .878, .627, .25 + .25 * sin(t * 2 + i)))
		return
	for i in 120:
		var y := fposmod(i * 97.3 + t * (260 + (i % 5) * 50), AL)
		p.call(fposmod(i * 61.7 - t * 50 - y * .2, AN), y, 1, 4 + (i % 3) * 2, Color(.667, .745, .961, .34))
	if salpica:
		for i in 26:
			var f := fposmod(t * 3 + i * .37, 1)
			var k := int(floor(t * 3 + i * .37))
			var x := (k * 73 + i * 41) % AN
			var y := SUE + 3 + (k * 31 + i * 17) % 50
			p.call(x - f * 3, y, 1, 1, Color(.745, .804, 1, .4))
			p.call(x + f * 3, y - (1 if f < .5 else 0), 1, 1, Color(.745, .804, 1, .4))

## Polvo que flota a la luz de las lámparas (solo con las luces mejoradas)
func _pinta_motas(c: Node2D) -> void:
	if not mejorado or calle or sitio > 5: return
	for i in 40:
		var l := 280 if i & 1 else 430
		var x := l + sin(t * .21 + i * 2.4) * (12 + i % 9 * 9)
		var y := 82 + fposmod(i * 37.7 + t * (2 + i % 3), 128)
		_r(c, x - ox(), y - oy(), 1, 1, Color(1, .86, .6, .22 + .2 * sin(t * 1.4 + i)))

func _pinta_encima(c: Node2D) -> void:
	var w := size.x
	var h := size.y
	if velo > 0: c.draw_rect(Rect2(0, 0, w, h), Color(.027, .027, .078, velo))
	if oscuro > 0 and (oscuro > 1 or sin(t * 40) > 0):
		for y in range(0, h, 2):
			for x in range(0, w, 2):
				var d := Vector2(x - foco.x, (y - foco.y) * 1.15).length() / 86
				if d > .5 and (d - .5) * 1.7 > _bayer[((y >> 1) & 3) * 4 + ((x >> 1) & 3)]: c.draw_rect(Rect2(x, y, 2, 2), Color(.016, .02, .071, .93))
	if trueno > .6 or (trueno > .2 and trueno < .35): c.draw_rect(Rect2(0, 0, w, h), Color(.875, .91, 1, .5))
	if fundido > 0:
		for y in range(0, h, 9): c.draw_rect(Rect2(0, y, w, ceilf(9 * fundido)), Color("070714"))
