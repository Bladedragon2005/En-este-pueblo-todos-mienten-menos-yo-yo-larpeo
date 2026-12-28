class_name Detalle
## Cada prueba, dibujada de cerca a 240×135 para la lupa. Mismos dibujos y mismo azar que la web (lupa.js).
## `base` es lo que se ve a simple vista (píxeles) y `fino` lo que solo aparece bajo la lente, igual que `silueta`.
## `m` es el punto que hay que encontrar. El detalle dice lo mismo que el texto de la prueba, nunca más ni otra cosa.
## Para una prueba de un tipo nuevo basta otra función _tipo(p, q, C) que devuelva {m, base, fino, silueta}.

const AN := 240
const AL := 135
const TIN := Color("2a1c30")
const PAPEL := Color("efe4c8")
const ROJO := Color("a02c38")
const CREMA := Color("ffe8b0")
const BAY := [0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5]

static func de(p: Dictionary) -> Dictionary:
	var C: Caso = Partida.C
	var d: Dictionary = Callable(Detalle, "_" + p.tipo).call(p, Azar.new(C.semilla * 41 + C.pruebas.find(p)), C)
	d.merge({fino = func(_z: Pincel): pass, silueta = null})
	d.base = d.base.im
	return d

# ---------- píxeles ----------
## Dibuja en una imagen redondeando como el lienzo de la web
class Lamina:
	var im := Image.create_empty(AN, AL, false, Image.FORMAT_RGBA8)

	func r(x: float, y: float, w: float, h: float, k: Color) -> void:
		var z := Rect2i(int(x), int(y), int(w), int(h))
		if k.a >= 1:
			im.fill_rect(z, k)
			return
		z = z.intersection(Rect2i(0, 0, AN, AL))
		for j in range(z.position.y, z.end.y):
			for i in range(z.position.x, z.end.x): im.set_pixel(i, j, im.get_pixel(i, j).blend(k))

	func el(x: float, y: float, rx: int, ry: int, k: Color) -> void:
		for j in range(-ry, ry + 1):
			var a := roundi(rx * sqrt(1 - pow(j / (ry + .5), 2)))
			im.fill_rect(Rect2i(int(x - a), int(y + j), 2 * a + 1, 1), k)

	func ln(x0: float, y0: float, x1: float, y1: float, k: Color, g := 1) -> void:
		var n := int(maxf(absf(x1 - x0), absf(y1 - y0)))
		for i in n + 1: r(x0 + (x1 - x0) * i / n, y0 + (y1 - y0) * i / n, g, g, k)

	## Fondo de dos colores con tramado
	func gra(a: String, b: String) -> void:
		var l := [Color(a), Color(b)]
		for j in AL:
			for i in AN: im.set_pixel(i, j, l[1 if j / float(AL) > (BAY[(j & 3) * 4 + (i & 3)] + .5) / 16 else 0])

	func mota(q: Azar, x: int, y: int, w: int, h: int, k: Color, n: int, a := 2) -> void:
		for i in n: r(x + q.i(w - a), y + q.i(h), a, 1, k)

	func mesa(q: Azar, a := "5a3a2c", b := "3c2520") -> void:
		gra(a, b)
		for y in range(0, AL, 27):
			r(0, y, AN, 1, Detalle._mx(b, "000000", .35))
			for i in 5: r(q.i(AN), y + 4 + q.i(20), 14 + q.i(30), 1, Detalle._mx(a, "000000", .18))

	func suelo(q: Azar) -> void:
		gra("4a4656", "2c2a3c")
		for y in range(0, AL, 22):
			for x in range(-(y / 22 % 2) * 20, AN, 40):
				r(x, y, 40, 1, Color("1e1c2c"))
				r(x, y, 1, 22, Color("1e1c2c"))
		mota(q, 0, 0, AN, AL, Color("5c586c"), 50)

	func hoja(q: Azar, x: int, y: int, w: int, h: int, k := "efe4c8") -> void:
		r(x + 3, y + 3, w, h, Color("00000050"))
		r(x, y, w, h, Color(k))
		r(x, y, w, 2, Detalle._mx(k, "ffffff", .4))
		mota(q, x + 2, y + 2, w - 4, h - 4, Detalle._mx(k, "a08050", .25), 14)

	func garabato(q: Azar, x: int, y: int, w: int) -> void:
		var i := x
		while i < x + w:
			var l := 3 + q.i(9)
			r(i, y, mini(l, x + w - i), 1, Color("8a7a78"))
			i += l + 3

	## Forma del arma según la herida que deja. Con `uno`, toda de un color (la marca en el polvo)
	func arma(tipo: String, x: int, y: int, uno := "") -> void:
		var k := func(s: String) -> Color: return Color(uno if uno else s)
		match tipo:
			"golpe":
				for z in [[-34, -3, 52, 7, "8a8e9c"], [-34, -3, 52, 2, "c4c8d4"], [16, -10, 16, 21, "7a7e8c"], [16, -10, 16, 3, "c4c8d4"], [-40, -5, 8, 11, "5c606e"]]: r(x + z[0], y + z[1], z[2], z[3], k.call(z[4]))
			"corte":
				for i in 46: r(x - 8 + i, y - 4 + i * .09, 1, 9 - i * .17, k.call("c8ccd8" if i < 44 else "ffffff"))
				if not uno: r(x - 8, y - 4, 42, 1, Color("f4f6ff"))
				r(x - 12, y - 8, 4, 16, k.call("c8a050"))
				r(x - 38, y - 4, 26, 8, k.call("6a3a28"))
				if not uno: r(x - 38, y - 4, 26, 2, Color("94583c"))
			"veneno":
				r(x - 14, y - 16, 28, 38, k.call("3a7a5c"))
				el(x, y + 18, 14, 5, k.call("2c5c48"))
				r(x - 6, y - 28, 12, 13, k.call("3a7a5c"))
				r(x - 7, y - 33, 14, 6, k.call("a87848"))
				if not uno:
					r(x - 10, y - 12, 4, 28, Color("7ac0a0"))
					r(x - 9, y - 4, 20, 16, Color("e8dcc0"))
			"asfixia":
				for t in [24, 18, 12]:
					var a := 0.0
					while a < 6.3:
						r(x + cos(a) * t * 1.35, y + sin(a) * t * .62, 3, 3, k.call("c8a468" if int(a * 9) % 2 else "94703c"))
						a += .05
				ln(x + 30, y + 2, x + 58, y + 16, k.call("b08c50"), 3)

