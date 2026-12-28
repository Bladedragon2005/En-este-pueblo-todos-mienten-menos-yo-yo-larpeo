extends Node
## Estado de la partida, carrera, álbum y ajustes, y las cuentas que ayudan a quien juega.
## No dibuja nada: se puede probar sin abrir ventana.

signal cambio  ## algo se ha movido: reloj, pistas, objetivo…

const DIFICULTAD := {
	tranquilo = {n = "Tranquilo", fin = 540, x = .5, cambia = ["Sin límite de tiempo", "Con consejos", "La libreta te ayuda", "Mitad de puntos"]},
	normal = {n = "Normal", fin = 540, x = 1.0, cambia = ["Hasta las 6:00", "Con consejos", "La libreta te ayuda", "Puntos normales"]},
	experto = {n = "Experto", fin = 360, x = 1.5, cambia = ["Hasta las 3:00", "Sin consejos", "La libreta no ayuda", "50% más de puntos"]}}
const RANGOS := [[0, "Aprendiz"], [150, "Detective"], [400, "Inspector"], [800, "Inspector jefe"], [1500, "Comisario"], [2500, "Leyenda"]]
const LOGROS := [["Primer caso", "Resuelve un caso"], ["Pleno", "Consigue 100 puntos"], ["Sin ayuda", "Acierta sin pedir consejos"], ["Ojo clínico", "Acierta sin acusar a nadie en falso"],
	["Madrugador", "Resuelve antes de la una"], ["Por los pelos", "Acierta cuando ya se ha acabado el tiempo"], ["Mano dura", "Acierta en experto"], ["Cazamentiras", "Desmonta tres mentiras en un caso"],
	["Incorruptible", "Rechaza un trato y acierta"], ["Vendido", "Acepta un trato"], ["Corazonada", "Acierta sin haber hablado con todos"], ["Racha", "Resuelve tres casos seguidos"],
	["Turista", "Resuelve un caso en cada temática"], ["Salto de universo", "Resuelve un caso del Multiverso"], ["Vida social", "Conoce a 50 personajes"], ["Veterano", "Cierra 20 casos"],
	["Contra las cuerdas", "Derrumba a la persona culpable sin fallar una respuesta"], ["Vista de lince", "Encuentra ocho pruebas de un caso con la lupa"], ["Fue Nadie", "Atrapa a Nadie en el modo historia"], ["Expediente completo", "Atrapa a Nadie con sus cuatro rastros"]]

var C: Caso
var E := {}        ## lo que ha hecho quien juega en este caso; se guarda entero
var carrera := {xp = 0, casos = 0, resueltos = 0, racha = 0, mejor = 0, logros = {}, temas = {}}
var dias := {}     ## casos diarios cerrados: AAAAMMDD -> {n = mejor nota, ok = resuelto alguna vez}
var historia := {} ## progreso del modo historia (ver historia.gd); vacío si no se ha empezado
var album := {}    ## temática -> {p = {personaje: 1}, r = {vínculo: 1}}
var ajustes := {tema = "", dificultad = "normal", ayuda = true, mejorado = false, completa = true, volumen = {}}
var prueba := false  ## las pruebas automáticas no tocan las partidas de verdad: guardan en _disco
var _disco := {}

func _init() -> void:
	prueba = OS.get_cmdline_user_args().has("--prueba")
	carrera.merge(_lee("carrera"), true)
	album = _lee("album")
	dias = _lee("diario")
	historia = _lee("historia")
	ajustes.merge(_lee("ajustes"), true)

# ---------- guardado ----------
func _lee(n: String) -> Dictionary:
	if prueba: return bytes_to_var(_disco[n]) if _disco.has(n) else {}
	var f := FileAccess.open("user://%s.dat" % n, FileAccess.READ)
	if f == null: return {}
	var d = f.get_var()
	return d if d is Dictionary else {}

func _escribe(n: String, d: Dictionary) -> void:
	if prueba:
		_disco[n] = var_to_bytes(d)
		return
	# Primero a un archivo aparte: si se va la luz, no se pierde lo anterior
	var f := FileAccess.open("user://%s.tmp" % n, FileAccess.WRITE)
	if f == null: return
	f.store_var(d)
	f.close()
	DirAccess.rename_absolute("user://%s.tmp" % n, "user://%s.dat" % n)

