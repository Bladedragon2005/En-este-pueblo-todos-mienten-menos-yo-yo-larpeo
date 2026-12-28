# Liar's Town, versión de escritorio

Antes se llamaba «Todos mienten». La carpeta de partidas guardadas sigue siendo `TodosMienten` a propósito: si se cambia, se pierden las partidas y la carrera de quien ya jugaba.

Hecho con Godot 4.8 (GDScript). Abrir `juego/project.godot` con Godot para tocarlo y pulsar F5 para probarlo.

- `juego/datos/`: textos. Un personaje nuevo es una entrada en `temas/<tema>.json`, en `personajes`; un vínculo, en `vinculos`.
- `juego/imagenes/`: todos los dibujos en PNG. `personajes/<tema>/<corto>_cara.png` tiene 16 gestos de 64×64 y `_cuerpo.png`, 6 posturas de 32×60 (4 pasos y 2 en reposo) o 16 de 32×64 si es detallado (con `_fondo.png` si lleva pared propia). Si falta un dibujo, sale uno genérico.
- `juego/sonido/`: música, lluvia y efectos.
- `juego/guiones/`: `caso.gd` (generador), `partida.gd` (estado, carrera, ayudas), `mundo.gd` (dibujo), `juego.gd` (bucle y conversaciones), `hoja.gd` (libreta, acusación, álbum), `estilo.gd` (colores y letras).
- El caso diario está en `diario.gd`. El número del día y sus reglas deben ser los mismos que en la web (`juego.js`, «caso diario»).
- `historia.gd` (modo historia: elige los cinco casos y los rastros) y `duelo.gd` (confrontación final: preguntas, respuestas y desenlace). Los textos de la historia están en `juego/datos/historia.json`.
- `vida.gd` (vecinos que pasean por la calle, lo que comentan, sus nervios y el corrillo que se puede escuchar).
- `lupa.gd` (la lente: mover, aguantar y abrirse) y `detalle.gd` (el dibujo de cada prueba vista de cerca).
- Personajes: el detective y los vecinos del pueblo clásico y de las temáticas propias tienen dibujo detallado (16 posturas: 6 pasos, los mismos con los ojos cerrados y 4 de reposo); los de las demás temáticas, el sencillo (4 pasos y 2 de reposo). `mundo.gd` lo distingue por el ancho de la imagen. Cada oficio tiene 12 caras por sexo, así que una misma persona del pueblo clásico puede no tener la misma cara que en la web.
- Calle: `barrio` y `tras` son las dos filas de casas del fondo; `PASO` (`mundo.gd`) es la distancia entre edificios y tiene que coincidir con la de `arte.js`.
- Temáticas propias (Cerezos, Rodaje, Capas y Encrucijada, que las junta): repartos inventados para este juego. No entran en el Multiverso, el caso diario, la historia ni el logro «Turista» (`PROPIAS`, `CONOCIDAS` y `MEZCLAS` en `datos.gd`). Los trajes de héroe y el pelo de llamas llevan 2 o 4 filas de posturas porque se mueven.
- Reglas que no se rompen: las pruebas no mienten; la gente miente sobre dónde estuvo, nunca sobre a quién vio; una sola persona culpable.
- `herramientas/exporta.js` vuelve a sacar dibujos, datos y sonido del juego web (la carpeta principal del repositorio). Ojo: sobrescribe los .json y los .png.

Crear el .exe: `godot --headless --path juego --export-release Windows` (deja `salida/LiarsTown.exe`; hacen falta las plantillas de exportación). Después, siempre: `python3 herramientas/arregla_exe.py salida/LiarsTown.exe`. Corrige un fallo de Godot 4.8 que lo cierra al arrancar en Wine; en Windows ese fallo no debería cerrarlo.

Pruebas: `pruebas/juega.sh carpeta tema caso [luces]` juega un caso entero y hace capturas. `godot --headless --path juego -s pruebas/prueba_casos.gd -- a.txt` y `node pruebas/web.js b.txt` deben dar archivos iguales. `res://pruebas/guardado.tscn` prueba el guardado y `ESCENA=dia pruebas/juega.sh carpeta x`, el caso diario. `ESCENA=historia pruebas/juega.sh carpeta 2,5` juega la historia entera fallando los capítulos 2 y 5. `pruebas/prueba_historia.gd` y `pruebas/web_historia.js` comparan historias y confrontaciones con la web. `ESCENA=vida pruebas/juega.sh carpeta tema caso` prueba la calle y deja un `vida.txt` que debe ser igual al de `node pruebas/web_vida.js salida.txt`. `ESCENA=lupa pruebas/juega.sh carpeta tema caso` prueba la lupa y deja `lupa.bin` y `lupa.txt`, que se comparan con los de `node pruebas/web_lupa.js carpeta` (los colores pueden variar en 1).
