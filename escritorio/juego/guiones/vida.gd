class_name Vida
## Vida en la calle: los vecinos pasean junto a su puerta y comentan según lo que has averiguado. Nadie huye.
## Se pone nerviosa la gente que miente a la hora del crimen: la culpable y también quien esconde otra cosa.

const CERCA_NERVIOS := 90.0
const CERCA_VOZ := 62.0
const ACCIONES_CORRILLO := 11

var paseo: Array = []   ## [{x (persona), a, b (tramo por el que pasea), px, d (hacia dónde mira), f (fase), v}]
var corrillo := {}      ## dos vecinos hablando: x, v (lo que se oye, ver verdad())

func saca_gente() -> void:
	corrillo = {}
	paseo = []
	for x in Partida.C.gente:
		var q := Azar.new(Partida.C.semilla * 13 + x.i)
		var puerta := Mundo.puerta(x.casa)
		var lado := -1 if x.casa == 7 or (q.f() < .5 and x.casa) else 1
		var g := {x = x, a = puerta + lado * 34, b = puerta + lado * 78, px = float(puerta + lado * (40 + q.i(30))), d = lado, v = 0}
		g.f = q.f() * 9
		paseo.append(g)

static func nerviosa(x: Dictionary) -> bool: return not Partida.E.rotas.has(x.i) and (x.i == Partida.C.culpable or x.has("miente"))

## Los que pasean, sin los dos del corrillo
func fuera() -> Array: return paseo.filter(func(g): return corrillo.is_empty() or not corrillo.v.p.has(g.x.i))

## Quien está más cerca de x, o vacío
func cercana(x: float) -> Dictionary:
	var mejor := {}
	for g in fuera():
		var d := absf(g.px - x)
		if d < CERCA_VOZ and (mejor.is_empty() or d < absf(mejor.px - x)): mejor = g
	return mejor

## Lo que dice al verte. Cambia cada 14 segundos.
static func comenta(x: Dictionary, t: float) -> String:
	var C: Caso = Partida.C
	var h := Partida.habl(x.i)
	var turno := int(t / 14)
	var e := func(l: Array) -> String: return l[(x.i * 3 + C.semilla + turno) % l.size()]
	if Partida.E.rotas.has(x.i):
		return e.call(["No tengo nada más que decir.", "Deja de seguirme con la mirada."] if x.i == C.culpable else ["No se lo cuentes a nadie, por favor.", "Mentí, pero no por lo que crees."])
	if nerviosa(x):
		return e.call(["¿Otra vez? Ya te lo dije todo. Todo.", "¿Por qué me miras así?", "Yo estaba donde dije. De verdad."] if h.has("ruta")
			else ["¿A mí? ¿Preguntarme a mí?", "Hace calor esta noche, ¿no?", "No, si yo no sé nada de nada."])
	if not h.has("ruta"):
		return e.call(["Todavía no me creo lo de %s." % C.victima.corto, "¿Vienes a preguntar? Aquí estoy.", "Qué noche más larga.", "Esta calle nunca había estado tan callada."])
	if turno % 2:
		for y in C.gente:
			if y.i != x.i and Partida.habl(y.i).has("rumor") and y.sabe.has(x.i): return "Ya sé lo que va contando %s de mí." % y.corto
	return e.call(["Ya te dije lo que sabía.", "¿Sabes ya quién ha sido?", "A ver si amanece de una vez.", "Ten cuidado ahí fuera."])

static func _ve(y: Dictionary, s: int, x: Dictionary) -> bool:
	var v = Partida.C.vio(y.i, s)
	return v != null and v.has(x.i)

## Algo que siempre es cierto y nunca exculpa a la culpable: «y» se lo cuenta a «z», y vio a «o» a la hora «h»
static func verdad(q: Azar) -> Dictionary:
	var C: Caso = Partida.C
	var T := C.hora
	var l := []
	for x in C.gente:
		if x.i == C.culpable: continue
		for y in C.gente:
			if y.i != x.i and _ve(y, T, x):
				l.append([y, x])
				break
	var par: Array = q.elige(l)
	var y: Dictionary = par[0]
	var o: Dictionary = par[1]
	var z: Dictionary = q.elige(C.gente.filter(func(g): return g.i != o.i and g.i != y.i and g.i != C.culpable))
	var h := T
	if not Partida.sabe_hora(): # sin saber aún la hora del crimen, mejor algo de la hora anterior
		var antes := C.gente.filter(func(g): return g.i != y.i and _ve(y, T - 1, g))
		if antes:
			o = q.elige(antes)
			h = T - 1
	return {p = [y.i, z.i], y = y, z = z, o = o, h = h}

## Un corrillo por caso, a un lado de quien juega
func junta(x: float) -> void:
	corrillo = {x = clampf(x + (-210 if x > Mundo.LARGO / 2.0 else 210), 60, Mundo.LARGO - 60), v = verdad(Azar.new(Partida.C.semilla * 17 + 3))}

func mueve(x: float, t: float, dt: float) -> void:
	if corrillo and Partida.E.corrillo and absf(corrillo.x - x) > 300: corrillo = {}
	for g in paseo:
		g.v = 0
		if absf(g.px - x) < 44: g.d = 1 if x > g.px else -1
		elif sin(t * .31 + g.f) <= .25:
			g.px += g.d * 22 * dt
			g.v = g.d
			var a := minf(g.a, g.b)
			var b := maxf(g.a, g.b)
			if g.px < a:
				g.px = a
				g.d = 1
			if g.px > b:
				g.px = b
				g.d = -1

## Lo que hay que dibujar, en el formato de Mundo.figuras
func figuras(x: float, cam: float, t: float) -> Array:
	var l := []
	for g in fuera():
		var n: bool = absf(g.px - x) < CERCA_NERVIOS and nerviosa(g.x)
		var px: float = g.px - cam + (1 if n and fmod(t * 9, 2) < 1 else 0)
		if px < -20 or px > Mundo.AN + 20: continue
		l.append({x = g.x, px = px, py = Mundo.SUE + 4, anda = g.v != 0, dir = g.d, fase = g.f, sudor = n})
	if corrillo:
		for k in 2: l.append({x = Partida.C.gente[corrillo.v.p[k]], px = corrillo.x - cam + (13 if k else -13), py = Mundo.SUE + 4, dir = -1 if k else 1, fase = k * 2.0})
	return l
