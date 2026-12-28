'use strict';
/* Pueblo de los cerezos: reparto original de Liar's Town. Nadie de aquí sale de otra obra.
   gente: corto|nombre|mujer|oficio|piel|pelo|peinado|ropa|detalle|traje|tocado|marca|extra|saludo
     peinado: ella 0 corto, 1 moño, 2 largo, 3 media melena; él 0 calva, 1 corto, 2 flequillo, 3 rapado, 4 de punta, 5 coleta
     traje: kimono, haori, armadura, monje, capa, peto. tocado: kasa, zorro, cuernos, flor, cinta, mascara, capucha, peineta, nieve
     marca: cicatriz, parche, pintura, lunar. extra: gafas, arr (arrugas), b1-b3 (barba), o + color de ojos
   lore y rel: como en lore.js */
const CEREZO={gente:`
Akemi|Akemi Hoshino|1|farolera mayor|e8b890|5a2c30|1|c8503c|f0c860|haori|flor||o8a5030|Anoche se apagó un farol. En este pueblo eso nunca es casualidad.
Botan|Botan Kuroda|0|cocinero de fideos|d89c70|2a2028|3|e8e0d0|b83c38|peto|cinta||b2 o4a3020|Siéntese. Con el estómago vacío no se piensa, se tropieza.
Chiyo|Chiyo Amano|1|maestra de elixires|e4b48c|d8d4dc|1|4a7a68|d8c878|kimono|||gafas arr o4a7a58|A mi edad ya no miento. Me olvido, que es más cómodo.
Daigo|Daigo Tetsuro|0|herrero tuerto|b87c54|3a2a28|1|6a4a3c|d87830|peto||parche|b3 o6a4a28|Hable alto. Treinta años de martillo no perdonan.
Emi|Emi Kazahaya|1|cartógrafa de nubes|f0c8a4|3c6a8c|3|5a90b8|f0ece0|haori|cinta||o3a78a8|Esa nube no estaba ahí ayer. La tengo apuntada.
Fumio|Fumio Shiraki|0|archivero|e8bc98|6a5a50|2|6a6048|c8b080|haori|||gafas o5a6a48|Baje la voz. Los pergaminos llevan siglos intentando dormir.
Genta|Genta Isobe|0|barquero|a86c48|28242c|4|3a6078|e0d0a8|kimono|kasa||b1 o3a4a58|Yo llevo a la gente de una orilla a otra. No pregunto a qué va.
Hotaru|Hotaru Mizushima|1|guardiana del santuario|f4d0b4|241c30|2|f0ece4|c03840|kimono|peineta||o7a4060|El santuario está abierto a todos. A las mentiras también, por desgracia.
Isamu|Isamu Karasawa|0|espadachín retirado|d4a078|a8a4ac|5|3a4458|9a3038|armadura||cicatriz|arr o4a5868|Colgué la espada hace años. Me mareo si veo sangre.
Jun|Jun Akizuki|0|titiritero|f0c4a0|7a3458|2|7a4a8c|e8c060|haori|mascara|pintura|o9a58a0|¿Con quién quiere hablar? ¿Conmigo o con el muñeco?
Kaoru|Kaoru Tachibana|1|campeona de esgrima|dca47c|c04a38|3|8a2c38|d8dce4|armadura|cinta||o3a7a5a|Si es un duelo, elija arma. Si es una pregunta, sea breve.
Lian|Lian Wen|1|mercader de sedas|ecc49c|1c1a28|1|2f8a7c|f0c050|kimono|peineta|lunar|o4a3428|Le hago precio de amigo: una respuesta por cada pregunta suya.
Mitsuki|Mitsuki Aoyama|1|actriz de máscaras|f8dcc8|e8e0ec|2|3a3868|d06080|kimono|mascara|pintura|o6a60b8|He llorado esta noche. ¿Quiere ver cómo lo hago otra vez?
Nao|Nao|0|mensajero de las colinas|e8b48c|9a4428|2|4a7058|e8c878|haori|zorro|lunar|o6a8a3a|Llevo cartas. No las leo. Casi nunca. Esa no, por lo menos.
Otsuru|Otsuru Shirahane|1|tejedora|f8e4d8|f0ecf0|3|e8e4ec|c84848|kimono|flor||o7a3038|Puede entrar en mi taller, pero no mire detrás del biombo.
Pao|Pao Ishikawa|0|inventor de cometas|e0ac80|4a7a4a|4|c89838|3a6a78|peto|cinta||gafas o4a7a40|¡Cuidado con eso! Vuela. O explota. Aún no lo sé.
Quan|Quan Zhou|0|maestro de go|e4b890|d0ccd4|0|4a3c5a|c8a860|haori|||b3 arr o3a3440|Usted acaba de mover. Ahora me toca a mí.
Ryota|Ryota Onigawa|0|jardinero|d0786c|f0e8dc|4|4a6a48|d8b070|peto|cuernos||oe0a830|No se asuste por los cuernos. Se me enganchan en las ramas, nada más.
Sayuri|Sayuri Fujimori|1|heredera del castillo|f8d8c0|3a2440|2|8a5aa0|f0d890|kimono|peineta|lunar|o6a4a90|Puede sentarse. No, ahí no. Ahí tampoco.
Tetsu|Tetsu Bansho|0|monje glotón|c88c60|3a2a28|3|d88030|7a3a28|monje|||o4a3020|He hecho voto de silencio. Empieza mañana.
Umeko|Umeko Sakai|1|destiladora de ciruela|dca484|b8a8b0|1|a04868|6a8a50|peto|flor||arr o5a4838|Pruebe esto. Si ve doble, tendrá dos testigos.
Wataru|Wataru Hayate|0|músico ambulante|cc9468|3c3040|5|4a5a80|d8a050|haori|kasa||b1 o5a6888|Le puse música a este crimen. Le falta el final.
Yuzuki|Yuzuki Shimo|1|bruja de la nieve|e8e4f0|a8d0e8|2|3a5a90|e8f0f8|capa|nieve||o58a0d0|Cierre la puerta. O déjela abierta, me da igual, el frío soy yo.
Zenpachi|Zenpachi Kurogane|0|cobrador de deudas|d8a884|1c1a20|2|2a2a34|a82c38|capa||cicatriz|o8a3038|No vengo a cobrarle. Hoy no. Apunte la fecha.`,
lore:`
Akemi|puesto|supo que {v} quería cambiar los mil faroles por lámparas sin farolera|Enciende mil faroles cada noche y conoce a cada uno por su nombre|Me dormí y dejé la calle a oscuras. Culpé al viento
Botan|obra|reconoció su caldo secreto en la olla de {v}|Lleva veinte años con la misma olla al fuego y nadie ha visto el fondo|Compré fideos hechos. Yo. Que no lo sepa nadie
Chiyo|tierras|recogía hierbas en una ladera que {v} mandó vallar|Cura a medio pueblo y al otro medio lo tiene avisado|Probé un elixir para rejuvenecer. Solo me rejuveneció la nariz
Daigo|venganza|perdió el ojo en la fragua por un hierro defectuoso que le vendió {v}|Forja espadas y luego pide que nadie las use|Hacía flores de hierro. Tengo sesenta. No se ría
Emi|obra|encontró su mapa del cielo firmado por {v}|Dibuja mapas de nubes, que caducan en una hora|Subí a un tejado a ver la tormenta y no supe bajar
Fumio|chantaje|perdió un pergamino único, y {v} era la única persona que lo sabía|Ha leído todos los libros del pueblo menos el que perdió|Escribía finales felices en las novelas tristes del archivo
Genta|deuda|empeñó su barca a {v} y no llegaba a pagarla|Cruza el río cuarenta veces al día y no sabe nadar|Tomaba clases de natación. En un barreño
Hotaru|puesto|descubrió que {v} había pedido otra guardiana para el santuario|Barre los pétalos del santuario, y los pétalos siempre ganan|Le pedí un deseo a mi propio santuario. Eso está prohibido
Isamu|herencia|esperaba la espada de su maestro, y {v} la puso a la venta|Ganó cien duelos y se desmayó en noventa|Practicaba con la espada. Me corté y me desperté una hora después
Jun|puesto|iba a quedarse sin teatro, porque {v} había contratado a otra compañía|Dice con sus muñecos lo que no se atreve a decir en persona|Discutía con un muñeco. Ganó él
Kaoru|celos|quedó segunda en el único torneo que ganó {v}|Reta a la gente a un duelo para no invitarla a cenar|Bailaba. Sola. Si lo cuenta, le reto
Lian|herencia|cruzó el mar para reclamar una casa que {v} ya había puesto a su nombre|Sabe decir «ganga» en nueve idiomas|Vendí una seda como antigua. Era del martes
Mitsuki|chantaje|firmó un papel con otro nombre, y {v} lo guardaba bajo llave|Tiene una máscara para cada día y no recuerda cuál es su cara|Ensayaba cómo parecer inocente. Qué mala suerte, ¿verdad?
Nao|chantaje|abrió una carta que no debía, y {v} le pilló con el sello en la mano|Corre más que el viento y tiene orejas para oírlo todo|Me comí el tofu del altar. Era para el zorro. Técnicamente, era para mí
Otsuru|celos|tejió meses para alguien que solo tenía ojos para {v}|Teje telas que parecen plumas y no deja mirar cómo lo hace|Buscaba plumas por la orilla. Son para el trabajo. No pregunte más
Pao|obra|vio volar su cometa gigante con el nombre de {v} pintado|Ha volado siete veces y ha aterrizado dos|Se me escapó una cometa con una gallina. La gallina está bien
Quan|deuda|perdió contra {v} una partida en la que había apostado la casa|Lleva once años pensando la misma jugada|Hice trampas jugando contra mí mismo. Y perdí
Ryota|venganza|vio cómo {v} talaba el cerezo que plantó con su abuela|Da miedo a los niños y ellos a él más|Les cantaba a los bulbos. Crecen mejor. Está demostrado
Sayuri|herencia|iba a perder el castillo por una firma de {v}|Tiene cuarenta habitaciones y cena de pie en la cocina|Me escapé a comer en un puesto de la calle. Repetí
Tetsu|deuda|se comió las provisiones de invierno de {v}, y la cuenta era larga|Busca la paz interior y la encuentra casi siempre en la despensa|Medía cuántos bollos caben en una manga. Catorce
Umeko|tierras|tenía sus ciruelos en un huerto que {v} decía suyo|Su licor ha acabado con tres guerras y ha empezado dos|Rebajé el licor con agua. Fue un año difícil
Wataru|celos|compuso una canción de amor y se la dedicaron a {v}|Llega a los pueblos con una canción y se va con otra|Desafiné. Me escondí hasta que se olvidara
Yuzuki|tierras|vivía en la cumbre donde {v} quería abrir unos baños calientes|Donde pisa nieva, y por eso nadie la invita a la playa|Me di un baño caliente. Casi no lo cuento
Zenpachi|venganza|fue a la cárcel por un robo que cometió {v}|Cobra las deudas de otros y perdona las que le dan pena|Pagué yo la deuda de una familia. Me hundiría la fama`,
rel:`
Akemi|Nao|deuda|Nao rompió once faroles de Akemi corriendo, y paga uno cada año
Akemi|Yuzuki|venganza|Yuzuki estornudó una vez y le congeló a Akemi trescientos faroles
Botan|Tetsu|deuda|Tetsu debe a Botan noventa cuencos de fideos y sigue llamándolo ayuno
Botan|Umeko|obra|Umeko dice que el caldo de Botan lleva su licor, y Botan dice que es al revés
Chiyo|Umeko|celos|Chiyo y Umeko quisieron a la misma persona hace cincuenta años, y ninguna dice a quién
Chiyo|Ryota|tierras|Ryota plantó flores justo donde Chiyo recogía sus venenos
Daigo|Isamu|obra|Isamu devolvió a Daigo su mejor espada porque «cortaba demasiado»
Daigo|Pao|deuda|Pao se llevó de la fragua de Daigo todo el hierro para una cometa que nunca voló
Emi|Pao|celos|Pao llegó a una nube antes que Emi, aunque fuera de cabeza
Emi|Yuzuki|obra|Yuzuki borra las nubes que Emi acaba de dibujar, y dice que es sin querer
Fumio|Mitsuki|chantaje|Fumio encontró en el archivo el nombre verdadero de Mitsuki
Fumio|Wataru|obra|Wataru canta en las plazas los poemas que Fumio guarda bajo llave
Genta|Lian|deuda|Genta hundió un cargamento de seda de Lian, y los peces van muy elegantes
Genta|Zenpachi|deuda|Zenpachi viaja gratis en la barca de Genta hasta que la deuda quede en cero
Hotaru|Nao|venganza|Hotaru guarda el tofu del altar bajo tres candados por culpa de Nao
Hotaru|Tetsu|puesto|Tetsu ocupó el santuario de Hotaru «una noche» y ya van dos inviernos
Isamu|Kaoru|puesto|Kaoru se quedó con la escuela de espada que dirigía Isamu
Kaoru|Isamu|celos|Kaoru ha retado a Isamu veinte veces, y él siempre tiene dentista
Jun|Mitsuki|celos|Jun hizo un muñeco igual que Mitsuki, y el muñeco recibió más aplausos
Mitsuki|Jun|puesto|Mitsuki y Jun se disputan el único teatro del pueblo
Lian|Otsuru|obra|Lian vende las telas de Otsuru diciendo que vienen de un país lejano
Otsuru|Genta|celos|Otsuru le debe la vida a Genta, y él no recuerda haberla salvado
Quan|Fumio|puesto|Quan juega con Fumio cada jueves, y se apuestan el cargo de archivero
Quan|Sayuri|herencia|Quan le ganó al abuelo de Sayuri una torre del castillo, y todavía la reclama
Ryota|Sayuri|tierras|Sayuri mandó podar en forma de cisne el árbol favorito de Ryota
Ryota|Hotaru|celos|Ryota le deja flores a Hotaru cada mañana, y ella cree que las trae el viento
Sayuri|Zenpachi|chantaje|Zenpachi sabe que el castillo de Sayuri está hipotecado hasta el tejado
Sayuri|Kaoru|celos|Sayuri y Kaoru eran inseparables hasta que un duelo se tomó en serio
Tetsu|Umeko|chantaje|Umeko vio a Tetsu beber licor en día de ayuno, y Tetsu paga su silencio en bollos
Umeko|Zenpachi|venganza|Zenpachi es hijo de Umeko, y ella no le perdona el oficio
Wataru|Kaoru|celos|Wataru compuso una canción sobre Kaoru, y ella le cortó una cuerda del laúd
Wataru|Akemi|deuda|Wataru durmió un mes en casa de Akemi y pagó con una canción sobre faroles
Yuzuki|Botan|celos|Yuzuki adora los fideos de Botan, pero se le congelan al primer sorbo
Zenpachi|Daigo|venganza|Daigo forjó los grilletes que llevó Zenpachi en la cárcel
Pao|Ryota|deuda|Pao estrelló una cometa en el jardín de Ryota y plantó los restos
Nao|Quan|obra|Nao le robó una ficha a Quan, y la partida lleva años parada por eso`};
/* Convierte un reparto en una temática. La usan todos los pueblos con reparto propio */
function montaReparto(k,D,base){const p=s=>s.trim().split('\n').map(l=>l.split('|')),F=Object.fromEntries(p(D.lore).map(([c,tipo,txt,lore,sec])=>[c,{tipo,txt,lore,sec}])),
 g=p(D.gente).map(([corto,nombre,g,of,piel,pelo,est,a,b,traje,toc,mar,ex,sal])=>({corto,nombre:nombre||corto,g:+g,of,sal,org:k,cor0:corto,look:{piel:'#'+piel,pelo:'#'+pelo,est:+est,ropa:['#'+a,'#'+b],traje:traje.split(':')[0],emb:traje.split(':')[1],toc,mar,ex:'nada',barba:+(ex.match(/\bb(\d)/)?.[1]||0),gaf:/gafas/.test(ex),arr:/\barr\b/.test(ex),ojo:'#'+ex.match(/\bo([0-9a-f]{6})/)[1],ancho:0,ceja:1},...F[corto]}));
 TEMAS[k]={...base,gente:g,viejos:g,rel:p(D.rel).map(([a,b,tipo,txt])=>({a,b,tipo,txt,org:k,id:a+'|'+b}))}}
montaReparto('cerezo',CEREZO,{...TEMAS.anime,n:'Cerezos',es:'Anime',pueblos:['Flor de Invierno','Kazemori','Puerto Farol'],rot:['ESTACIÓN','FIDEOS','ELIXIRES','SANTUARIO','ESCUELA','ARCHIVO','ESPADAS','PUERTO'],
  sitios:[['la estación','el martillo de hierro'],['el puesto de fideos','el cuchillo de pescado',['Barra','Mesa baja','Barriles de licor']],['la tienda de elixires','el elixir violeta'],['el santuario','el bastón sagrado',['Altar','Armario sagrado','Velas']],['la escuela de espada','la katana de entrenamiento',['Escritorio','Archivador','Retrato del maestro']],['el archivo de pergaminos','la cinta de seda'],['el cementerio de espadas','el té de flores',['Caseta','Mausoleo','Tumba reciente']],['el puerto de los faroles','la cuerda de amarre']]});
if(typeof module!=='undefined')module.exports={CEREZO,montaReparto};
