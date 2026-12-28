class_name Hoja
extends PanelContainer
## La hoja de papel donde se abre todo: el caso, la libreta, el álbum, la carrera y la acusación.

const PESTANAS := {pistas = "Pistas", horas = "Horario", gente = "Sospechosos", corcho = "Corcho", notas = "Notas", mapa = "Mapa", nadie = "Expediente"}
const MEDIA := 860
const ANCHA := 1180

var juego: Node
var caben: VBoxContainer
var cabeza: HFlowContainer
var rueda: ScrollContainer
var pestana := "pistas"
var mes := 0        ## AAAAMM del calendario abierto; 0 si la hoja es otra
var fija := false   ## no se cierra pulsando fuera

func _init(j: Node) -> void:
	juego = j
	add_theme_stylebox_override("panel", Estilo.caja(Estilo.PAPEL, Vector4(24, 24, 24, 24)))
	var c := VBoxContainer.new()
	c.add_theme_constant_override("separation", 14)
	add_child(c)
	var arriba := HBoxContainer.new()
	c.add_child(arriba)
	cabeza = Estilo.fila([], 6)
	cabeza.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	arriba.add_child(cabeza)
	var x := Estilo.boton("X", func(): juego.cierra())
	x.custom_minimum_size.x = 44
	x.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	arriba.add_child(x)
	rueda = ScrollContainer.new()
	rueda.size_flags_vertical = Control.SIZE_EXPAND_FILL
	rueda.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	c.add_child(rueda)

func abre(cab: Array, hijos: Array, ancho_ := 700, f := false) -> void:
	fija = f
	mes = 0
	Estilo.vacia(cabeza)
	for z in rueda.get_children():
		if z is Control:
			rueda.remove_child(z)
			z.queue_free()
	for z in cab: cabeza.add_child(z)
	var margen := MarginContainer.new()
	margen.add_theme_constant_override("margin_right", 14)
	margen.size_flags_horizontal = SIZE_EXPAND_FILL
	margen.size_flags_vertical = SIZE_EXPAND_FILL
	caben = Estilo.columna(hijos, 12)
	margen.add_child(caben)
	rueda.add_child(margen)
	rueda.scroll_vertical = 0
	ancho = ancho_
	for z in cab:
		if z is Label: z.custom_minimum_size.x = ancho - 110
	contenido = margen
	_frescas = 2
	modulate.a = 0
	show()

var ancho := 700
var contenido: Control
var _frescas := 0

## Se ajusta a la ventana, y las hojas pequeñas también a lo que contienen
func _process(_d: float) -> void:
	if not visible or contenido == null: return
	var v := get_viewport_rect().size
	var w := minf(ancho, v.x - 24)
	var h := v.y - 24
	if ancho < 1000: h = minf(contenido.get_combined_minimum_size().y + cabeza.get_combined_minimum_size().y + 72, h)
	size = Vector2(w, h)
	position = ((v - size) / 2).floor()
	if _frescas > 0: _frescas -= 1
	else: modulate.a = 1

func _t(s: String, tam := 21) -> RichTextLabel: return Estilo.texto(s, tam)
func _cierra(t: String) -> Control: return Estilo.fila([Estilo.boton(t, func(): juego.cierra(), true)])

# ---------- lupa ----------
## Las pruebas de un rincón, una detrás de otra. Dejarlo no gasta tiempo; verlas ya las salta todas.
func lupa(ps: Array, sitio: String, al_ver: Callable) -> void:
	var l := Lupa.new(ps[0])
	var v := get_viewport_rect().size
	l.custom_minimum_size.y = floorf(minf(minf(960, v.x - 86), (v.y - 210) * 16 / 9) * 9 / 16)
	l.vista.connect(func(con_lente: bool):
		if con_lente: Partida.E.lupa += 1
		Sonido.toca("pista"))
	l.fin.connect(func(con_lente: bool):
		if ps.size() > 1 and con_lente: lupa(ps.slice(1), sitio, al_ver)
		else: al_ver.call())
	abre([Estilo.titulo(sitio)], [_t("Mueve la lupa y déjala quieta donde veas algo raro."), l,
		Estilo.fila([Estilo.boton("Dejarlo", func(): juego.cierra()), Estilo.boton("Ver la pista ya", func(): l.halla(true))])], int(l.custom_minimum_size.y * 16 / 9) + 62)

