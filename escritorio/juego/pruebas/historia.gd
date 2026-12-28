extends "res://pruebas/partida.gd"
## Juega el modo historia entero fallando los capítulos que se pidan. Con --prueba se guarda solo en memoria.
## ESCENA=historia pruebas/juega.sh <carpeta> 2,5
var mal := 0
func igual(a, b, que: String) -> void:
	if a != b:
		mal += 1
		print("MAL ", que, ": ", a, " en vez de ", b)
func texto(c: Node) -> String:
	var t := ""
	for l in c.find_children("*", "", true, false):
		if l is Label or l is RichTextLabel or l is Button: t += l.text + "\n"
	return t

func _ready() -> void:
	RenderingServer.render_loop_enabled = false
	var a := OS.get_cmdline_user_args()
	carpeta = a[1]
	var fallos := a[2].split(",")
	Partida.ajustes.tema = "anime"
	j = load("res://juego.tscn").instantiate()
	add_child(j)
	await _w(4)
	# una partida suelta que no se debe perder
	j.empieza(777)
	j.cierra()
	j.inicio()
	await foto("menu")
	await pulsa("Modo historia")
	await _w(12)
	igual(Datos.clave, "anime", "la temática del menú no cambia")
	await foto("hoja")
	await pulsa("Empezar")
	for k in 5:
		var repite := false
		while true:
			var E: Dictionary = Partida.E
			var C: Caso = Partida.C
			igual([E.his, E.semilla], [k, Partida.historia.sem[k]], "capítulo")
			if not repite: await foto("intro%d" % (k + 1))
			await pulsa("Bajar del tren")
			E.sucesos = 3
			j.inicio()
			igual(j.p.menu.filter(func(b): return b.text == "Modo historia")[0].get_child(0).text, "Capítulo %d de 5, a medias" % (k + 1), "menú")
			await pulsa("Modo historia")
			await _w(2)
			await pulsa("Seguir el capítulo")
			E = Partida.E
			C = Partida.C
			E.sucesos = 3
			if not repite:
				j.entra(C.lugar)
				await camina(Mundo.PUES[0])
				igual("tarjeta" in j.dlg.texto, true, "tarjeta")
				await pulsa("Seguir")
				E.acc = 9
				j._sale()
				E.x = 600.0
				await _w(40)
				igual(j.p.quien.text, "Nadie", "la voz")
				await foto("voz%d" % (k + 1))
				await pulsa("Seguir")
				await _w(12)
				igual(j.nadie.is_empty(), false, "la sombra")
				await foto("sombra%d" % (k + 1))
				E.x = j.nadie.x - 100
				await _w(200)
				igual(j.nadie.is_empty(), true, "la sombra se va")
			E.nadie = true
			for p in C.pruebas: E.visto["%d-%d" % [p.sitio, p.rincon]] = 1
			for x in C.gente: E.habl[x.i] = {ya = 1, ruta = 1, rumor = 1}
			if k == 4 and not repite:
				j._abre_libreta("nadie")
				await foto("expediente")
				j.cierra()
			var falla: bool = str(k + 1) in fallos and not repite
			var q: int = (C.culpable + 1) % 6 if falla else C.culpable
			j._abre(j.hoja.acusa)
			await _w(2)
			j.hoja._seguro(C.gente[q])
			await pulsa("Sí, reunir a todos")
			var i := 0
			for paso in Duelo.pasos():
				if i == 1:
					# cerrar en plena confrontación y volver
					j.inicio()
					j.juega_historia()
					igual([j.modo, Partida.E.duelo.r.size()], [3, 1], "se retoma la confrontación")
					await pulsa("Mirar la libreta")
					igual("Mapa" in texto(j.hoja.cabeza), false, "sin mapa")
					igual("Expediente" in texto(j.hoja.cabeza), true, "con expediente")
					j.cierra()
					igual(j.dlg.is_empty(), false, "la pregunta sigue ahí")
				if k == 4 or i == 3:
					await _w(60)
					await foto("paso%d_%d" % [k + 1, i])
				var b: Array = paso.ops.filter(func(o): return o.ok)
				await pulsa(b[0].t if b else "No lo sé")
				await pulsa("Seguir")
				i += 1
			await foto("desenlace%d" % (k + 1))
			await pulsa("Seguir")
			while not j.informe.visible:
				await _w(20)
				var e: Dictionary = j.rep.P[j.rep.i]
				if e.has("nadie") or e.g.is_empty(): await foto("cierre%d" % (k + 1))
				j._salta()
				j.dlg.ops[0][1].call()
				await _w(1)
			await _w(2)
			await foto("informe%d" % (k + 1))
			igual(Partida.E.fin.ok, not falla, "resultado")
			if not falla: igual([Partida.E.fin.n, Partida.E.fin.todo], [100, true], "nota")
			if falla and k != 1:
				await pulsa("Repetir con otro caso" if k < 4 else "Buscar a Nadie otra vez")
				while j.modo != 1: await _w(1)
				await _w(3)
				repite = true
				continue
			if falla: await pulsa("Seguir sin el rastro")
			elif k < 4: await pulsa("Siguiente capítulo")
			break
	igual(Partida.carrera.logros.has("Fue Nadie"), true, "logro")
	igual(Partida.carrera.logros.has("Expediente completo"), not "2" in fallos, "expediente completo")
	await pulsa("Volver al inicio")
	igual(j.p.menu.filter(func(b): return b.text == "Modo historia")[0].get_child(0).text, "Terminado", "terminado")
	await pulsa("Seguir el caso")
	igual([Partida.E.semilla, Partida.E.his, Partida.E.tema], [777, -1, "anime"], "la partida suelta sigue")
	j.inicio()
	await pulsa("Modo historia")
	await _w(2)
	await foto("fin")
	await pulsa("Empezar otra historia")
	while j.modo != 1: await _w(1)
	igual([Partida.E.his, Partida.historia.res.size()], [0, 0], "otra historia")
	print("historia ", "MAL" if mal else "BIEN", " ", n)
	get_tree().quit(1 if mal else 0)
