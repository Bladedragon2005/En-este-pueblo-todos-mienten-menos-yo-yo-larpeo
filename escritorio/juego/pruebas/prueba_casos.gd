extends SceneTree
## godot --headless -s pruebas/prueba_casos.gd -- salida.txt : escribe la huella de muchos casos
func _initialize() -> void:
	var D = root.get_node_or_null("Datos")
	if D == null: await process_frame
	load("res://pruebas/prueba_casos_cuerpo.gd").new().corre(OS.get_cmdline_user_args())
	quit()