static func _mx(a: String, b: String, k: float) -> Color:
	var x := Color(a)
	var y := Color(b)
	return Color8(roundi(x.r8 + (y.r8 - x.r8) * k), roundi(x.g8 + (y.g8 - x.g8) * k), roundi(x.b8 + (y.b8 - x.b8) * k))

static func _silueta(tipo: String, x: int, y: int, uno := "") -> Image:
	var l := Lamina.new()
	l.arma(tipo, x, y, uno)
	return l.im

# ---------- trazo fino ----------
## Líneas, manchas y letras sobre un nodo que se dibuja a K veces su tamaño, para que la lente no las emborrone
class Pincel:
	var K: float
	var n: CanvasItem
	var letra: Font = load("res://fuentes/VT323.ttf")

	func _init(nodo: CanvasItem, veces: float) -> void:
		n = nodo
		K = veces
	func rec(x: float, y: float, w: float, h: float, k: Color) -> void: n.draw_rect(Rect2(x * K, y * K, w * K, h * K), k)
	func punto(x: float, y: float, r: float, k: Color) -> void: n.draw_circle(Vector2(x, y) * K, r * K, k, true, -1, true)

	func elipse(x: float, y: float, rx: float, ry: float, giro: float, k: Color) -> void:
		var l := PackedVector2Array()
		for i in 40: l.append((Vector2(x, y) + Vector2(cos(i * TAU / 40) * rx, sin(i * TAU / 40) * ry).rotated(giro)) * K)
		n.draw_colored_polygon(l, k)

	## Línea quebrada de puntas redondas: l = [[x, y], …]
	func tra(k: Color, w: float, l: Array) -> void:
		for i in l.size():
			var a := Vector2(l[i][0], l[i][1]) * K
			if w > .5: n.draw_circle(a, w * K / 2, k, true, -1, true)
			if i: n.draw_line(Vector2(l[i - 1][0], l[i - 1][1]) * K, a, k, w * K, true)

	## Texto centrado en x, y
	func let_(t: String, x: float, y: float, s := 7.0, k := TIN) -> void:
		var tam := roundi(s * K)
		var an := letra.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, tam).x
		n.draw_string(letra, Vector2(x * K - an / 2, y * K + (letra.get_ascent(tam) - letra.get_descent(tam)) / 2), t, HORIZONTAL_ALIGNMENT_LEFT, -1, tam, k)