# ---------- el caso ----------
func parte() -> void:
	var C: Caso = Partida.C
	var E: Dictionary = Partida.E
	var v: Dictionary = C.victima
	var li := func(l: Array) -> String:
		var r := []
		for i in l.size(): r.append("  %d. %s" % [i + 1, l[i]])
		return "\n".join(r)
	var his: int = E.his
	var antes := []
	if his >= 0: antes = [_t(Estilo.gris("Capítulo %d de %d" % [his + 1, Historia.caps().size()]), 19), _t(Estilo.esc(Historia.frase("intro")))]
	abre([Estilo.titulo(Historia.caps()[his].t if his >= 0 else "%s, %s" % [C.pueblo, Partida.nombre_caso()])], antes + [
		_t("Esta mañana ha aparecido el cuerpo de [b]%s[/b], %s, %s. Anoche, entre las 20:00 y la medianoche, alguien le quitó la vida." % [Estilo.esc(v.nombre), v.oficio, Caso.en(C.lugar)]),
		_t("Seis vecinos pudieron hacerlo. %s%s" % ["Esta noche no hay prisa: tómate el tiempo que quieras." if E.dif == "tranquilo" else "A las %s de la mañana sale el primer tren y ya no podrás retener a nadie." % Partida.hora_fin(),
			" En experto la libreta no cruza los datos por ti y no hay consejos." if E.dif == "experto" else ""]),
		Estilo.titulo("Lo que sabes de este pueblo", 27),
		_t(li.call(["Las pruebas físicas nunca mienten.", "La gente miente sobre dónde estuvo, pero nunca sobre a quién vio.", "Solo una persona es culpable. Las demás que mienten esconden otra cosa."])),
		Estilo.titulo("Cómo se resuelve", 27),
		_t("Averigua la hora del crimen, pregunta a todos dónde estaban y descarta a quien alguien viera en otro sitio a esa hora."),
		] + ([] if his > 0 else [_t(Estilo.gris("Camina con las flechas o haciendo clic. Con E o clic entras, registras y hablas; con Mayúsculas corres. Quien se pone nervioso al verte esconde algo, pero no siempre es el crimen. L abre la libreta, M el mapa (viajas al momento) y C pide un consejo. Un clic adelanta el texto. Con la lupa, busca el detalle y no la muevas. Registrar o preguntar cuesta 10 minutos; caminar y pensar, nada."))]) + [
		_cierra("Bajar del tren" if E.acc == 0 else "Seguir")], MEDIA)

func consejo() -> void:
	var E: Dictionary = Partida.E
	var t := Partida.consejo()
	if E.ultimo == t:
		abre([Estilo.titulo("Consejo")], [_t(Estilo.esc(t)), _cierra("Entendido")])
		return
	abre([Estilo.titulo("¿Quieres un consejo?")], [_t("Te digo por dónde seguir, sin decirte quién fue. Resta 5 puntos de la nota final. Llevas %d." % E.consejos),
		Estilo.fila([Estilo.boton("Sí, dame uno", func():
			E.consejos += 1
			E.ultimo = t
			Partida.guarda()
			consejo(), true), Estilo.boton("Mejor no", func(): juego.cierra())])])

# ---------- libreta ----------
func libreta(p := "") -> void:
	if p != "": pestana = p
	var pes: Array = PESTANAS.keys().filter(func(k): return Partida.E.his >= 0 if k == "nadie" else k != "mapa" or juego.modo == juego.JUEGO)
	if not pes.has(pestana): pestana = "pistas"
	var cab := []
	for k in pes: cab.append(Estilo.opcion(PESTANAS[k], k == pestana, func(): libreta(k), true))
	abre(cab, call("_" + pestana), ANCHA)

func _repite() -> void:
	var y := rueda.scroll_vertical
	libreta()
	await get_tree().process_frame
	await get_tree().process_frame
	rueda.scroll_vertical = y

func _ayuda() -> Array:
	if Partida.E.dif == "experto": return []
	var h := HBoxContainer.new()
	h.alignment = BoxContainer.ALIGNMENT_END
	h.add_child(Estilo.opcion("Cruzar datos por mí: " + ("sí" if Partida.ajustes.ayuda else "no"), Partida.ajustes.ayuda, func():
		Partida.ajustes.ayuda = not Partida.ajustes.ayuda
		Partida.guarda_ajustes()
		_repite()))
	return [h]

