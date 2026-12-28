class_name Duelo
## La confrontación final: la persona acusada se defiende y hay que demostrarlo todo.
## Aquí están las preguntas, las respuestas y lo que contesta; juego.gd lo enseña.

## Cada paso: k, p (lo que dice), ops [{t, ok, si o no: réplica}] y largo (respuestas en columna)
static func pasos() -> Array:
	var C: Caso = Partida.C
	var x: Dictionary = C.gente[Partida.E.duelo.quien]
	var cu: Dictionary = C.gente[C.culpable]
	var T := C.hora
	var v: String = C.victima.corto
	var H: Array = Datos.base.horas
	var q := Azar.new(C.semilla * 7 + x.i)
	var ras := []
	if Partida.E.his == 4: ras = range(4).filter(func(k): return Partida.historia.res[k].ok)
	var kr: int = q.elige(ras) if ras else 0
	var l := []
	var ops := []
	for i in H.size():
		ops.append({t = H[i], ok = i == T, r = "%s. Vale, sabes leer un reloj. Eso no me señala a mí." % H[T] if i == T
			else "¿A las %s? A esa hora %s seguía con vida. Pregunta a quien quieras." % [H[i], v] if i < T else "¿A las %s? Para entonces ya era tarde. Ni eso sabes." % H[i]})
	l.append({k = "h", p = q.elige(["¿Yo? Muy bien, delante de todos. ¿Y a qué hora se supone que lo hice?", "Qué disparate. Empecemos por algo fácil: ¿cuándo fue?", "Todo el pueblo te escucha. Dime una hora, si es que la sabes."]), ops = ops})
	ops = []
	for i in 8:
		var a := Caso.may(Datos.sitios[i].arma)
		ops.append({t = a, ok = i == C.arma, r = a + "… Eso lo pudo coger cualquiera." if i == C.arma else a + " sigue en su sitio. Ve a mirar, que aquí te esperamos."})
	l.append({k = "a", p = q.elige(["¿Y con qué? ¿Con las manos?", "Muy bien, ¿y el arma? Porque yo no llevo nada encima.", "Sin arma no hay crimen. ¿Cuál fue?"]), ops = ops})
	ops = []
	for k in Datos.motivos():
		var ok: bool = k == cu.motivo
		ops.append({t = Datos.motivos()[k].n, ok = ok, r = ("¿Quién te ha contado eso? Eso era entre %s y yo." % v if x.i == cu.i else "Puede que alguien tuviera ese motivo. Yo no.") if ok
			else "Eso es verdad, no lo niego. Pero no maté a nadie por ello." if k == x.motivo else "¿Eso? Te lo acabas de inventar. Mira cómo se ríen."})
	l.append({k = "m", p = "¿Y por qué iba yo a querer que muriera %s?" % v, ops = ops})
	ops = []
	for p in Partida.pruebas_hora(x.i):
		if p.s != T: continue
		var con := C.contradice(x.i, T, p)
		ops.append({t = p.texto, ok = con and x.i == cu.i, r = ("Yo… No… Alguien se habrá equivocado. Tiene que haberse equivocado." if x.i == cu.i else "Mentí, sí. %s. Pero eso no es matar." % x.secreto) if con
			else "¿Y eso qué demuestra? Nada. Sigo estando donde dije."})
	l.append({k = "p", largo = true, p = "A las %s yo estaba %s. ¿Qué tienes contra eso?" % [H[T], Caso.en(x.dice[T])], ops = ops})
	if ras:
		ops = []
		for k in 4:
			ops.append({t = ": ".join(Historia.rastro(k, Partida.historia.ras)), ok = k == kr, r = ("Guardaste eso todo este tiempo… Qué detalle." if x.i == cu.i else "Pues compáralo conmigo. No he pisado ese pueblo en mi vida.") if k == kr
				else "No fue eso. Nadie se llevaría una decepción."})
		l.append({k = "e", largo = true, p = "Me acusas de ser Nadie. Pues Nadie estuvo también en %s. ¿Qué rastro dejó allí?" % Partida.historia.pue[kr], ops = ops})
	return l

static func golpes() -> int: return Partida.E.duelo.r.values().count(true)

## Desenlace: se derrumba, cede, lo niega o resulta que era inocente. {x, texto, golpe, tiembla, titulo}
static func desenlace(total: int) -> Dictionary:
	var C: Caso = Partida.C
	var x: Dictionary = C.gente[Partida.E.duelo.quien]
	var T := C.hora
	var n := golpes()
	if x.i == C.culpable:
		if n * 2 < total: return {x = x, texto = "No has demostrado nada. ¡Nada! Soltadme. ¿Por qué me miráis todos así?", golpe = false}
		var f: String = Datos.historia.confesiones[x.motivo]
		return {x = x, golpe = true, texto = "Basta. Basta ya. Fui yo. %s Y ahora, por fin, puedo dejar de mentir." % f if n == total else "Está bien. Fui yo. %s Pero no te creas gran cosa: la mitad la has adivinado." % f}
	for y in C.gente:
		var v = C.vio(y.i, T)
		if y.i != x.i and v != null and v.has(x.i):
			return {x = y, golpe = false, texto = "Un momento. A las %s %s estaba %s. Lo vi con mis propios ojos. Os habéis equivocado de persona." % [Datos.base.horas[T], x.corto, Caso.en(x.ruta[T])]}
	var reg: Array = C.pruebas.filter(func(p): return p.tipo == "registro" and p.quien == x.i and p.s == T)
	return {x = {}, golpe = false, texto = "Alguien enseña un papel desde el fondo: %s %s no pudo ser. Te has equivocado de persona." % [reg[0].texto if reg else "", x.corto]}
