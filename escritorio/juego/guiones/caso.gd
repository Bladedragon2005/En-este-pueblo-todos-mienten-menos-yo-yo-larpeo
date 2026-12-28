class_name Caso
## Generador de casos. Todo sale de un número. Reglas que se cumplen siempre:
## 1) las pruebas físicas no mienten; 2) cada cual solo miente sobre dónde estuvo, nunca sobre a quién vio;
## 3) hay una sola persona culpable y todo inocente tiene coartada comprobable a la hora del crimen.

const VICTIMA := -1  ## así aparece la víctima en las listas de "a quién vio"

var semilla: int
var pueblo: String
var victima: Dictionary
var gente: Array = []     ## seis sospechosos: i, nombre, corto, mujer, casa, oficio, motivo, secreto, ruta[5], dice[5]…
var pruebas: Array = []   ## id, sitio, rincon, tipo, titulo, texto…
var culpable: int
var hora: int
var lugar: int
var arma: int
var escondite: int
var encajan: Array

static func crea(n: int) -> Caso:
	for k in 400:
		var c := Caso.new()
		if c._intento(n, k) and c.revisa().is_empty():
			return c
	push_error("Sin caso para %d" % n)
	return null

# ---------- frases ----------
static func en(i: int) -> String: return "en " + Datos.sitios[i].n
static func rell(s: String, o: Dictionary) -> String:
	for k in o: s = s.replace("{" + k + "}", str(o[k]))
	return s
static func may(s: String) -> String: return s.left(1).to_upper() + s.substr(1)
static func lista(l: Array) -> String:
	if l.size() < 2: return "".join(l)
	return ", ".join(l.slice(0, -1)) + " y " + l[-1]

## Lo que se cuenta de alguien: su posible motivo
func chisme(x: Dictionary) -> String:
	return may(x.motivo_dicho) + "."

## Vínculos entre sospechosos de este caso
func vinculos(x: Dictionary) -> Array:
	if Datos.clave == "": return []
	return Datos.tema.vinculos.filter(func(r):
		return (r.a == x.corto or r.b == x.corto) and gente.any(func(y): return y.i != x.i and (y.corto == r.a or y.corto == r.b)))

# ---------- reparto ----------
## Primero la víctima; después, gente con iniciales y motivos distintos, buscando que se conozcan
static func _elenco(n: int) -> Array:
	var T: Dictionary = Datos.tema
	var q := Azar.new(n + 17)
	var v: Dictionary = q.elige(T.personajes)
	var l := []
	var ini := {v.corto[0]: 1}
	var tipos := {}
	var pool := q.mezcla(T.personajes)
	var contra := {}
	for r in T.vinculos:
		if r.b == v.corto and not contra.has(r.a): contra[r.a] = r
	while l.size() < 6:
		var op := []
		for p in pool:
			if ini.has(p.corto[0]): continue
			var r = contra.get(p.corto)
			var tipo: String = r.tipo if r else p.motivo
			if tipos.has(tipo): continue
			var x: Dictionary = p.duplicate()
			x.motivo = tipo
			x.vinculo = r
			if r:
				x.motivo_dicho = r.texto
			else:
				var t: String = p.motivo_texto
				var suelto := ["{v}", "el ", "la ", "él ", "su ", "en su "].any(func(z): return t.begins_with(z))
				x.motivo_dicho = p.nombre + (" tiene cuentas pendientes: " if suelto else " ") + rell(t, {v = v.corto})
			op.append(x)
		if op.is_empty(): return []
		var a: Array
		if l.size() < 2:
			a = op.filter(func(p): return p.vinculo != null)
		else:
			var ex: Array = T.cruces if l.size() < 3 and not T.cruces.is_empty() else T.vinculos
			var amigos := {}
			for r in ex:
				if l.any(func(x): return x.corto == r.a): amigos[r.b] = 1
				if l.any(func(x): return x.corto == r.b): amigos[r.a] = 1
			a = op.filter(func(p): return amigos.has(p.corto))
		var p: Dictionary = q.elige(a) if not a.is_empty() and q.f() < .7 else q.elige(op)
		l.append(p)
		ini[p.corto[0]] = 1
		tipos[p.motivo] = 1
	l = q.mezcla(l)
	l.append(v)
	return l

