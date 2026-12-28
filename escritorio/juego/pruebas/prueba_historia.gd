extends SceneTree
## godot --headless -s pruebas/prueba_historia.gd -- salida.txt [cuántas]: vuelca historias y confrontaciones para compararlas con pruebas/web_historia.js
func _initialize() -> void:
	if root.get_node_or_null("Datos") == null: await process_frame
	load("res://pruebas/prueba_historia_cuerpo.gd").new().corre(OS.get_cmdline_user_args())
	quit()
