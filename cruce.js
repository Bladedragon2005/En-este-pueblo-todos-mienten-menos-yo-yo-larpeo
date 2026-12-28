'use strict';
/* Encrucijada: los vecinos propios de todos los pueblos, juntos y con cuentas pendientes entre ellos.
   e = cerezos, r = rodaje, c = capas. Mismo formato que CRUCES en multi.js */
const CRUCES_P=`
e:Yuzuki|c:Yeray|venganza|Yeray quiso darle la mano a Yuzuki, y la calle se quedó sin visibilidad una semana
e:Isamu|r:Basilio|celos|Isamu se desmaya al ver sangre, y Basilio también, pero ninguno lo admite delante del otro
e:Pao|c:Karim|puesto|Pao y Karim se chocaron en el aire, y los dos dicen que tenían preferencia
e:Nao|c:Quique|puesto|Quique y Nao llevan la misma carta desde hace un mes para ver quién llega antes
e:Botan|r:Uli|celos|Uli midió el caldo de Botan y le sobraba un gramo de sal, y Botan no lo ha superado
e:Jun|r:Wenceslao|obra|Wenceslao le robó a Jun un muñeco, aunque era invisible y no hay forma de probarlo
e:Fumio|c:Nieves|celos|Fumio y Nieves discuten en susurros desde hace años, y nadie sabe por qué
e:Mitsuki|r:Aurora|puesto|Aurora y Mitsuki querían el mismo papel, el de alguien que no dice nada
e:Ryota|c:Mateo|tierras|Ryota podó un seto precioso, y era Mateo echando la siesta
e:Umeko|r:Nuria|deuda|Nuria debe a Umeko treinta botellas de licor de ciruela y una canción
e:Zenpachi|r:Octavio|deuda|Zenpachi persigue a Octavio por tres pueblos, y Octavio ya le ha ofrecido un papel
e:Genta|r:Telmo|tierras|Genta y Telmo se disputan el mismo río, y Telmo quiere atornillarlo
e:Hotaru|r:Iris|puesto|Hotaru dice que Iris hace trampas, porque Iris le adivinó hasta el desayuno
e:Akemi|c:Lucía|celos|Akemi enciende los faroles uno a uno, y Lucía pasa y los deja en ridículo
e:Tetsu|r:Quino|deuda|Tetsu se comió las palomitas de la sala entera, y Quino le guarda la factura
e:Kaoru|r:Candela|celos|Kaoru retó a Candela a un duelo, y todavía discuten si era a espada o a caballo
e:Lian|c:Greta|obra|Lian vendió una capa de Greta como cortina antigua
e:Daigo|c:Elvira|venganza|Elvira pasó por la fragua de Daigo, y las espadas se fueron con ella
e:Quan|c:Julián|chantaje|Julián gana a Quan cada partida, y Quan sospecha que ve cinco segundos de más
e:Emi|r:Zoe|obra|Zoe pintó una nube tan buena que Emi la puso en su mapa
e:Otsuru|c:Casilda|chantaje|Otsuru tejió un traje para Casilda y ya nadie lo encuentra
e:Chiyo|c:Próspero|obra|Próspero mejoró un elixir de Chiyo, y ahora hay una gallina de tres metros
e:Sayuri|r:Gala|tierras|Gala rodó en el castillo de Sayuri y se dejó dentro un dragón de cartón
e:Wataru|c:Horacio|venganza|Wataru dedicó una canción a Horacio, y del sonrojo se quedó sin escenario
r:Kiko|c:Bruno|deuda|Bruno lanzó a Kiko por una ventana para una escena, pero la ventana era de verdad
r:Stella|c:Samuel|chantaje|Stella vio desde su cohete que Samuel patrulla con una lamparita
r:Fabián|c:Tadeo|obra|Tadeo reparó un monstruo de Fabián, y el monstruo pidió vacaciones
r:Edna|c:Rita|chantaje|Rita publicó el final de la película de Edna en primera página
r:Lola|c:Félix|venganza|Félix paró el tiempo en plena carrera de Lola, y ganó una señora con un carrito
r:Menkaura|c:Damián|obra|Damián robó hace años el tesoro de Menkaura y ahora guarda ahí los pinceles
r:Yago|c:Wilma|puesto|Wilma hace de dos extras a la vez, y Yago se ha quedado sin sitio al fondo
r:Vera|c:Olga|chantaje|Vera sabe quién es Olga sin antifaz, porque le quita las ojeras cada lunes
r:Rufo|c:Irene|celos|Irene le tatuó a Rufo una luna llena, y ahora aúlla todo el mes
r:Hugo|c:Zacarías|puesto|Zacarías le pidió a Hugo la licencia de sheriff, y era un vale de comida
r:Paca|c:Valentina|venganza|Valentina apuntó a un foco y cortó en dos la película de Paca
r:Dorian|c:Amparo|venganza|Dorian besó a Amparo en una escena de lluvia y estuvo dos días con el pelo de punta
r:Jacobo|c:Lucía|deuda|Jacobo contrató a Lucía como bombilla del proyector y nunca le pagó
r:Telmo|c:Úrsula|tierras|Úrsula le reclama a Telmo el alquiler del fondo de su estanque
r:Basilio|c:Lucía|venganza|Basilio saludó a Lucía de cerca y le salieron pecas
e:Yuzuki|r:Uli|celos|Uli le sirvió un café caliente a Yuzuki, y ella lo tomó como una declaración de guerra
e:Zenpachi|c:Zacarías|celos|Zenpachi y Zacarías comparan recibos los domingos, y siempre acaban mal
e:Nao|r:Rufo|celos|Nao y Rufo se cruzaron una noche, y cada uno dice que el otro ladró primero`;
{const L={e:'cerezo',r:'rodaje',c:'capas'},ks=Object.values(L),g=ks.flatMap(k=>TEMAS[k].gente),
 cruces=CRUCES_P.trim().split('\n').map(l=>{const[x,y,tipo,txt]=l.split('|');return{a:x.slice(2),b:y.slice(2),tipo,txt,org:'cruce',id:x+'|'+y}});
 TEMAS.cruce={n:'Encrucijada',mezcla:ks,pueblos:['Tres Caminos','Villa Revuelta','Puerto de Todos'],gente:g,viejos:g,rel:[...cruces,...ks.flatMap(k=>TEMAS[k].rel)],cruces}}
if(typeof module!=='undefined')module.exports={CRUCES_P};