# ---------- generación ----------
func _intento(n: int, k: int) -> bool:
	var B: Dictionary = Datos.base
	var S: Array = Datos.sitios
	var con_tema := Datos.clave != ""
	var q := Azar.new(n * 1000 + k)
	semilla = n
	pueblo = q.elige(Datos.tema.pueblos if con_tema else B.pueblos)
	var ape := q.mezcla(B.apellidos)
	var noms := [q.mezcla(B.nombres[0]), q.mezcla(B.nombres[1])]
	var nombra := func(mujer: int) -> String: return noms[0 if mujer else 1].pop_back() + " " + ape.pop_back()
	var el := []
	if con_tema:
		el = _elenco(n * 1000 + k)
		if el.is_empty(): return false
	var vg := q.i(2)
	if con_tema:
		victima = el[6].duplicate()
	else:
		var nv: String = nombra.call(vg)
		victima = {mujer = vg == 1, nombre = nv, oficio = q.elige(B.victimas)[vg], corto = nv.get_slice(" ", 0)}
	victima.i = VICTIMA
	victima.cuerpo = "%s/%s" % [victima.origen, victima.dibujo] if con_tema else "clasico/victima%d_%d" % [vg, victima.nombre.length() % 6]
	var casas := q.mezcla([0, 1, 2, 3, 4, 5, 6, 7]).slice(0, 6)
	var mot := q.mezcla(B.motivos.keys())
	var sec := q.mezcla(B.secretos)
	var tem := q.mezcla(B.temples)
	for i in 6:
		var g := q.i(2)
		var nm: String = nombra.call(g)
		var x := {i = i, mujer = g == 1, nombre = nm, corto = nm.get_slice(" ", 0), casa = casas[i], oficio = S[casas[i]].oficio[1 if g else 0],
			motivo = mot[i], secreto = sec[i], temple = tem[i], zurdo = q.f() < .4, pie = q.i(3), olor = q.i(5), historia = "", vinculo = null, origen = "", dibujo = ""}
		var cara := q.i(1000000000)
		if con_tema:
			var e: Dictionary = el[i]
			for c in ["nombre", "corto", "mujer", "oficio", "motivo", "motivo_dicho", "vinculo", "secreto", "historia", "origen", "dibujo"]: x[c] = e[c]
			x.temple = e.saludo
			x.cuerpo = "%s/%s" % [e.origen, e.dibujo]
		else:
			x.motivo_dicho = rell(B.motivos[x.motivo].c, {p = x.nombre, v = victima.corto})
			x.cuerpo = "clasico/%d%d_%d" % [x.casa, g, cara % 12]
		gente.append(x)
	culpable = q.i(6)
	hora = 1 + q.i(3)
	var T := hora
	var tres := q.mezcla([0, 1, 2, 3, 4, 5, 6, 7])
	lugar = tres[0]; arma = tres[1]; escondite = tres[2]
	var ino := q.mezcla([0, 1, 2, 3, 4, 5].filter(func(i): return i != culpable))
	var pat: Array = q.elige([[2, 2, 1], [3, 1, 1], [2, 1, 1, 1]])
	var libres := q.mezcla([0, 1, 2, 3, 4, 5, 6, 7].filter(func(p): return p != lugar))
	for x in gente: x.ruta = [0, 0, 0, 0, 0]
	# la hora del crimen
	gente[culpable].ruta[T] = lugar
	var grupos := []
	var z := 0
	for m in pat:
		var p: int = libres.pop_back()
		var g: Array = ino.slice(z, z + m)
		z += m
		grupos.append({p = p, g = g})
		for i in g: gente[i].ruta[T] = p
	# las demás horas
	for s in 5:
		if s == T: continue
		var ab := q.mezcla([0, 1, 2, 3, 4, 5, 6, 7].filter(func(p): return s < T or p != lugar)).slice(0, 4)
		for x in gente: x.ruta[s] = q.elige(ab)
	gente[culpable].ruta[T - 1] = arma
	gente[culpable].ruta[T + 1] = escondite
	victima.ruta = [-1, -1, -1, -1, -1]
	for s in T: victima.ruta[s] = gente[q.elige(ino)].ruta[s]
	if victima.ruta[T - 1] == arma: return false
	victima.ruta[T] = lugar
	# las mentiras
	for x in gente: x.dice = x.ruta.duplicate()
	var llenos := grupos.filter(func(g): return g.g.size() > 1)
	var solos := grupos.filter(func(g): return g.g.size() == 1)
	gente[culpable].dice[T] = q.elige(llenos).p
	var menten := []
	for i in solos.size():
		if i == 0 or q.f() < .45: menten.append(solos[i])
	for g in menten:
		var x: Dictionary = gente[g.g[0]]
		x.dice[T] = q.elige(llenos).p
		x.miente = T
	# las pruebas
	var horas: Array = B.horas
	var A: Dictionary = S[arma]
	_pon(lugar, 0, "herida", "La herida", B.heridas[A.herida])
	var frase: String = q.elige(["El reloj de bolsillo se rompió en la caída. Las agujas marcan las {h}.", "La vela se encendió a las 20:00 y pierde una marca por hora. Se apagó con {n} de menos.", "Hay un telegrama sin abrir. El cartero lo entregó en mano a las {a}, y nadie contestó cuando volvió a las {d}."])
	_pon(lugar, 0, "hora", "La hora", rell(frase, {h = horas[T], n = "una marca" if T == 1 else "%d marcas" % T, a = horas[T].replace(":00", ":05"), d = horas[T].replace(":00", ":50")}))
	var cx: Dictionary = gente[culpable]
	var par: Array = q.elige([[0, 1], [0, 2], [1, 2]])
	var tx := [["Mano", "El ataque vino por la %s: fue una persona %s." % (["izquierda", "zurda"] if cx.zurdo else ["derecha", "diestra"])],
		["Una huella", "Una pisada de barro que no es de la víctima: pie %s." % B.pies[cx.pie]], ["Un olor", "En la tela queda un olor ajeno: %s." % B.olores[cx.olor]]]
	encajan = gente.filter(func(x): return par.all(func(r): return encaja(x, r))).map(func(x): return x.i)
	for i in 2: _pon(lugar, i + 1, "rasgo", tx[par[i]][0], tx[par[i]][1], {rasgo = par[i]})
	_pon(lugar, 1, "motivo", "Carta rota", "Un trozo de carta con la letra de la víctima: " + Datos.motivos()[cx.motivo].f)
	var gemela := -1
	for i in 8:
		if i != arma and S[i].herida == A.herida: gemela = i; break
	_pon(arma, 2, "hueco", "Falta algo", "Aquí siempre está %s. Hoy solo queda su marca en el polvo." % A.arma)
	_pon(escondite, q.i(3), "arma", may(A.arma), "%s, a escondidas entre trapos húmedos. Alguien ha intentado limpiar%s." % [may(A.arma), "la" if A.arma.begins_with("la ") else "lo"])
	if gemela != lugar:
		_pon(gemela, 2, "intacta", may(S[gemela].arma), "%s sigue en su sitio, con el polvo intacto. No se ha usado." % may(S[gemela].arma))
	for g in solos: _registro(q, g.g[0], T)
	var extra := 0
	for s in q.mezcla([0, 1, 2, 3, 4]):
		if s == T or extra > 2: continue
		var x: Dictionary = q.elige(gente)
		if x.i != culpable or s != T + 1:
			_registro(q, x.i, s)
			extra += 1
	var an := q.mezcla([0, 1, 2, 3, 4, 5])
	for j in 6: gente[an[j]].sabe = [an[(j + 1) % 6], an[(j + 2) % 6]]
	return true

