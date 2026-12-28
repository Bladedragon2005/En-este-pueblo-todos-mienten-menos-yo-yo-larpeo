class_name Historia
## Modo historia: cinco casos seguidos. En los cuatro primeros atrapas a quien lo hizo, pero alguien que se
## hace llamar Nadie se lo había preparado todo y se escapa dejando un rastro. En el quinto, Nadie es una de
## las seis personas sospechosas y sus rasgos coinciden con los rastros. Mismo número, misma historia que en la web.
## Partida.historia = {n, cap, sem[5], pue[5], fuera[], ras{}, res[], int}

static func caps() -> Array: return Datos.historia.capitulos

## Un caso válido para el capítulo: nadie que muriera o fuera detenido antes puede volver a salir
static func _busca(k: int, q: Azar, fuera: Dictionary, vale := Callable()) -> Caso:
	for i in 4000:
		var s := 1 + q.i(99999)
		Datos.pon_tema(caps()[k].tema, s)
		var c := Caso.crea(s)
		if not fuera.has(c.victima.nombre) and not c.gente.any(func(x): return fuera.has(x.nombre)) and (not vale.is_valid() or vale.call(c)): return c
	push_error("Sin capítulo")
	return null

static func _rasgos(c: Caso) -> Dictionary:
	var x: Dictionary = c.gente[c.culpable]
	return {zurdo = x.zurdo, pie = x.pie, olor = x.olor, motivo = x.motivo}

static func _salen(c: Caso) -> Array: return [c.victima.nombre, c.gente[c.culpable].nombre]
static func _reparto(c: Caso) -> Dictionary: return _conjunto(c.gente.map(func(x): return x.nombre) + [c.victima.nombre])
static func _conjunto(l: Array) -> Dictionary:
	var d := {}
	for x in l: d[x] = 1
	return d

## Primero el final, porque los rastros salen de quien resulte ser Nadie
static func plan(n: int) -> Dictionary:
	var antes := [Datos.clave, Datos.semilla_tema]
	var q := Azar.new(n + 4242)
	var f := _busca(4, q, {})
	var rep := _reparto(f)
	var H := {n = n, cap = 0, sem = [], pue = [], fuera = [], ras = _rasgos(f), res = [], int = 0}
	for k in 4:
		var c := _busca(k, q, _conjunto(H.fuera), func(c): return not _salen(c).any(func(x): return rep.has(x)))
		H.sem.append(c.semilla)
		H.pue.append(c.pueblo)
		H.fuera += _salen(c)
	H.sem.append(f.semilla)
	H.pue.append(f.pueblo)
	Datos.pon_tema(antes[0], antes[1])
	return H

## Otro caso para repetir un capítulo. En el final, Nadie cambia de cara, pero no de mano, pie ni olor
static func otro(H: Dictionary) -> void:
	var antes := [Datos.clave, Datos.semilla_tema]
	var k: int = H.cap
	H.int += 1
	var q := Azar.new(H.n + 777 * H.int + k)
	var c: Caso
	if k == 4:
		c = _busca(4, q, _conjunto(H.fuera), func(c):
			var r := _rasgos(c)
			return c.semilla != H.sem[4] and r.zurdo == H.ras.zurdo and r.pie == H.ras.pie and r.olor == H.ras.olor)
		H.ras = _rasgos(c)
	else:
		Datos.pon_tema("multi", H.sem[4])
		var rep := _reparto(Caso.crea(H.sem[4]))
		c = _busca(k, q, _conjunto(H.fuera), func(c): return c.semilla != H.sem[k] and not _salen(c).any(func(x): return rep.has(x)))
		H.fuera += _salen(c)
	H.sem[k] = c.semilla
	H.pue[k] = c.pueblo
	H.res.resize(k)
	Datos.pon_tema(antes[0], antes[1])

## Lo que Nadie deja atrás al final del capítulo k: [título, texto]
static func rastro(k: int, r: Dictionary) -> Array:
	match k:
		0: return ["Una mano", "Escribe y se agarra con la " + ("izquierda" if r.zurdo else "derecha")]
		1: return ["Una huella", "Pie " + Datos.base.pies[r.pie]]
		2: return ["Un olor", "Huele a " + Datos.base.olores[r.olor]]
	return ["Un trozo de carta", Datos.base.motivos_tema[r.motivo].f]

## Texto del capítulo que se está jugando: intro, tarj, voz o fin
static func frase(cual: String) -> String:
	var C: Caso = Partida.C
	return Caso.rell(caps()[Partida.E.his][cual], {p = C.pueblo, v = C.victima.corto, x = C.gente[C.culpable].corto})

static func estado() -> String:
	var H: Dictionary = Partida.historia
	if H.is_empty(): return "Cinco casos y un misterio"
	if H.res.size() > 4 and H.res[4].ok: return "Terminado"
	return "Capítulo %d de %d%s" % [H.cap + 1, caps().size(), ", a medias" if Partida.capitulo_pendiente() else ""]