# ---------- las pruebas ----------
## Contorno en el suelo; la señal depende del tipo de arma
static func _herida(_p: Dictionary, q: Azar, C: Caso) -> Dictionary:
	var t: String = Datos.sitios[C.arma].herida
	var m: Vector2 = {golpe = Vector2(72, 52), corte = Vector2(116, 64), veneno = Vector2(190, 96), asfixia = Vector2(90, 56)}[t]
	var b := Lamina.new()
	var z := Color("d8d4e4")
	b.suelo(q)
	var a := 0.0
	while a < 6.3:
		b.r(70 + cos(a) * 13, 54 + sin(a) * 12, 2, 2, z)
		a += .03
	for l in [[84, 46, 130, 42], [84, 64, 128, 72], [130, 42, 190, 34], [190, 34, 192, 44], [192, 44, 144, 57], [144, 57, 192, 72], [192, 72, 188, 82], [188, 82, 128, 72], [94, 45, 112, 18], [112, 18, 120, 22], [120, 22, 108, 43]]:
		b.ln(l[0], l[1], l[2], l[3], z, 2)
	if t == "veneno":
		b.el(190, 100, 9, 3, Color("8a90a8"))
		b.r(184, 88, 13, 12, Color("aab0c8"))
		b.r(184, 88, 13, 3, Color("d8dcec"))
	var fino := func(g: Pincel):
		var x := m.x
		var y := m.y
		match t:
			"golpe":
				for i in 16: g.rec(x - 7 + fmod(i * 5.3, 14), y - 6 + fmod(i * 3.7, 12), 1.1, .8, Color("c8ccd8" if i % 3 else "f4f6ff"))
				g.tra(Color("8a3038"), 1, [[x - 5, y + 2], [x - 1, y - 2], [x + 2, y + 1], [x + 6, y - 3]])
			"corte":
				g.tra(Color("c02c3a"), 1.3, [[x - 9, y + 3], [x + 9, y - 3]])
				g.tra(Color("f0a0a0"), .4, [[x - 8, y + 2.2], [x + 8, y - 3.4]])
			"veneno":
				g.elipse(x, y - 5, 4.6, 1.6, 0, Color("9a5ad0"))
				for i in 3: g.punto(x - 3 + i * 3, y + i, .8, Color("9a5ad0"))
			"asfixia":
				for i in 9: g.tra(Color("c8a468" if i % 2 else "94703c"), 1.1, [[x - 9 + i * 2, y - 2], [x - 7 + i * 2, y + 2]])
	return {m = m, base = b, fino = fino}

