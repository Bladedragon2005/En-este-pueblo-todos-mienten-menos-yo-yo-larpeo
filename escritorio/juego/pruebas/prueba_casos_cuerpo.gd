extends RefCounted
func corre(args: PackedStringArray) -> void:
	var f := FileAccess.open(args[0], FileAccess.WRITE)
	for k in Datos.TEMAS:
		for n in range(1, 401): _uno(f, k, n)
		for n in [5000, 77777, 99999, 20261228, 123456789, 999999999]: _uno(f, k, n)
	for m in 24:
		for i in range(1, 29): _uno(f, "multi", (2027 + m / 12) * 10000 + (m % 12 + 1) * 100 + i)
func _uno(f: FileAccess, k: String, n: int) -> void:
	Datos.pon_tema(k, n)
	var c := Caso.crea(n)
	f.store_line("%s %d %s" % [k, n, c.huella().sha256_text() if c else "nada"])
	if n < 3: f.store_line(c.huella())