func _pon(sitio: int, rincon: int, tipo: String, titulo: String, texto: String, extra := {}) -> void:
	var p := {id = "p%d" % pruebas.size(), sitio = sitio, rincon = rincon, tipo = tipo, titulo = titulo, texto = texto}
	p.merge(extra)
	pruebas.append(p)

func _registro(q: Azar, i: int, s: int) -> void:
	var x: Dictionary = gente[i]
	var h: String = Datos.base.horas[s]
	var t := "Un guante olvidado con un recibo dentro: %s, %s." % [x.nombre, h] if x.get("miente", -1) == s else rell(Datos.sitios[x.ruta[s]].registro, {h = h, p = x.nombre})
	_pon(x.ruta[s], q.i(3), "registro", "%s, %s" % [x.corto, h], t, {quien = i, s = s})

# ---------- lógica ----------
## A quién vio i a la hora s (null si mintió sobre esa hora). Incluye VICTIMA.
func vio(i: int, s: int):
	var x: Dictionary = gente[i]
	if x.dice[s] != x.ruta[s]: return null
	var l := []
	for y in gente:
		if y.i != i and y.ruta[s] == x.ruta[s]: l.append(y.i)
	if victima.ruta[s] == x.ruta[s]: l.append(VICTIMA)
	return l