func _pistas() -> Array:
	var l := []
	for q in Partida.E.extra: l.append(Estilo.ficha([_t(Estilo.negrita(Estilo.esc(q[0]))), _t(Estilo.esc(q[1]))]))
	for q in Partida.halladas(): l.append(Estilo.ficha([_t(Estilo.negrita(Estilo.esc(q.titulo))), _t(Estilo.gris(Caso.may(Datos.sitios[q.sitio].n)), 19), _t(Estilo.esc(q.texto))]))
	if l.is_empty(): return [_t("Todavía nada. Empieza por el lugar del crimen: %s." % Datos.sitios[Partida.C.lugar].n)]
	return [Estilo.rejilla(4, l + _relleno(l.size(), 4))]

## Columnas vacías para que pocas fichas no se estiren a todo el ancho
func _relleno(n: int, cols: int) -> Array:
	var r := []
	for i in maxi(0, cols - n):
		var c := Control.new()
		c.size_flags_horizontal = SIZE_EXPAND_FILL
		r.append(c)
	return r

func _horas() -> Array:
	var C: Caso = Partida.C
	var E: Dictionary = Partida.E
	var sabe := Partida.sabe_hora()
	var g := Estilo.rejilla(6, [Control.new()], 6)
	for s in 5: g.add_child(Estilo.titulo(Datos.base.horas[s], 25, Estilo.ROJO if sabe and s == C.hora else Estilo.TINTA))
	for x in C.gente:
		var fuera: bool = E.desc.get(x.i, false)
		var n := Estilo.titulo(x.corto, 25)
		n.autowrap_mode = TextServer.AUTOWRAP_OFF
		n.custom_minimum_size.x = 96
		n.modulate.a = .42 if fuera else 1.0
		g.add_child(n)
		for s in 5:
			var k := "%d-%d" % [x.i, s]
			var f: Control
			if Partida.habl(x.i).has("ruta"):
				var l := [_t("[b]%s[/b]\n%s" % [Caso.may(Datos.sitios[x.dice[s]].n), Estilo.esc(Partida.vistos(x, s))], 19)]
				if Partida.ayuda():
					for z in Partida.resumen(x, s): l.append(_t(Estilo.verde(Estilo.esc(z[1])) if z[0] else Estilo.rojo(Estilo.esc(z[1])), 19))
				if E.rotas.get(x.i, -1) == s: l.append(_t(Estilo.rojo("Mintió y no explica dónde estuvo" if x.i == C.culpable else "Mintió. Dice que estaba " + Caso.en(x.ruta[s])), 19))
				f = Estilo.ficha(l, func():
					E.marca[k] = (E.marca.get(k, 0) + 1) % 3
					Partida.guarda()
					_repite(), [Estilo.CLARO, Color("b9d3b0"), Color("e6b3ac")][E.marca.get(k, 0)], Vector4(9, 5, 9, 8))
			else: f = Estilo.ficha([_t(Estilo.gris("Sin preguntar"), 19)], Callable(), Estilo.PAPEL, Vector4(9, 5, 9, 8))
			f.modulate.a = .42 if fuera else 1.0
			g.add_child(f)
	return _ayuda() + [_t(Estilo.gris("Lo que dice cada cual. Pulsa una casilla para marcarla como cierta, falsa o sin decidir.%s" % (" La columna de las %s es la hora del crimen." % Datos.base.horas[C.hora] if sabe else ""))), g]

