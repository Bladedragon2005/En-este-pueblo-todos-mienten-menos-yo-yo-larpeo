class_name Retrato
extends Control
## Cara de un personaje, con parpadeo y boca si se le pide. La hoja tiene 16 gestos de 64×64.

var x: Dictionary
var mundo: Mundo
var habla := false
var nervio := false
var vivo := false       ## parpadea y mira a los lados
var fondo := true
var sombra := false     ## por conocer: solo la silueta

func _init(m: Mundo, persona: Dictionary, lado: int) -> void:
	mundo = m
	x = persona
	custom_minimum_size = Vector2(lado, lado)
	size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(_d: float) -> void:
	if vivo: queue_redraw()

func _draw() -> void:
	var r := Rect2(Vector2.ZERO, custom_minimum_size)
	var t := mundo.t
	var pared := "personajes/%s_fondo" % x.cuerpo # la gente de las temáticas propias trae la suya
	if ResourceLoader.exists("res://imagenes/%s.png" % pared):
		if not sombra: draw_texture_rect(mundo.tex(pared), r, false)
	elif fondo: draw_texture_rect(mundo.tex("fondo_retrato"), r, false)
	var k := 0
	if habla and int(t * 9) % 2: k += 1
	if vivo and fmod(t, 3.7) < .12: k += 2
	if vivo and sin(t * .8) > .8: k += 4
	if nervio: k += 8
	draw_texture_rect_region(mundo.tex("personajes/%s_cara" % x.cuerpo), r, Rect2((k % 8) * 64, (k >> 3) * 64, 64, 64), Color(0, 0, 0, .35) if sombra else Color.WHITE)
