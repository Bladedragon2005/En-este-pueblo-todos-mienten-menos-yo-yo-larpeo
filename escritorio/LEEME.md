# Liar's Town, versión de escritorio

Antes se llamaba «Todos mienten». La carpeta de partidas guardadas sigue siendo `TodosMienten` a propósito: si se cambia, se pierden las partidas y la carrera de quien ya jugaba.

Hecho con Godot 4.8 (GDScript). Abrir `juego/project.godot` con Godot para tocarlo y pulsar F5 para probarlo.

- `juego/datos/`: textos. Un personaje nuevo es una entrada en `temas/<tema>.json`, en `personajes`; un vínculo, en `vinculos`.
- `juego/imagenes/`: todos los dibujos en PNG. `personajes/<tema>/<corto>_cara.png` tiene 16 gestos de 64×64 y `_cuerpo.png`, 6 posturas de 32×60 (4 pasos y 2 en reposo). Si falta un dibujo, sale uno genérico.
- `juego/sonido/`: música, lluvia y efectos.
- `juego/guiones/`: `caso.gd` (generador), `partida.gd` (estado, carrera, ayudas), `mundo.gd` (dibujo), `juego.gd` (bucle y conversaciones), `hoja.gd` (libreta, acusación, álbum), `estilo.gd` (colores y letras).
- El caso diario está en `diario.gd`. El número del día y sus reglas deben ser los mismos que en la web (`juego.js`, «caso diario»).
- `historia.gd` (modo historia: elige los cinco casos y los rastros) y `duelo.gd` (confrontación final: preguntas, respuestas y desenlace). Los textos de la historia están en `juego/datos/historia.json`.
- `vida.gd` (vecinos que pasean por la calle, lo que comentan, sus nervios y el corrillo que se puede escuchar).
- `lupa.gd` (la lente: mover, aguantar y abrirse) y `detalle.gd` (el dibujo de cada prueba vista de cerca).
- Reglas que no se rompen: las pruebas no mienten; la gente miente sobre dónde estuvo, nunca sobre a quién vio; una sola persona culpable.
- `herramientas/exporta.js` vuelve a sacar dibujos, datos y sonido del juego web (la carpeta principal del repositorio). Ojo: sobrescribe los .json y los .png.

Crear el .exe: `godot --headless --path juego --export-release Windows` (deja `salida/LiarsTown.exe`; hacen falta las plantillas de exportación). Después, siempre: `python3 herramientas/arregla_exe.py salida/LiarsTown.exe`. Corrige un fallo de Godot 4.8 que lo cierra al arrancar en Wine; en Windows ese fallo no debería cerrarlo.

Pruebas: `pruebas/juega.sh carpeta tema caso [luces]` juega un caso entero y hace capturas. `godot --headless --path juego -s pruebas/prueba_casos.gd -- a.txt` y `node pruebas/web.js b.txt` deben dar archivos iguales. `res://pruebas/guardado.tscn` prueba el guardado y `ESCENA=dia pruebas/juega.sh carpeta x`, el caso diario. `ESCENA=historia pruebas/juega.sh carpeta 2,5` juega la historia entera fallando los capítulos 2 y 5. `pruebas/prueba_historia.gd` y `pruebas/web_historia.js` comparan historias y confrontaciones con la web. `ESCENA=vida pruebas/juega.sh carpeta tema caso` prueba la calle y deja un `vida.txt` que debe ser igual al de `node pruebas/web_vida.js salida.txt`. `ESCENA=lupa pruebas/juega.sh carpeta tema caso` prueba la lupa y deja `lupa.bin` y `lupa.txt`, que se comparan con los de `node pruebas/web_lupa.js carpeta` (los colores pueden variar en 1).