## Reloj, vela o telegrama, según el texto
static func _hora(p: Dictionary, q: Azar, C: Caso) -> Dictionary:
	var T := C.hora
	var H: Array = Datos.base.horas
	var b := Lamina.new()
	b.mesa(q)
	if "reloj" in p.texto:
		var a := ((8 + T) / 12.0) * 6.283 - 1.571
		var m := Vector2(120 + cos(a) * 18, 68 + sin(a) * 18)
		b.el(123, 72, 46, 46, Color("1c1220"))
		b.el(120, 68, 46, 46, Color("a87c30"))
		b.el(120, 68, 42, 42, Color("e0b858"))
		b.el(120, 68, 37, 37, Color("f0e8d4"))
		b.r(114, 14, 12, 9, Color("c89840"))
		for i in 12: b.r(120 + sin(i * .5236) * 32 - 1, 68 - cos(i * .5236) * 32 - 1, 3, 3, Color("5a4a50"))
		for i in 9: b.ln(178 + i * 6, 96 + sin(i) * 5, 183 + i * 6, 98 + cos(i) * 5, Color("c89840"), 3)
		return {m = m, base = b, fino = func(g: Pincel):
			g.tra(TIN, 2.2, [[120, 68], [m.x, m.y]])
			g.tra(TIN, 1.2, [[120, 68], [120, 40]])
			g.tra(Color("9aa0b4"), .6, [[104, 44], [116, 60], [112, 74], [126, 90]])
			g.tra(Color("9aa0b4"), .5, [[116, 60], [136, 54]])
			for i in range(1, 13):
				var c := i / 12.0 * 6.283 - 1.571
				g.let_(str(i), 120 + cos(c) * 26.5, 68 + sin(c) * 26.5)}
	if "vela" in p.texto:
		var y := 40 + T * 13
		b.el(120, 118, 34, 8, Color("6a4a28"))
		b.el(120, 115, 34, 7, Color("c89840"))
		b.r(106, y, 28, 115 - y, Color("f0e4c8"))
		b.r(106, y, 6, 115 - y, Color("fff8e4"))
		b.el(120, y, 14, 3, Color("fffaf0"))
		b.r(119, y - 7, 2, 7, Color("2a2024"))
		for i in 5: b.r(108 + i * 6, y + 4 + q.i(6), 3, 8 + q.i(12), Color("fff8e4"))
		return {m = Vector2(120, y), base = b, fino = func(g: Pincel):
			for i in range(T, 6):
				g.tra(Color("a07850"), .8, [[106, 40 + i * 13], [134, 40 + i * 13]])
				if i < H.size(): g.let_(H[i], 120, 46 + i * 13, 8)}
	b.hoja(q, 58, 24, 124, 86, "e8d49c")
	b.r(58, 24, 124, 14, Color("c8a860"))
	b.garabato(q, 68, 50, 90)
	b.garabato(q, 68, 58, 100)
	b.garabato(q, 68, 66, 70)
	var a := 0.0
	while a < 6.3:
		b.r(150 + cos(a) * 22, 84 + sin(a) * 15, 2, 2, Color("a84848"))
		a += .06
	return {m = Vector2(150, 84), base = b, fino = func(g: Pincel):
		g.let_("TELEGRAMA", 120, 31, 9)
		g.let_("ENTREGADO", 150, 79, 7, ROJO)
		g.let_(H[T].replace(":00", ":05"), 150, 88, 9, ROJO)}

