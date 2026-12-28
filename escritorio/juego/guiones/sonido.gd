extends Node
## Música, lluvia y efectos. Cambiar un sonido es cambiar su archivo en sonido/.

var volumen := {Musica = 70, Efectos = 80}
var _fx := {}
var _lluvia: AudioStreamPlayer
var _musica: AudioStreamPlayer
var _libres: Array[AudioStreamPlayer] = []

func _ready() -> void:
	for b in volumen:
		AudioServer.add_bus()
		AudioServer.set_bus_name(AudioServer.bus_count - 1, b)
	for n in ["paso", "puerta", "pista", "mal", "golpe", "gato"]:
		_fx[n] = load("res://sonido/%s.wav" % n)
	for n in [60, 61, 62, 63, 65, 72, 73, 74, 75]:
		_fx["voz%d" % n] = load("res://sonido/voz%d.wav" % n)
	for i in 10:
		var p := AudioStreamPlayer.new()
		p.bus = "Efectos"
		add_child(p)
		_libres.append(p)
	_musica = _bucle("musica", "Musica")
	_lluvia = _bucle("lluvia", "Efectos")
	_lluvia.volume_linear = .11
	volumen.merge(Partida.ajustes.get("volumen", {}), true)
	for b in volumen: pon_volumen(b, volumen[b])

func _bucle(n: String, bus: String) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	var s: AudioStreamOggVorbis = load("res://sonido/%s.ogg" % n)
	s.loop = true
	p.stream = s
	p.bus = bus
	add_child(p)
	p.play()
	return p

func pon_volumen(bus: String, v: int) -> void:
	volumen[bus] = v
	var k := pow(v / 100.0, 2) * (1.6 if bus == "Musica" else 1.25)
	var i := AudioServer.get_bus_index(bus)
	AudioServer.set_bus_mute(i, v == 0)
	AudioServer.set_bus_volume_db(i, linear_to_db(maxf(k, .0001)))

## Más floja dentro de las casas y en las temáticas sin lluvia
func lluvia(v: float) -> void:
	var seco: bool = Datos.ambiente("clima", "lluvia") != "lluvia"
	create_tween().tween_property(_lluvia, "volume_linear", v * (.12 if seco else 1.0), .25)

func toca(n: String) -> void:
	for p in _libres:
		if not p.playing:
			p.stream = _fx[n]
			p.play()
			return
