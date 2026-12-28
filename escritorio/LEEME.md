# Todos mienten, versión de escritorio

Hecho con Godot 4.8 (GDScript). Abrir `juego/project.godot` con Godot para tocarlo y pulsar F5 para probarlo.

- `juego/datos/`: textos. Un personaje nuevo es una entrada en `temas/<tema>.json`, en `personajes`; un vínculo, en `vinculos`.
- `juego/imagenes/`: todos los dibujos en PNG. `personajes/<tema>/<corto>_cara.png` tiene 16 gestos de 64×64 y `_cuerpo.png`, 6 posturas de 32×60 (4 pasos y 2 en reposo). Si falta un dibujo, sale uno genérico.
- `juego/sonido/`: música, lluvia y efectos.
- `juego/guiones/`: `caso.gd` (generador), `partida.gd` (estado, carrera, ayudas), `mundo.gd` (dibujo), `juego.gd` (bucle y conversaciones), `hoja.gd` (libreta, acusación, álbum), `estilo.gd` (colores y letras).
- Reglas que no se rompen: las pruebas no mienten; la gente miente sobre dónde estuvo, nunca sobre a quién vio; una sola persona culpable.
- `herramientas/exporta.js` vuelve a sacar dibujos, datos y sonido del juego web (la carpeta principal del repositorio). Ojo: sobrescribe los .json y los .png.

Crear el .exe: `godot --headless --path juego --export-release Windows` (deja `salida/TodosMienten.exe`; hacen falta las plantillas de exportación). Después, siempre: `python3 herramientas/arregla_exe.py salida/TodosMienten.exe`. Corrige un fallo de Godot 4.8 que lo cierra al arrancar en Wine; en Windows ese fallo no debería cerrarlo.

Pruebas: `pruebas/juega.sh carpeta tema caso [luces]` juega un caso entero y hace capturas. `godot --headless --path juego -s pruebas/prueba_casos.gd -- a.txt` y `node pruebas/web.js b.txt` deben dar archivos iguales. `res://pruebas/guardado.tscn` prueba el guardado.