static func _rasgo(p: Dictionary, q: Azar, C: Caso) -> Dictionary:
	var x: Dictionary = C.gente[C.culpable]
	var b := Lamina.new()
	if p.rasgo == 0: # huella de la palma: el pulgar dice qué mano es
		var s := -1 if x.zurdo else 1
		b.gra("6a4634", "46302a")
		for i in 6: b.r(i * 42, 0, 2, AL, Color("2c1c1c"))
		b.mota(q, 0, 0, AN, AL, Color("7c5642"), 60, 6)
		b.r(196, 54, 12, 26, Color("c89840"))
		b.el(120, 72, 16, 15, Color("54382e"))
		return {m = Vector2(120, 66), base = b, fino = func(g: Pincel):
			var k := Color("e8c8a0", .85)
			g.elipse(120, 72, 9, 10, 0, k)
			for i in 4: g.elipse(120 + s * (8 - i * 5.2), 55 - [0, 3, 4, 1][i], 2, 6.5, 0, k)
			g.elipse(120 - s * 12, 70, 2.4, 6.5, s * -.7, k)
			g.let_("izquierda" if x.zurdo else "derecha", 120, 94, 8, CREMA)}
	if p.rasgo == 1:
		var e: float = [.8, 1.0, 1.2][x.pie]
		b.suelo(q)
		b.el(118, 68, int(62 * e), 30, Color("5a4030"))
		b.el(118, 68, int(62 * e) - 5, 25, Color("6e5040"))
		b.el(138, 68, int(28 * e), 14, Color("44302a"))
		b.el(88, 68, int(14 * e), 11, Color("44302a"))
		return {m = Vector2(150, 68), base = b, fino = func(g: Pincel):
			for i in 7: g.tra(Color("2c1e1c"), 1.2, [[122 + i * 6 * e, 58], [125 + i * 6 * e, 78]])
			g.rec(74, 88, 96, 9, Color("f0d868"))
			for i in 24: g.tra(TIN, .4, [[76 + i * 4, 88], [76 + i * 4, 90 if i % 5 else 92]])
			g.let_("pie %d" % Datos.base.pies[x.pie].to_int(), 150, 68, 10, CREMA)}
	var k := Color(["8a6a4a", "a888d8", "4a4a5c", "c8b078", "6ac090"][x.olor])
	var olor: String = Datos.base.olores[x.olor]
	var m := Vector2(104 + q.i(40), 0)
	m.y = 58 + q.i(20)
	b.mesa(q)
	for j in 74: b.r(66 + sin(j * .21) * 5, 30 + j, 108 + cos(j * .17) * 6, 1, Color("b8b0c4" if j % 19 < 2 else "dcd6e4"))
	for i in 4: b.ln(74 + i * 28, 34, 84 + i * 26, 100, Color("b8b0c4"), 2)
	return {m = m, base = b, fino = func(g: Pincel):
		for i in 14: g.punto(m.x - 8 + i * 37 % 17, m.y - 6 + i * 23 % 13, .7 + i % 3 * .4, k)
		for i in [-1, 0, 1]: g.tra(k, .9, range(16).map(func(j): return [m.x + i * 6 + sin(j * .7) * 1.8, m.y - 8 - j]))
		g.let_(olor, m.x, m.y + 11, minf(8, 100.0 / olor.length()), Color("4a2c50"))}

static func _motivo(p: Dictionary, q: Azar, _C: Caso) -> Dictionary:
	var l := [""]
	for x in p.texto.substr(p.texto.find("«")).split(" "):
		if (l.back() + x).length() > 24: l.append(x)
		else: l[-1] += (" " if l.back() else "") + x
	var b := Lamina.new()
	b.mesa(q)
	b.hoja(q, 60, 36, 120, 60)
	for i in range(0, 120, 4):
		b.r(60 + i, 36, 4, q.i(7), Color("50342a"))
		b.r(60 + i, 96 - q.i(6), 4, 8, Color("46302a"))
	for i in l.size(): b.garabato(q, 72, 56 + i * 10, 94)
	return {m = Vector2(120, 66), base = b, fino = func(g: Pincel):
		g.rec(64, 46, 112, 44, PAPEL)
		for i in l.size(): g.let_(l[i], 120, 66 + (i - (l.size() - 1) / 2.0) * 10, 9)}

## Estante con polvo: la marca limpia de lo que falta…
static func _hueco(p: Dictionary, q: Azar, _C: Caso) -> Dictionary:
	var b := Lamina.new()
	b.mesa(q, "6a4a3c", "4a3230")
	for i in 900: b.r(q.i(AN), 24 + q.i(96), 2, 1, Color("8c7468"))
	b.r(0, 18, AN, 5, Color("2c1c1c"))
	for z in [[18, 14], [36, 10], [204, 18]]:
		b.r(z[0], 40, z[1], 52, Color("58405c"))
		b.r(z[0], 40, z[1], 3, Color("7c5c80"))
	return {m = Vector2(112, 72), base = b, silueta = _silueta(Datos.sitios[p.sitio].herida, 112, 72, "3a2420"), fino = func(g: Pincel):
		g.tra(Color("c8b0a0"), .5, [[70, 98], [154, 98]])
		g.let_("aquí había algo", 112, 106, 8, CREMA)}

