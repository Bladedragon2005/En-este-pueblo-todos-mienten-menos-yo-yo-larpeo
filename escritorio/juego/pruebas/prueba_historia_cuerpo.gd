extends RefCounted
func _j(H: Dictionary) -> String:
	return JSON.stringify([H.n, H.cap, H.sem, H.pue, H.fuera, H.ras.zurdo, H.ras.pie, H.ras.olor, H.ras.motivo, H.int])
func corre(a: PackedStringArray) -> void:
	var f := FileAccess.open(a[0], FileAccess.WRITE)
	var peor := 0
	var peor2 := 0
	for n in range(1, (a[1].to_int() if a.size() > 1 else 25) + 1):
		var t := Time.get_ticks_msec()
		var H := Historia.plan(n)
		peor = maxi(peor, Time.get_ticks_msec() - t)
		f.store_line(_j(H))
		for k in [0, 2, 4]:
			H.cap = k
			t = Time.get_ticks_msec()
			Historia.otro(H)
			peor2 = maxi(peor2, Time.get_ticks_msec() - t)
			f.store_line(_j(H))
	print("plan ", peor, " ms, repetir ", peor2, " ms")
	Partida.prueba = true
	Partida.historia = {n = 1, cap = 4, sem = [1, 2, 3, 4, 77], pue = ["A", "B", "C", "D", "E"], fuera = [], ras = {zurdo = true, pie = 1, olor = 2, motivo = "celos"}, res = [{n = 100, ok = true}, {n = 0, ok = false}, {n = 80, ok = true}, {n = 70, ok = true}], int = 0}
	for z in [["", 7, -1], ["", 57, 0], ["anime", 12, 1], ["cine", 5, 2], ["marvel", 9, 3], ["multi", 9, -1], ["multi", 77, 4], ["multi", 1234, 4]]:
		Partida.ajustes.tema = z[0]
		Partida.empieza(z[1], {}, 0, z[2])
		var C: Caso = Partida.C
		for p in C.pruebas: Partida.E.visto["%d-%d" % [p.sitio, p.rincon]] = 1
		for x in C.gente: Partida.E.habl[x.i] = {ya = 1, ruta = 1}
		for x in C.gente:
			Partida.E.duelo = {quien = x.i, r = {}}
			var l := Duelo.pasos()
			f.store_line(JSON.stringify(l.map(func(s): return [s.k, s.p, s.ops.map(func(o): return [o.t, o.ok, o.r])])))