func guarda() -> void:
	if not E.is_empty(): _escribe("partida" if E.his < 0 else "capitulo", E) # la historia no pisa el caso suelto

func guarda_ajustes() -> void: _escribe("ajustes", ajustes)

func pendiente() -> Dictionary:
	var e := _lee("partida")
	return e if e.get("semilla", 0) > 0 and e.fin.is_empty() else {}

func guarda_historia() -> void: _escribe("historia", historia)

## El capítulo que se ha dejado a medias, o vacío
func capitulo_pendiente() -> Dictionary:
	if historia.is_empty(): return {}
	var e := _lee("capitulo")
	return e if e.get("his", -1) == historia.cap and e.fin.is_empty() and e.semilla == historia.sem[historia.cap] else {}

func empieza(semilla: int, antes := {}, dia := 0, his := -1) -> void:
	E = antes if not antes.is_empty() else {semilla = semilla, dia = dia, his = his, tema = "multi" if dia else Datos.historia.capitulos[his].tema if his >= 0 else ajustes.tema, dif = "normal" if dia else ajustes.dificultad, acc = 0, sucesos = 0, extra = [], min = 0,
		lugar = -1, x = 60.0, visto = {}, habl = {}, rotas = {}, marca = {}, pos = {}, hilos = [], desc = {}, notas = "", fallos = 0, consejos = 0, ultimo = "", trato = 0, fin = {}}
	E.merge({dia = 0, his = -1, duelo = {}, nadie = false, corrillo = false, lupa = 0}) # lo que no tenían las partidas viejas
	if E.dia: E.dif = "normal" # el diario es igual para todo el mundo
	Datos.pon_tema(E.tema, semilla)
	C = Caso.crea(semilla)
	guarda()

# ---------- tiempo ----------
func fin_min() -> int: return DIFICULTAD[E.dif].fin
func hora_fin() -> String: return "tres" if fin_min() == 360 else "seis"
func sin_tiempo() -> bool: return E.min >= fin_min()
func reloj() -> String:
	var m: int = 21 * 60 + E.min
	return "%02d:%02d" % [(m / 60) % 24, m % 60]

func gasta(m: int) -> void:
	E.acc += 1
	if E.dif != "tranquilo": E.min = mini(fin_min(), E.min + m)
	guarda()
	cambio.emit()

func gana(m: int) -> void:
	if E.dif != "tranquilo": E.min = maxi(0, E.min - m)
	guarda()
	cambio.emit()

# ---------- lo averiguado ----------
func habl(i: int) -> Dictionary: return E.habl.get(i, {})
func halladas() -> Array: return C.pruebas.filter(func(p): return E.visto.has("%d-%d" % [p.sitio, p.rincon]))
func testigos() -> Array: return C.gente.filter(func(x): return habl(x.i).has("ruta"))
func vecino(l: int) -> Dictionary:
	for x in C.gente:
		if x.casa == l: return x
	return {}
func sabe_hora() -> bool: return halladas().any(func(p): return p.tipo == "hora")
func faltan(i: int) -> int: return range(3).filter(func(k): return not E.visto.has("%d-%d" % [i, k])).size()
func ayuda() -> bool: return ajustes.ayuda and E.dif != "experto"

func vistos(x: Dictionary, s: int) -> String:
	var v = C.vio(x.i, s)
	if v == null or v.is_empty(): return "No me fijé en nadie"
	return "Vi a " + Caso.lista(v.map(func(i): return C.victima.corto if i == Caso.VICTIMA else C.gente[i].corto))

func apunta_extra(a: String, b: String) -> void:
	E.extra.append([a, b])
	guarda()

func objetivo() -> String:
	if sin_tiempo(): return "Son las %s: acusa" % hora_fin()
	var f := faltan(C.lugar)
	var r := 6 - testigos().size()
	var s := 0
	for i in 8: s += faltan(i)
	if f: return "Registra %s: %s" % [Datos.sitios[C.lugar].n, "queda 1 rincón" if f == 1 else "quedan %d rincones" % f]
	if r: return "Pregunta dónde estuvieron: " + ("falta 1 persona" if r == 1 else "faltan %d personas" % r)
	if s: return "Sigue registrando: " + ("queda 1 rincón" if s == 1 else "quedan %d rincones" % s)
	if E.rotas.is_empty(): return "Mira las %s en el Horario y desmonta una mentira" % Datos.base.horas[C.hora]
	return "Cuando lo tengas claro, acusa"