## ¿Coincide ese rasgo (0 mano, 1 huella, 2 olor) con el de la persona culpable?
func encaja(x: Dictionary, rasgo: int) -> bool:
	var campo: String = ["zurdo", "pie", "olor"][rasgo]
	return x[campo] == gente[culpable][campo]

## ¿Contradice p lo que dice i sobre la hora s? p = {s, quien} (registro) o {s, test} (testimonio)
func contradice(i: int, s: int, p: Dictionary) -> bool:
	if p.s != s: return false
	var x: Dictionary = gente[i]
	if p.has("test"):
		if p.test == i: return false
		var v = vio(p.test, s)
		if v == null: return false
		return (gente[p.test].ruta[s] != x.dice[s]) if v.has(i) else (gente[p.test].ruta[s] == x.dice[s])
	return p.quien == i and x.ruta[s] != x.dice[s]

## El resolvedor solo usa lo que el jugador puede averiguar. Devuelve los fallos del caso.
func revisa() -> Array:
	var e := []
	var T := hora
	var sin := []
	for x in gente:
		var visto := gente.any(func(y): return y.i != x.i and vio(y.i, T) != null and vio(y.i, T).has(x.i))
		var reg := pruebas.any(func(p): return p.tipo == "registro" and p.quien == x.i and p.s == T)
		if not visto and not reg: sin.append(x.i)
	if sin != [culpable]: e.append("coartadas")
	for x in gente:
		for s in 5:
			if x.dice[s] != x.ruta[s] and not gente.any(func(y): return contradice(x.i, s, {test = y.i, s = s})): e.append("mentira sin desmontar")
	if not encajan.has(culpable) or encajan.size() < 2 or encajan.size() > 3: e.append("rasgos")
	if not gente.any(func(x): return vio(x.i, T - 1) != null and vio(x.i, T - 1).has(VICTIMA)): e.append("última vez")
	var ini := {}
	for x in gente: ini[x.corto[0]] = 1
	if ini.size() < 6: e.append("nombres")
	if gente.any(func(x): return (x.ruta[T] == lugar and x.i != culpable) or x.ruta.slice(T + 1).has(lugar)): e.append("escena")
	return e

## Resumen de una línea, para comparar con la versión web
func huella() -> String:
	return JSON.stringify([pueblo, victima.nombre, victima.oficio, victima.ruta.slice(0, hora + 1), culpable, hora, lugar, arma, escondite,
		gente.map(func(x): return [x.nombre, x.oficio, x.casa, x.motivo, x.motivo_dicho, x.secreto, x.temple, x.zurdo, x.pie, x.olor, x.ruta, x.dice, x.sabe]),
		pruebas.map(func(p): return [p.sitio, p.rincon, p.tipo, p.titulo, p.texto])])