func _gente() -> Array:
	var C: Caso = Partida.C
	var E: Dictionary = Partida.E
	var l := []
	for x in C.gente:
		var k: Dictionary = Partida.habl(x.i)
		var fuera: bool = E.desc.get(x.i, false)
		var t := [_t(Estilo.negrita(Estilo.esc(x.nombre))), _t(Estilo.gris("%s. Está %s" % [Caso.may(x.oficio), Caso.en(x.casa)]), 19), _t("Aún no habéis hablado." if k.is_empty() else "Es %s." % Partida.rasgos(x))]
		if k and x.historia != "": t.append(_t(Estilo.esc(x.historia) + "."))
		if C.gente.any(func(y): return Partida.habl(y.i).has("rumor") and y.sabe.has(x.i)): t.append(_t("[b]%s.[/b] %s" % [Datos.motivos()[x.motivo].n, Estilo.esc(C.chisme(x))]))
		if k.has("vinculo"):
			for v in C.vinculos(x): t.append(_t(Estilo.esc(v.texto) + "."))
		if Partida.ayuda() and k:
			for p in Partida.halladas():
				if p.tipo == "rasgo":
					var ok := C.encaja(x, p.rasgo)
					t.append(_t((Estilo.verde("Encaja con %s") if ok else Estilo.rojo("No encaja con %s")) % ["la mano", "la huella", "el olor"][p.rasgo]))
		t.append(Estilo.fila([Estilo.boton("Recuperar" if fuera else "Descartar", func():
			E.desc[x.i] = not fuera
			Partida.guarda()
			_repite())]))
		var r := Retrato.new(juego.mundo, x, 96)
		r.nervio = E.rotas.has(x.i)
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 12)
		h.add_child(r)
		h.add_child(Estilo.columna(t, 4))
		var f := Estilo.ficha([h])
		f.modulate.a = .42 if fuera else 1.0
		l.append(f)
	return _ayuda() + [_t(Estilo.gris("Descarta a quien ya no te encaje y saldrá atenuado en el horario y en el corcho.")), Estilo.rejilla(3, l)]

func _corcho() -> Array:
	return [_t(Estilo.gris("Arrastra las fichas. Pulsa dos chinchetas para unirlas con un hilo; pulsa un hilo para quitarlo.")), Corcho.new(juego.mundo)]

func _notas() -> Array:
	var n := TextEdit.new()
	n.text = Partida.E.notas
	n.wrap_mode = TextEdit.LINE_WRAPPING_BOUNDARY
	n.custom_minimum_size.y = 300
	n.size_flags_vertical = SIZE_EXPAND_FILL
	n.text_changed.connect(func():
		Partida.E.notas = n.text
		Partida.guarda())
	return [_t(Estilo.gris("Apunta aquí lo que quieras. Se guarda solo con este caso.")), n]

func _mapa() -> Array:
	var l := []
	for i in 8:
		var n := Partida.faltan(i)
		var v := Partida.vecino(i)
		var t := "Lugar del crimen. " if i == Partida.C.lugar else ""
		if v: t += Estilo.esc(v.corto) + (" está aquí. " if Partida.habl(v.i).has("ruta") else ", sin interrogar. ")
		t += "%d por registrar" % n if n else "Todo registrado"
		l.append(Estilo.ficha([_t(Estilo.negrita(Caso.may(Datos.sitios[i].n))), _t(t)], func():
			juego.cierra()
			if Partida.E.lugar != i:
				Partida.E.x = Mundo.cx(i)
				juego.entra(i), Estilo.BOTON))
	return [Estilo.rejilla(4, l)]

# ---------- desmontar una mentira ----------
func enfrenta(x: Dictionary) -> void:
	var l := []
	for s in 5:
		var crimen: bool = s == Partida.C.hora and Partida.sabe_hora()
		var t := "[b]%s[/b] %s. %s." % [Datos.base.horas[s], Caso.en(x.dice[s]), Estilo.esc(Partida.vistos(x, s))]
		l.append(Estilo.ficha([_t(Estilo.rojo(t) if crimen else t)], func(): _que_lo_demuestra(x, s), Estilo.BOTON))
	abre([Estilo.titulo("¿Qué hora no cuadra?")], [_t("Elige la parte de la historia de %s que quieres desmontar." % Estilo.esc(x.corto)), Estilo.columna(l)])

func _que_lo_demuestra(x: Dictionary, s: int) -> void:
	var l := []
	for p in Partida.pruebas_hora(x.i):
		if p.s == s: l.append(Estilo.ficha([_t(Estilo.esc(p.texto))], func(): juego.desmonta(x, s, p), Estilo.BOTON))
	if l.is_empty(): l = [_t("Aún no tienes testimonios de otras personas ni registros de esa hora.")]
	abre([Estilo.titulo("¿Qué lo demuestra?")], [_t("%s dice que a las %s estaba %s." % [Estilo.esc(x.corto), Datos.base.horas[s], Caso.en(x.dice[s])]), Estilo.columna(l)])

