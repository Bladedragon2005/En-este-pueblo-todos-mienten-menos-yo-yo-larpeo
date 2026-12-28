# Liar's Town

Juego de detectives en pixel art para Windows y para el navegador, en español. Cada caso se genera a partir de un número: exploras el pueblo de noche, registras lugares, interrogas a seis sospechosos, cazas sus mentiras y acusas a una persona.

- Nueve temáticas en dos grupos:
  - Vecinos inventados para este juego: Clásico, Cerezos (24 vecinos), Rodaje (25), Capas (25) y Encrucijada, que junta a los 74 con 42 vínculos entre pueblos. Rodaje, Capas y Encrucijada están por ahora solo en la versión web.
  - Personajes conocidos: Anime, Cine, Marvel y Multiverso, que los mezcla.
- 160 personajes conocidos, cada uno con su historia, su motivo y su secreto, y 134 vínculos entre ellos que cambian los casos, más 42 entre universos.
- Sucesos inesperados durante la noche, tres dificultades y una carrera de detective con rangos y logros.
- Un caso diario del Multiverso, el mismo para todo el mundo, con calendario de días anteriores desde el 1 de enero de 2027.
- Un modo historia de cinco casos conectados y una confrontación final en la que la persona acusada se defiende.
- Los vecinos salen a la calle y puedes escuchar sus corrillos.
- Una lupa para examinar de cerca cada prueba.
- Un álbum guarda a quién has conocido y qué vínculos has descubierto.
- El mismo número y la misma temática dan siempre el mismo caso.
- Las pruebas físicas no mienten. La gente miente sobre dónde estuvo, nunca sobre a quién vio.

## Jugar

### [⬇ Descargar para Windows (ZIP, 40 MB)](https://github.com/Bladedragon2005/En-este-pueblo-todos-mienten-menos-yo-yo-larpeo/raw/main/DESCARGAR-LiarsTown-Windows.zip)

Abre el ZIP, saca `LiarsTown.exe` a donde quieras (por ejemplo, al escritorio) y haz doble clic. No hay que instalar nada ni hace falta internet. Si Windows avisa de que el editor es desconocido (el programa no está firmado), pulsa «Más información» y «Ejecutar de todas formas».

También se puede jugar en el navegador: descarga el repositorio (botón verde «Code», «Download ZIP») y abre `index.html`.

## Código

- `caso.js`: generador de casos y comprobación de que tienen solución.
- `temas.js`: personajes, edificios y armas de cada temática.
- `lore.js`: historia, motivos, secretos y vínculos de los personajes.
- `cerezo.js`, `rodaje.js` y `capas.js`: los vecinos y vínculos de cada pueblo propio.
- `cruce.js`: Encrucijada y los vínculos entre pueblos.
- `multi.js`: el multiverso y los vínculos entre universos.
- `historia.js`: el modo historia.
- `lupa.js`: las pruebas vistas de cerca.
- `arte.js`: todo el pixel art, dibujado por código.
- `juego.js`: el juego y la interfaz.
- `prueba.js`: genera 21.000 casos y comprueba que todos son válidos. Se lanza con `node prueba.js`.
- `prueba-historia.js`: comprueba que las historias se pueden jugar enteras.

La versión de Windows está en `escritorio/`, hecha con Godot. Cómo ampliarla y volver a crear el .exe: `escritorio/LEEME.md`.

## Aviso

Es un juego de fan sin ánimo de lucro. Los personajes y marcas que aparecen pertenecen a sus titulares, que no tienen relación con este proyecto.
