extends Node
## Carga los textos de datos/ y monta las temáticas. Para añadir personajes, motivos
## o vínculos basta con tocar los .json: aquí no hay ningún nombre escrito a mano.

const LEMAS := {"": "Un pueblo lluvioso con sus vecinos de siempre.",
	"cerezo": "Un pueblo bajo los cerezos con vecinos inventados para este juego: una bruja de la nieve, un jardinero con cuernos, un mensajero zorro…",
	"rodaje": "Un pueblo que es un plató sin fin, con vecinos inventados: un vampiro jubilado, un robot camarero, una astronauta de estudio…",
	"capas": "Una ciudad de héroes inventados, con poderes pequeños y problemas normales: un volador con vértigo, una arquera sin puntería, un gigante vergonzoso…",
	"cruce": "Los vecinos de Cerezos, Rodaje y Capas, juntos en el mismo pueblo.",
	"anime": "Un pueblo bajo los cerezos con personajes de anime.", "cine": "Un pueblo lleno de personajes de películas famosas.",
	"marvel": "Un barrio de Nueva York con héroes y villanos de Marvel.", "multi": "Personajes de anime, cine y Marvel en el mismo pueblo."}
## Para añadir una temática: su .json en datos/temas, su clave aquí (también en MEZCLAS si se junta con otras), su frase en LEMAS y sus dibujos
const PROPIAS := ["", "cerezo", "rodaje", "capas", "cruce"]    ## vecinos inventados para el juego
const CONOCIDAS := ["anime", "cine", "marvel", "multi"]
const TEMAS := PROPIAS + CONOCIDAS
const MEZCLAS := {"multi": ["anime", "cine", "marvel"], "cruce": ["cerezo", "rodaje", "capas"]}  ## juntan a la gente de otras y toman prestado su pueblo

var base: Dictionary
var temas := {}          ## clave -> {nombre, personajes, vinculos, cruces, sitios, …}
var historia: Dictionary   ## textos del modo historia y confesiones
var semilla_tema := 0
var clave := ""          ## temática activa ("" = clásico)
var aspecto := ""        ## de qué temática son los dibujos (las mezclas los toman prestados)
var tema: Dictionary = {}
var sitios: Array = []

func _init() -> void:
	base = _json("res://datos/base.json")
	historia = _json("res://datos/historia.json")
	for k in MEZCLAS.multi + MEZCLAS.cruce:
		var t := _json("res://datos/temas/%s.json" % k)
		for p in t.personajes:
			p.origen = k
			p.dibujo = p.corto
		for v in t.vinculos:
			v.origen = k
			v.id = v.a + "|" + v.b
		t.cruces = []
		temas[k] = t
	for k in MEZCLAS: temas[k] = _mezcla(k, _json("res://datos/temas/%s.json" % k))
	pon_tema("")

func _json(ruta: String) -> Dictionary:
	var d = JSON.parse_string(FileAccess.get_file_as_string(ruta))
	assert(d is Dictionary, "No se puede leer " + ruta)
	return d

func pon_tema(k: String, semilla := 0) -> void:
	clave = k
	semilla_tema = semilla
	tema = temas.get(k, {})
	aspecto = MEZCLAS[k][semilla % 3] if MEZCLAS.has(k) else k
	sitios = []
	for i in 8:
		var s: Dictionary = base.sitios[i].duplicate()
		if aspecto != "":
			s.merge(temas[aspecto].sitios[i], true)
		sitios.append(s)

func nombre_tema(k: String) -> String:
	return "Clásico" if k == "" else temas[k].nombre

func motivos() -> Dictionary:
	return base.motivos if clave == "" else base.motivos_tema

## Valor de la ambientación de los dibujos activos (suelo, clima, faro, focos)
func ambiente(campo: String, si_no = null):
	return temas[aspecto].get(campo, si_no) if aspecto != "" else base.get(campo, si_no)

## Todos los personajes juntos. Si dos comparten nombre, aquí se usa el apellido.
func _mezcla(mezcla: String, m: Dictionary) -> Dictionary:
	var claves: Array = MEZCLAS[mezcla]
	var veces := {}
	for k in claves:
		for p in temas[k].personajes:
			veces[p.corto] = veces.get(p.corto, 0) + 1
	var corto := {}
	var gente := []
	for k in claves:
		for p in temas[k].personajes:
			var c: String = p.corto
			if veces[c] > 1 and " " in p.nombre:
				c = p.nombre.get_slice(" ", p.nombre.get_slice_count(" ") - 1)
			corto[k + p.corto] = c
			var q: Dictionary = p.duplicate()
			q.corto = c
			gente.append(q)
	var cruces := []
	for r in m.cruces:
		var a: String = corto[r.de + r.a]
		var b: String = corto[r.con + r.b]
		cruces.append({a = a, b = b, tipo = r.tipo, texto = _cambia(_cambia(r.texto, r.a, a), r.b, b),
			origen = mezcla, id = "%s:%s|%s:%s" % [r.de, r.a, r.con, r.b]})
	var vinculos := cruces.duplicate()
	for k in claves:
		for r in temas[k].vinculos:
			var q: Dictionary = r.duplicate()
			q.a = corto[k + r.a]
			q.b = corto[k + r.b]
			q.texto = _cambia(_cambia(r.texto, r.a, q.a), r.b, q.b)
			vinculos.append(q)
	return {nombre = m.nombre, pueblos = m.pueblos, personajes = gente, vinculos = vinculos, cruces = cruces}

func _cambia(texto: String, de: String, a: String) -> String:
	if de == a:
		return texto
	return RegEx.create_from_string("(?<![\\p{L}])" + de + "(?![\\p{L}])").sub(texto, a, true)
