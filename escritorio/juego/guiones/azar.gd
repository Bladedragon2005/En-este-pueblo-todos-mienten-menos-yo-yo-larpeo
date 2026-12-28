class_name Azar
## Azar con semilla, idéntico al de la versión web: el mismo número da el mismo caso.

const M := 0xFFFFFFFF
var a: int

func _init(semilla: int) -> void:
	# En la web este producto es de coma flotante; hay que redondear igual.
	a = int(fmod(float(semilla & M) * 2654435761.0, 4294967296.0))

func f() -> float:
	a = (a + 0x6D2B79F5) & M
	var t := ((a ^ (a >> 15)) * (1 | a)) & M
	t = (((t + (((t ^ (t >> 7)) * (61 | t)) & M)) & M) ^ t) & M
	return ((t ^ (t >> 14)) & M) / 4294967296.0

func i(n: int) -> int:
	return int(floor(f() * n))

func elige(l: Array):
	return l[i(l.size())]

func mezcla(l: Array) -> Array:
	l = l.duplicate()
	for k in range(l.size() - 1, 0, -1):
		var j := i(k + 1)
		var x = l[k]
		l[k] = l[j]
		l[j] = x
	return l
