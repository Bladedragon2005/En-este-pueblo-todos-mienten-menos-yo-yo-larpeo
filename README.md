# Todos mienten

Juego de detectives en pixel art para el navegador, en español. Cada caso se genera a partir de un número: exploras el pueblo de noche, registras lugares, interrogas a seis sospechosos, cazas sus mentiras y acusas a una persona.

- Cuatro temáticas: pueblo clásico, anime, cine y Marvel.
- 160 personajes conocidos, cada uno con su historia, su motivo y su secreto, y 134 vínculos entre ellos que cambian los casos.
- Un álbum guarda a quién has conocido y qué vínculos has descubierto.
- El mismo número y la misma temática dan siempre el mismo caso.
- Las pruebas físicas no mienten. La gente miente sobre dónde estuvo, nunca sobre a quién vio.

## Jugar

No hay que instalar nada: descarga el repositorio y abre `index.html` en el navegador.

## Código

- `caso.js`: generador de casos y comprobación de que tienen solución.
- `temas.js`: personajes, edificios y armas de cada temática.
- `lore.js`: historia, motivos, secretos y vínculos de los personajes.
- `arte.js`: todo el pixel art, dibujado por código.
- `juego.js`: el juego y la interfaz.
- `prueba.js`: genera 11.000 casos y comprueba que todos son válidos. Se lanza con `node prueba.js`.

## Aviso

Es un juego de fan sin ánimo de lucro. Los personajes y marcas que aparecen pertenecen a sus titulares, que no tienen relación con este proyecto.