## Lo que apoya o desmiente lo que dice x a la hora s, solo con lo ya averiguado: [[a favor, texto]]
func resumen(x: Dictionary, s: int) -> Array:
	var si := []
	var no := []
	var otros := []
	for y in testigos():
		if y.i == x.i: continue
		var v = C.vio(y.i, s)
		if v == null: continue
		if v.has(x.i):
			if y.dice[s] == x.dice[s]: si.append(y.corto)
			else: otros.append([false, "%s le vio %s" % [y.corto, Caso.en(y.dice[s])]])
		elif y.dice[s] == x.dice[s]: no.append(y.corto)
	for p in halladas():
		if p.tipo == "registro" and p.quien == x.i and p.s == s:
			otros.append([true, "Confirma: un registro"] if p.sitio == x.dice[s] else [false, "Un registro le sitúa " + Caso.en(p.sitio)])
	var r := []
	if si: r.append([true, ("Confirman " if si.size() > 1 else "Confirma ") + Caso.lista(si)])
	if no: r.append([false, Caso.lista(no) + (" no le vieron" if no.size() > 1 else " no le vio")])
	return r + otros

func consejo() -> String:
	var T := C.hora
	var S: Array = Datos.sitios
	var ha := halladas()
	if faltan(C.lugar): return "Empieza %s. Allí están la hora, la herida y un trozo de carta." % Caso.en(C.lugar)
	for x in C.gente:
		if not habl(x.i).has("ruta"): return "%s aún no te ha dicho dónde estuvo. Está %s." % [x.corto, Caso.en(x.casa)]
	for p in C.pruebas:
		if p.tipo == "registro" and p.s == T and not ha.has(p): return "Registra bien %s. Quedó constancia de alguien justo a la hora del crimen." % S[p.sitio].n
	var solos := C.gente.filter(func(x): return not resumen(x, T).any(func(z): return z[0]) and not ha.any(func(p): return p.tipo == "registro" and p.quien == x.i and p.s == T))
	if solos.size() == 1:
		for x in C.gente:
			if x.dice[T] != x.ruta[T] and not E.rotas.has(x.i): return "A las %s hay quien dice haber estado en un sitio donde otros no le vieron. Mira esa columna y empieza por %s." % [Datos.base.horas[T], x.corto]
	for p in C.pruebas:
		if p.tipo == "arma" and not ha.has(p): return "Hay algo escondido %s." % Caso.en(p.sitio)
	for x in C.gente:
		if x.sabe.has(C.culpable) and not habl(x.i).has("rumor"): return "Pregunta a %s qué se cuenta del resto. Te ayudará con el motivo." % x.corto
	return "Descarta a quien tenga a alguien o algo que le sitúe lejos a las %s. Solo queda una persona." % Datos.base.horas[T]

## Testimonios y registros que se pueden usar contra alguien, por horas: [{s, texto, test|quien}]
func pruebas_hora(menos: int) -> Array:
	var l := []
	for s in 5:
		var h: String = Datos.base.horas[s]
		for y in testigos():
			if y.i != menos: l.append({test = y.i, s = s, texto = "%s. %s, %s: «%s»" % [h, y.corto, Caso.en(y.dice[s]), vistos(y, s)]})
		for p in halladas():
			if p.tipo == "registro" and p.s == s: l.append({quien = p.quien, s = s, texto = "%s. %s: %s" % [h, Caso.may(Datos.sitios[p.sitio].n), p.texto]})
	return l

func rasgos(x: Dictionary) -> String:
	return "%s, pie %s y huele a %s" % [("zurda" if x.zurdo else "diestra") if x.mujer else ("zurdo" if x.zurdo else "diestro"), Datos.base.pies[x.pie], Datos.base.olores[x.olor]]

