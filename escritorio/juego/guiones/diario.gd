class_name Diario
## El caso diario: uno por fecha, siempre del Multiverso, en Normal y con número AAAAMMDD, igual que en la web.
## El día cambia a medianoche en la hora de quien juega. El registro empieza en DIA1.

const DIA1 := 20270101
const MESES := ["enero", "febrero", "marzo", "abril", "mayo", "junio", "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre"]

static var fijo := {}  ## solo para pruebas: {utc, bias}

## Hora local en segundos y minutos de diferencia con UTC
static func _ahora() -> Array:
	var utc: float = fijo.utc if fijo else Time.get_unix_time_from_system()
	var bias: int = fijo.bias if fijo else int(Time.get_time_zone_from_system().bias)
	return [utc + bias * 60, bias]

static func _unix(k: int) -> int: return int(Time.get_unix_time_from_datetime_dict({year = k / 10000, month = k / 100 % 100, day = k % 100, hour = 0, minute = 0, second = 0}))

static func hoy() -> int:
	var d := Time.get_date_dict_from_unix_time(int(_ahora()[0]))
	return d.year * 10000 + d.month * 100 + d.day

static func fecha(k: int) -> String: return "%d de %s de %d" % [k % 100, MESES[k / 100 % 100 - 1], k / 10000]

## Segundos hasta la próxima medianoche. Godot no sabe cuándo cambia la hora,
## así que se aplica la regla europea: último domingo de marzo y de octubre, a la 01:00 UTC.
static func segundos() -> int:
	var a := _ahora()
	var pasado := fposmod(a[0], 86400.0)
	var s := 86400 - int(floorf(pasado))
	var d := Time.get_date_dict_from_unix_time(int(a[0]))
	if a[1] in [0, 60, 120, 180] and d.month in [3, 10] and d.weekday == 0 and d.day > 24 and pasado - a[1] * 60 < 3600: s += -3600 if d.month == 3 else 3600
	return s

static func falta() -> String:
	var s := segundos()
	return "%02d:%02d:%02d" % [s / 3600, s / 60 % 60, s % 60]

## Suma meses a AAAAMM
static func mas(m: int, d: int) -> int:
	var x := m / 100 * 12 + m % 100 - 1 + d
	return x / 12 * 100 + x % 12 + 1

static func dias_del_mes(m: int) -> int: return (_unix(mas(m, 1) * 100 + 1) - _unix(m * 100 + 1)) / 86400

## Casillas vacías antes del día 1, con la semana empezando en lunes
static func hueco(m: int) -> int: return (int(Time.get_date_dict_from_unix_time(_unix(m * 100 + 1)).weekday) + 6) % 7

static func a_medias(k: int) -> bool: return Partida.pendiente().get("dia", 0) == k

static func estado(k: int) -> String:
	if a_medias(k): return "a medias"
	var r: Dictionary = Partida.dias.get(k, {})
	return "%s, %d" % ["resuelto" if r.ok else "fallado", r.n] if r else ""