# ---------- acusación ----------
func acusa() -> void:
	if not Partida.E.fin.is_empty() or not Partida.E.duelo.is_empty(): return
	var l := []
	for x in Partida.C.gente:
		var r := Retrato.new(juego.mundo, x, 96)
		r.nervio = Partida.E.rotas.has(x.i)
		r.size_flags_horizontal = SIZE_SHRINK_CENTER
		var n := Label.new()
		n.text = x.nombre
		n.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		n.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		var f := Estilo.ficha([r, n], func(): _seguro(x), Estilo.BOTON)
		f.set_meta("quien", x.i)
		if Partida.E.desc.get(x.i, false): f.modulate.a = .42
		l.append(f)
	var sigue := [] if Partida.sin_tiempo() else [Estilo.fila([Estilo.boton("Seguir investigando", func(): juego.cierra())])]
	abre([Estilo.titulo("¿A quién acusas?")], [_t("Reunirás a todo el pueblo en la plaza y tendrás que demostrarlo: cuándo, con qué, por qué y qué desmonta su coartada. Solo tienes una oportunidad."), Estilo.rejilla(3, l, 8)] + sigue, 700, Partida.sin_tiempo())

func _seguro(x: Dictionary) -> void:
	abre([Estilo.titulo("¿Acusar a %s?" % x.nombre)], [_t("Después ya no podrás seguir investigando, pero sí mirar la libreta."),
		Estilo.fila([Estilo.boton("Sí, reunir a todos", func(): juego.acusa(x.i), true), Estilo.boton("Volver", acusa)])], 700, Partida.sin_tiempo())

# ---------- modo historia ----------
func _rastros() -> Control:
	var H: Dictionary = Partida.historia
	var l := []
	for k in mini(4, H.res.size()):
		var ok: bool = H.res[k].ok
		var z: Array = Historia.rastro(k, H.ras) if ok else ["Sin rastro", "Se escapó sin dejar nada."]
		var f := Estilo.ficha([_t(Estilo.negrita(z[0])), _t(Estilo.gris(Estilo.esc(H.pue[k])), 19), _t(Estilo.esc(z[1]))])
		if not ok: f.modulate.a = .42
		l.append(f)
	if l.is_empty(): return _t(Estilo.gris("Todavía nada. Solo un nombre."))
	return Estilo.rejilla(4, l + _relleno(l.size(), 4), 8)

func _nadie() -> Array:
	return [_t("Lo que sabes de quien se hace llamar Nadie." + (" Esta noche es una de las seis personas sospechosas." if Partida.E.his == 4 else "")), _rastros()]

func historia() -> void:
	var H: Dictionary = Partida.historia
	var medio := not Partida.capitulo_pendiente().is_empty()
	var l := []
	for i in 5:
		var nota := ""
		if i <= H.cap:
			nota = H.pue[i]
			if i < H.res.size(): nota += ". %s, %d puntos" % ["Resuelto" if H.res[i].ok else "Fallado", H.res[i].n]
			elif medio: nota += ". A medias"
		var f := Estilo.ficha([_t("%s  [font_size=19]%s[/font_size]" % [Estilo.negrita("%d. %s" % [i + 1, Historia.caps()[i].t if i <= H.cap else "Por descubrir"]), Estilo.gris(Estilo.esc(nota))])], Callable(), Estilo.CLARO, Vector4(14, 6, 14, 8))
		if i > H.cap: f.modulate.a = .42
		l.append(f)
	var hijos := [_t("Cinco pueblos, cinco crímenes y alguien detrás de todos. Si resuelves un capítulo, consigues un rastro para el caso final."), Estilo.columna(l, 6)]
	var ya: bool = not H.res.is_empty()
	if ya: hijos += [Estilo.titulo("Expediente de Nadie", 27), _rastros()]
	var bot := botones_historia()
	if ya and H.res.size() < 5: bot.append(Estilo.boton("Empezar de cero", _de_cero))
	abre([Estilo.titulo("Modo historia")], hijos + [Estilo.fila(bot)], MEDIA)

func un_momento() -> void: abre([Estilo.titulo("Un momento")], [_t("El tren va hacia otro pueblo.")], 700, true)