# ---------- acusación y carrera ----------
## Cierra el caso con lo demostrado en la confrontación (E.duelo)
func resuelve() -> void:
	var r: Dictionary = E.duelo.r
	var f := {quien = E.duelo.quien, ok = E.duelo.quien == C.culpable}
	for k in r: f[k] = r[k] # h hora, a arma, m motivo, p prueba, e rastro de Nadie (no puntúa)
	f.todo = f.ok and r.values().all(func(v): return v)
	f.n = maxi(0, (40 if f.ok else 0) + (10 if f.h else 0) + (15 if f.a else 0) + (15 if f.m else 0) + (20 if f.p else 0) - 5 * E.consejos - (10 if E.trato == 1 else 0))
	if E.his >= 0:
		historia.res.append({n = f.n, ok = f.ok})
		guarda_historia()
	E.fin = f
	var antes := rango()
	f.xp = roundi(f.n * DIFICULTAD[E.dif].x)
	carrera.xp += f.xp
	carrera.casos += 1
	carrera.mejor = maxi(carrera.mejor, f.n)
	if f.ok:
		carrera.resueltos += 1
		carrera.racha += 1
		carrera.temas[E.tema] = 1
	else: carrera.racha = 0
	f.logros = []
	for l in LOGROS:
		if not carrera.logros.has(l[0]) and _logro(l[0], f):
			carrera.logros[l[0]] = 1
			f.logros.append(l[0])
	f.sube = rango() if rango() != antes else ""
	_escribe("carrera", carrera)
	apunta_dia()
	guarda()

## De cada día se guarda la mejor nota
func apunta_dia() -> void:
	var k: int = E.dia
	if k == 0: return
	var a: Dictionary = dias.get(k, {n = 0, ok = false})
	dias[k] = {n = maxi(E.fin.n, a.n), ok = E.fin.ok or a.ok}
	_escribe("diario", dias)

## El caso, dicho con palabras
func nombre_caso() -> String:
	if E.his >= 0: return "capítulo %d" % (E.his + 1)
	if E.dia: return "caso diario del " + Diario.fecha(E.dia)
	return "caso %d%s" % [C.semilla, "" if Datos.clave == "" else " de " + Datos.nombre_tema(Datos.clave)]

func rango() -> String:
	return RANGOS.filter(func(r): return carrera.xp >= r[0]).back()[1]

func _logro(n: String, f: Dictionary) -> bool:
	match n:
		"Primer caso": return f.ok
		"Pleno": return f.n >= 100
		"Sin ayuda": return f.ok and E.consejos == 0
		"Ojo clínico": return f.ok and E.fallos == 0 and not E.rotas.is_empty()
		"Madrugador": return f.ok and E.dif != "tranquilo" and E.min <= 240
		"Por los pelos": return f.ok and sin_tiempo()
		"Mano dura": return f.ok and E.dif == "experto"
		"Cazamentiras": return E.rotas.size() > 2
		"Incorruptible": return f.ok and E.trato == -1
		"Vendido": return E.trato == 1
		"Corazonada": return f.ok and testigos().size() < 6
		"Racha": return carrera.racha >= 3
		"Turista": return ([""] + Datos.UNIVERSOS + ["multi"]).all(func(t): return carrera.temas.has(t)) # Cerezos no hace falta
		"Salto de universo": return f.ok and E.tema == "multi"
		"Vida social": return conocidos() >= 50
		"Veterano": return carrera.casos >= 20
		"Contra las cuerdas": return f.todo
		"Vista de lince": return E.lupa >= 8
		"Fue Nadie": return f.ok and E.his == 4
		"Expediente completo": return f.ok and E.his == 4 and historia.res.slice(0, 4).all(func(r): return r.ok)
	return false

# ---------- álbum ----------
func conocidos(de: Array = album.keys()) -> int:
	var n := 0
	for k in de.filter(func(z): return album.has(z)): n += album[k].p.size()
	return n

func _album(k: String, id: String, que: String) -> void:
	if k == "": return
	if not album.has(k): album[k] = {p = {}, r = {}}
	if album[k][que].has(id): return
	album[k][que][id] = 1
	_escribe("album", album)

func conoce(x: Dictionary) -> void: _album(x.get("origen", ""), x.get("dibujo", ""), "p")
func descubre(v) -> void:
	if v != null: _album(v.origen, v.id, "r")
