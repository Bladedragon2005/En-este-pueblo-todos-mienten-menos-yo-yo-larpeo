extends Node
## El caso diario: fechas, cuenta atrás, registro y calendario. Con --prueba no toca las partidas de verdad.
## godot --fixed-fps 60 res://pruebas/dia.tscn -- --prueba <carpeta>
var j: Control
var mal := 0
var n := 0

func igual(a, b, que: String) -> void:
	if a != b:
		mal += 1
		print("MAL ", que, ": ", a, " en vez de ", b)

func hora(utc: String, bias := 60) -> void: Diario.fijo = {utc = float(Time.get_unix_time_from_datetime_string(utc)), bias = bias}
func w(k := 4) -> void:
	for i in k: await get_tree().process_frame
func boton(t: String, donde: Node) -> Button:
	for b in donde.find_children("*", "Button", true, false):
		if b.is_visible_in_tree() and b.text.begins_with(t): return b
	mal += 1
	print("MAL no está ", t)
	return null
func casillas() -> Array: return j.hoja.caben.find_children("*", "Button", true, false).filter(func(b): return b.text == "")
func libres() -> int: return casillas().filter(func(b): return not b.disabled).size()
func foto(nombre: String) -> void:
	await w(20)
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png("%s/%02d_%s.png" % [OS.get_cmdline_user_args()[1], n, nombre])
	n += 1

func _ready() -> void:
	hora("2026-12-28T13:50:00")
	Partida.ajustes.tema = "anime"
	j = load("res://juego.tscn").instantiate()
	add_child(j)
	igual(Diario.falta(), "09:10:00", "falta")
	igual(Diario.hoy(), 20261228, "hoy")
	await foto("inicio")
	igual(j.p.nota_diario.text, "Siguiente en 09:10:00", "nota del menú")
	for z in [[1, 0], [1, 1], [-1, 0], [-1, -1], [1, 0]]:
		j._mueve_menu(z[0])
		igual(j.p.menu[z[1]].has_focus(), true, "flechas del menú")
	j._mueve_menu(1)
	await foto("flechas")
	boton("Temática y", j.titulo).pressed.emit()
	await foto("opciones")
	Partida.ajustes.tema = "capas" # la frase más larga
	j._pinta_titulo()
	await foto("opciones_largas")
	j._abre(j.hoja.album.bind("cruce"))
	await foto("album_mezcla")
	j.cierra()
	Partida.ajustes.tema = "anime"
	j._pinta_titulo()
	boton("Marvel", j.titulo).pressed.emit()
	boton("Experto", j.titulo).pressed.emit()
	boton("Listo", j.titulo).pressed.emit()
	igual(j.p.menu[0].get_child(0).text, "Marvel, experto", "lo elegido")
	j.juega_dia(Diario.hoy())
	igual([Partida.E.dif, str(Partida.ajustes.dificultad)], ["normal", "experto"], "el diario no usa las opciones")
	j.empieza(20261228, {semilla = 20261228, dia = 20261228, tema = "multi", dif = "experto", x = 60.0, lugar = -1, min = 0, fin = {}, visto = {}, habl = {}, rotas = {}, extra = [], acc = 1, sucesos = 0})
	igual(Partida.E.dif, "normal", "un diario viejo en experto vuelve a normal")
	j.inicio()
	Partida.ajustes.dificultad = "normal"
	Partida.ajustes.tema = "anime"
	j._pinta_titulo()
	boton("Calendario", j.titulo).pressed.emit()
	await foto("antes_de_enero")
	igual(libres(), 0, "antes del 1 de enero")
	igual(casillas().size(), 31, "enero")
	igual(Diario.hueco(202701), 4, "el 1 de enero de 2027 es viernes")
	j.cierra()
	boton("Caso diario", j.titulo).pressed.emit()
	igual([Partida.E.semilla, Partida.E.tema, Partida.E.dia, Partida.ajustes.tema], [20261228, "multi", 20261228, "anime"], "diario")
	igual(Partida.E.dif, "normal", "dificultad del diario")
	await foto("caso")
	j.inicio()
	for k in Datos.TEMAS:
		Partida.ajustes.tema = k
		j._pinta_titulo()
		boton("Caso nuevo", j.titulo).pressed.emit()
		igual([Partida.E.tema, Partida.E.dia, Datos.clave], [k, 0, k], "caso nuevo")
		j.inicio()
	Partida.ajustes.tema = "anime"
	# registro: vale la mejor nota
	for z in [[20270101, 80, true], [20270101, 30, false], [20270102, 20, false], [20270201, 95, true]]:
		Partida.E.dia = z[0]
		Partida.E.fin = {n = z[1], ok = z[2]}
		Partida.apunta_dia()
	igual(Partida.dias[20270101], {n = 80, ok = true}, "mejor nota")
	# el día cambia con el calendario abierto
	hora("2027-02-03T22:59:58")
	await w()
	j._abre(j.hoja.diario)
	igual([Diario.falta(), libres()], ["00:00:02", 3], "3 de febrero")
	igual(boton("Siguiente", j.hoja).disabled, true, "no hay meses futuros")
	hora("2027-02-03T23:00:01")
	await w()
	igual([Diario.falta(), libres()], ["23:59:59", 4], "4 de febrero")
	boton("Anterior", j.hoja).pressed.emit()
	await foto("enero")
	igual([libres(), boton("Anterior", j.hoja).disabled], [31, true], "enero entero")
	casillas()[4].pressed.emit()
	igual([Partida.E.semilla, Partida.E.tema], [20270105, "multi"], "día anterior")
	j.juega_dia(20270205)
	igual(Partida.E.semilla, 20270105, "los días futuros no se juegan")
	# informe final
	j.cierra()
	Partida.E.duelo = {quien = Partida.C.culpable, r = {h = true, a = true, m = false, p = false}}
	Partida.resuelve()
	j.modo = 2
	j.rep = {P = [{calle = true, g = []}], i = 0, t = 0.0}
	j.hud.hide()
	j._informe()
	await foto("informe")
	igual(Partida.dias[20270105].ok, true, "apuntado")
	boton("Días anteriores", j.informe).pressed.emit()
	await w()
	igual(j.hoja.visible and j.hoja.mes == 202702, true, "calendario desde el informe")
	j.cierra()
	boton("Otro caso", j.informe).pressed.emit()
	igual([Partida.E.tema, Partida.E.dia], ["anime", 0], "otro caso después de un diario")
	# cambio de hora
	for z in [["2027-03-27T23:00:00", 60, "23:00:00"], ["2027-03-28T01:00:00", 120, "21:00:00"], ["2027-10-30T22:00:00", 120, "25:00:00"], ["2027-10-31T01:00:00", 60, "22:00:00"], ["2027-03-21T00:30:00", 60, "22:30:00"], ["2028-02-28T23:00:00", 60, "24:00:00"]]:
		hora(z[0], z[1])
		igual(Diario.falta(), z[2], z[0])
	igual([Diario.dias_del_mes(202802), Diario.mas(202712, 1), Diario.mas(202801, -1)], [29, 202801, 202712], "meses")
	print("dia ", "MAL" if mal else "BIEN")
	get_tree().quit(1 if mal else 0)