func _de_cero() -> void:
	abre([Estilo.titulo("¿Empezar de cero?")], [_t("Perderás el capítulo en el que estás y los rastros de Nadie."),
		Estilo.fila([Estilo.boton("Sí, otra historia", juego.nueva_historia, true), Estilo.boton("Mejor no", historia)])])

## Qué se puede hacer ahora: empezar, seguir, pasar de capítulo o repetirlo
func botones_historia() -> Array:
	var H: Dictionary = Partida.historia
	if H.res.size() <= H.cap:
		return [Estilo.boton("Seguir el capítulo" if Partida.capitulo_pendiente() else "Empezar el capítulo" if H.cap else "Empezar", juego.juega_historia, true)]
	var ok: bool = H.res[H.cap].ok
	if H.cap == 4:
		return ([] if ok else [Estilo.boton("Buscar a Nadie otra vez", juego.repite_capitulo, true)]) + [Estilo.boton("Empezar otra historia", juego.nueva_historia, ok)]
	return [Estilo.boton("Siguiente capítulo" if ok else "Seguir sin el rastro", juego.pasa_capitulo, true)] + ([] if ok else [Estilo.boton("Repetir con otro caso", juego.repite_capitulo)])

# ---------- casos diarios ----------
## Texto con la cuenta atrás; el juego lo actualiza cada segundo
func cuenta_atras(antes: String) -> RichTextLabel:
	var l := _t("")
	l.set_meta("antes", antes + " [b]")
	l.set_meta("tras", "[/b].")
	l.text = l.get_meta("antes") + Diario.falta() + l.get_meta("tras")
	l.add_to_group("falta")
	return l

func diario(m := 0) -> void:
	var h := Diario.hoy()
	var m1 := Diario.DIA1 / 100
	var mh := maxi(m1, h / 100)
	m = clampi(m if m else mes if mes else mh, m1, mh)
	var pas: Array = Partida.dias.keys().filter(func(k): return k >= Diario.DIA1)
	var res := pas.filter(func(k): return Partida.dias[k].ok).size()
	var pasa := func(texto: String, d: int, no: bool) -> Button:
		var b := Estilo.boton(texto, func(): diario(Diario.mas(m, d)))
		b.disabled = no
		if no: b.modulate.a = .4
		return b
	var nombre := Estilo.titulo("%s de %d" % [Diario.MESES[m % 100 - 1], m / 100], 27)
	nombre.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	nombre.size_flags_horizontal = SIZE_EXPAND_FILL
	var arriba := HBoxContainer.new()
	for z in [pasa.call("Anterior", -1, m <= m1), nombre, pasa.call("Siguiente", 1, m >= mh)]: arriba.add_child(z)
	var g := Estilo.rejilla(7, [], 6)
	for d in "LMXJVSD":
		var l := Label.new()
		l.text = d
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.size_flags_horizontal = SIZE_EXPAND_FILL
		g.add_child(l)
	for i in Diario.hueco(m): g.add_child(Control.new())
	for i in Diario.dias_del_mes(m): g.add_child(_dia(m * 100 + i + 1, h))
	abre([Estilo.titulo("Casos diarios")], [
		_t("Siempre son del Multiverso y en dificultad Normal. " + ("El registro empieza el %s. Hasta entonces puedes jugar el de hoy." % Diario.fecha(Diario.DIA1) if h < Diario.DIA1 else "Has jugado %d y resuelto %d. Se guarda tu mejor nota de cada día." % [pas.size(), res])),
		cuenta_atras("Siguiente caso en"), arriba, g, _t(Estilo.gris("Verde: resuelto. Rojo: fallado. El número pequeño es tu nota.")),
		Estilo.fila([Estilo.boton("Jugar el de hoy", func(): juego.juega_dia(Diario.hoy()), true)])])
	mes = m