## …o el arma que nadie ha tocado
static func _intacta(p: Dictionary, q: Azar, _C: Caso) -> Dictionary:
	var b := Lamina.new()
	b.mesa(q, "6a4a3c", "4a3230")
	b.r(0, 18, AN, 5, Color("2c1c1c"))
	b.arma(Datos.sitios[p.sitio].herida, 116, 72)
	for i in 700: b.r(q.i(AN), 24 + q.i(96), 2, 1, Color("8c746880"))
	return {m = Vector2(126, 64), base = b, fino = func(g: Pincel):
		var k := Color("e4e0ec")
		for i in 7: g.tra(k, .35, [[126, 64], [126 + cos(i * .9) * 15, 64 + sin(i * .9) * 15]])
		for r in [5, 9, 13]: g.tra(k, .35, range(8).map(func(i): return [126 + cos(i * .9) * r, 64 + sin(i * .9) * r]))
		g.let_("polvo intacto", 126, 84, 8, CREMA)}

static func _arma(_p: Dictionary, q: Azar, C: Caso) -> Dictionary:
	var t: String = Datos.sitios[C.arma].herida
	var b := Lamina.new()
	b.mesa(q, "4a4038", "2c2624")
	b.arma(t, 120, 70)
	for z in [[66, 84, 40, "7a6a5c"], [172, 90, 44, "6a5a50"], [96, 42, 34, "5c5048"], [166, 48, 30, "7a6a5c"], [120, 100, 46, "84745f"]]:
		b.el(z[0], z[1], z[2], int(z[2] * .42), Color(z[3]))
		b.el(z[0] - 4, z[1] - 3, int(z[2] * .7), int(z[2] * .2), _mx(z[3], "ffffff", .12))
	return {m = Vector2(134, 70), base = b, silueta = _silueta(t, 120, 70), fino = func(g: Pincel):
		for z in [[0, 0, 3], [5, 3, 1.6], [-4, 4, 1.2]]: g.punto(134 + z[0], 68 + z[1], z[2], Color("8a2430"))
		for i in 4: g.tra(Color("d8ecf8"), .5, [[122 + i * 7, 60], [127 + i * 7, 80]])}

## Cuaderno: entre renglones borrosos solo uno se lee. O un guante con un recibo dentro
static func _registro(p: Dictionary, q: Azar, C: Caso) -> Dictionary:
	var nombre: String = C.gente[p.quien].nombre
	var h: String = Datos.base.horas[p.s]
	var r := 1 + q.i(4)
	var b := Lamina.new()
	b.mesa(q)
	if "guante" in p.texto:
		b.hoja(q, 112, 38, 62, 46)
		b.garabato(q, 118, 52, 48)
		b.garabato(q, 118, 62, 40)
		b.garabato(q, 118, 72, 46)
		var k := Color("7a3c34")
		b.el(82, 84, 30, 22, k)
		for i in 4: b.r(62 + i * 12, 40 + absf(i - 1.5) * 5, 9, 36, k)
		b.el(112, 82, 14, 6, k)
		b.r(58, 100, 50, 8, Color("50261f"))
		return {m = Vector2(142, 62), base = b, fino = func(g: Pincel):
			g.rec(114, 50, 58, 24, PAPEL)
			g.let_(nombre, 143, 57, minf(8, 120.0 / nombre.length()))
			g.let_(h, 143, 68, 10, ROJO)}
	b.hoja(q, 46, 14, 148, 108)
	b.r(118, 14, 2, 108, Color("c8b088"))
	for i in 6: b.garabato(q, 56, 40 + i * 14, 128)
	return {m = Vector2(120, 40 + r * 14), base = b, fino = func(g: Pincel):
		for i in 6:
			var y := 40 + i * 14
			g.rec(50, y - 6, 140, 12, PAPEL)
			if i == r:
				g.let_(h, 120, y - 4, 8, ROJO)
				g.let_(nombre, 120, y + 3, minf(8, 100.0 / nombre.length()))
			else: g.tra(Color("a89890"), .7, range(30).map(func(j): return [56 + j * 4.3, y + sin(j * 2.1 + i * 3) * 2]))}