func _dia(k: int, h: int) -> Button:
	var r: Dictionary = Partida.dias.get(k, {})
	var medio := Diario.a_medias(k)
	var b := Estilo.boton("", func(): juego.juega_dia(k))
	b.custom_minimum_size.y = 54
	b.size_flags_horizontal = SIZE_EXPAND_FILL
	b.disabled = k > h
	if b.disabled: b.modulate.a = .4
	var letra := Estilo.TINTA
	if medio or r:
		var f := Estilo.TINTA if medio else Estilo.VERDE if r.ok else Estilo.ROJO
		letra = Estilo.PAPEL if medio else Color.WHITE
		b.add_theme_stylebox_override("normal", Estilo.caja(f, Vector4(), true))
		for e in ["hover", "pressed"]: b.add_theme_stylebox_override(e, Estilo.caja(f.lightened(.12), Vector4(), true))
	if k == h: b.draw.connect(func(): b.draw_rect(Rect2(Vector2(-2.5, -2.5), b.size + Vector2(5, 5)), Estilo.TINTA, false, 3))
	var c := Estilo.columna([], -4)
	for z in [[str(k % 100), 21], ["a medias" if medio else str(r.n) if r else "", 16]]:
		var l := Label.new()
		l.text = z[0]
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.add_theme_font_size_override("font_size", z[1])
		l.add_theme_color_override("font_color", letra)
		l.mouse_filter = MOUSE_FILTER_IGNORE
		c.add_child(l)
	c.mouse_filter = MOUSE_FILTER_IGNORE
	b.add_child(c)
	c.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	c.offset_top = 4
	return b

# ---------- carrera y álbum ----------
func carrera() -> void:
	var c: Dictionary = Partida.carrera
	var sig := Partida.RANGOS.filter(func(r): return r[0] > c.xp)
	var l := []
	for g in Partida.LOGROS:
		var f := Estilo.ficha([_t(Estilo.negrita(g[0])), _t(g[1] + ".")])
		if not c.logros.has(g[0]): f.modulate.a = .42
		l.append(f)
	abre([Estilo.titulo(Partida.rango())], [_t("%d puntos. %s" % [c.xp, "No hay rango más alto." if sig.is_empty() else "Te faltan %d para ser %s." % [sig[0][0] - c.xp, sig[0][1].to_lower()]]),
		_t("Casos cerrados: %d. Resueltos: %d. Racha actual: %d. Mejor nota: %d." % [c.casos, c.resueltos, c.racha, c.mejor]), Estilo.titulo("Logros: %d de %d" % [c.logros.size(), Partida.LOGROS.size()], 27), Estilo.rejilla(4, l)], ANCHA)

func album(k: String) -> void:
	var T: Dictionary = Datos.temas[k]
	var a: Dictionary = Partida.album.get(k, {p = {}, r = {}})
	var cab := []
	for z in Datos.temas: cab.append(Estilo.opcion(Datos.temas[z].nombre, z == k, func(): album(z), true))
	var multi := Datos.MEZCLAS.has(k)
	var vin: Array = T.cruces if multi else T.vinculos
	var vistos := vin.filter(func(r): return a.r.has(r.id))
	var intro := "Entre todos los universos has conocido a %d de %d personajes, y has descubierto %d de %d vínculos entre mundos distintos. Salen al jugar en %s." % [Partida.conocidos(Datos.MEZCLAS[k]), T.personajes.size(), vistos.size(), vin.size(), "el Multiverso" if k == "multi" else T.nombre] if multi else "Has conocido a %d de %d personajes y descubierto %d de %d vínculos." % [a.p.size(), T.personajes.size(), vistos.size(), vin.size()]
	var l := []
	if not multi:
		var orden: Array = T.personajes.filter(func(p): return a.p.has(p.dibujo)) + T.personajes.filter(func(p): return not a.p.has(p.dibujo))
		for p in orden:
			var si: bool = a.p.has(p.dibujo)
			var r := Retrato.new(juego.mundo, {cuerpo = "%s/%s" % [p.origen, p.dibujo]}, 96)
			r.fondo = false
			r.sombra = not si
			var f := Estilo.ficha([r, _t(Estilo.negrita(Estilo.esc(p.nombre) if si else "Por conocer", 25), 19)] + ([_t(Estilo.esc(p.historia) + ".", 19)] if si else []))
			if not si: f.modulate.a = .55
			l.append(f)
	var hijos := [Estilo.titulo("Álbum de " + T.nombre), _t(intro)]
	if l: hijos.append(Estilo.rejilla(6, l, 10))
	if vistos:
		hijos.append(Estilo.titulo("Vínculos descubiertos", 27))
		for r in vistos: hijos.append(_t(Estilo.esc(r.texto) + "."))
	abre(cab, hijos, ANCHA)
