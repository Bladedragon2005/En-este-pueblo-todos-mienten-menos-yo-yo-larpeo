'use strict';
/* Historia de los personajes.
   nuevos: mismo formato que en temas.js.
   lore: corto|tipo de motivo|motivo ({v} = víctima)|quién es|secreto, en primera persona
   rel: quién|contra quién|tipo|vínculo. Si el segundo es la víctima, ese vínculo pasa a ser el motivo del primero. */
/* Motivos con palabras que sirven para cualquier historia */
const MOT_T={deuda:{n:'Una deuda',f:'«…y si el viernes no tengo hasta la última moneda, me quedaré con todo…»',r:'{v} iba a cobrarse la deuda quitándole todo'},
 herencia:{n:'Una herencia',f:'«…he cambiado el testamento. No verás ni una cucharilla…»',r:'{v} acababa de borrar su nombre del testamento'},
 chantaje:{n:'Un chantaje',f:'«…otro sobre el lunes, o todos sabrán lo que escondes…»',r:'{v} amenazaba con contar su secreto'},
 celos:{n:'Los celos',f:'«…a ti nunca te mirarán como me miran a mí. Acéptalo…»',r:'{v} siempre brillaba más, y se lo restregaba'},
 venganza:{n:'Una vieja venganza',f:'«…aquello fue hace años. Olvídalo de una vez…»',r:'{v} le había hecho un daño que nunca quiso reconocer'},
 puesto:{n:'Un puesto en juego',f:'«…mañana ese puesto será mío. Recoge tus cosas…»',r:'{v} estaba a punto de dejarle sin su puesto'},
 obra:{n:'Algo robado',f:'«…nadie creerá que era tuyo. Ahora es mío…»',r:'{v} le había robado lo que más quería, y presumía de ello'},
 tierras:{n:'Un territorio',f:'«…este sitio me pertenece. Vete antes del lunes…»',r:'{v} pensaba echarle del único sitio que sentía suyo'}};
const LORE={anime:{nuevos:`
Itachi|Itachi Uchiha|0|ninja en la sombra|p|1c1c28|6|1c1c28|a02c34|cinta oc02c34|Todo lo que ves aquí podría ser una ilusión.
Sakura|Sakura Haruno|1|ninja médica|p|f090b0|3|b83048|f0ece0|nada o4a9a60|Examiné el cuerpo por encima. No te va a gustar.
Kakashi|Kakashi Hatake|0|maestro ninja|c|d0d4dc|5|4a6a50|2c3450|cinta|Perdona el retraso. Me crucé con un gato negro.
Piccolo||0|maestro de Namek|v|79b86a|3|5a3a80|f0ece8|nada|Medito. O meditaba.
Freezer||0|emperador del espacio|b|eceaf0|3|7a4a9a|eceaf0|nada oc02c34|Qué pueblo tan encantador. Sería una pena que le pasara algo.
Trunks||0|viajero del futuro|p|a890c8|2|3a4a78|2c2c34|nada o3a70b0|En mi época, esta noche sale en los libros.
Sanji||0|cocinero pirata|c|f0d060|2|1c1c28|3a70b0|b1|Si tienes hambre, primero come. Luego hablamos.
Robin|Nico Robin|1|arqueóloga pirata|c|1c1c30|2|6a3a80|f0ece0|nada o3a70b0|Qué bonito cementerio. Lo digo de verdad.
Yami|Yami Sukehiro|0|capitán de los Toros Negros|c|17141f|1|2a2830|d8d4c8|b1|Supera tus límites, inspector. Ahora mismo.
Vanessa|Vanessa Enoteca|1|bruja del hilo|p|e080a8|2|5a2c50|2c1c30|nada|El destino es un hilo. El tuyo está enredado.
Joseph|Joseph Joestar|0|timador profesional|c|5a3a26|5|3a6a8a|e0b040|nada o3a9a80|Lo siguiente que vas a decir es «no me lo creo».
Giorno|Giorno Giovanna|0|joven capo|p|f0d050|2|e080a8|2c1c30|nada o3a9a80|Yo también tengo un sueño: irme a dormir.
Eren|Eren Jaeger|0|soldado de los muros|c|3a261e|2|7a6048|4a5a40|nada o3a9a70|Este pueblo también tiene muros. Solo que no se ven.
Armin|Armin Arlert|0|estratega|p|f0d880|2|7a6048|f0ece0|nada o4a80c0|He calculado tres teorías. Ninguna me deja dormir.
Nezuko|Nezuko Kamado|1|demonio de buen corazón|p|2a1c24|2|e090a8|3a2c30|nada oe080a0|¡Mmm! (Señala la puerta y asiente muy seria.)
Zenitsu|Zenitsu Agatsuma|0|cazador del trueno|c|f0b838|2|e8a030|f0ece0|nada|¡No me mates! Ah, que eres de los buenos.
Ryuzaki||0|detective sin dormir|p|17141f|5|e8e8ee|3a5a90|nada|Hay un cinco por ciento de posibilidades de que seas tú.
Gon|Gon Freecss|0|aprendiz de cazador|c|1c2c20|5|3a8a50|e08030|nada o7a4a20|¿Puedo ayudarte a investigar? ¡Porfa!
Killua|Killua Zoldyck|0|heredero de asesinos|p|e4e8f0|5|e4e4ee|3a4a80|nada o3a70b0|En mi familia esto se habría hecho más limpio.
Hisoka||0|mago tramposo|b|d04858|5|e080a8|e0b040|carta oe0b040|Elige una carta. Cualquiera. Ya sé cuál es.
Ichigo|Ichigo Kurosaki|0|segador sustituto|c|f08838|5|1c1c24|f0ece8|nada|Veo fantasmas. El de anoche no paraba de hablar.
Rukia|Rukia Kuchiki|1|segadora de almas|p|1c1c28|0|1c1c24|f0ece8|nada o5a5ab0|Te he hecho un dibujo del crimen. Es un conejo.
Spike|Spike Spiegel|0|cazarrecompensas|c|2c3a30|5|2c3a5a|e0c050|nada|Lo que tenga que pasar, pasará.
Shinji|Shinji Ikari|0|piloto a la fuerza|p|4a3024|1|e8e8ee|1c1c28|nada o3a60a0|Yo no quería venir. Nunca quiero.
Asuka|Asuka Langley|1|piloto estrella|p|d06030|2|c02c34|e08030|nada o3a80c0|¿Eres tonto? Si fui la mejor también anoche.
Lelouch|Lelouch Lamperouge|0|príncipe exiliado|p|1c1424|2|3a2a5a|e0b040|nada o9a40c0|Te ordeno que… nada, déjalo. Ya no funciona.
Roy|Roy Mustang|0|alquimista de fuego|c|17141f|2|2c4a80|e0b040|nada|No me hagas salir. Con lluvia no sirvo para nada.
Deku|Izuku Midoriya|0|aspirante a héroe|p|2a6a48|5|2f8a68|c83030|nada o2f8a50|Tengo trece cuadernos de notas sobre sospechosos.
Bakugo|Katsuki Bakugo|0|héroe explosivo|p|e8d890|5|2a2a30|e08030|nada oc03030|¡¿Y a ti quién te ha dado permiso para preguntar?!
Anya|Anya Forger|1|estudiante telépata|p|f0a0b8|3|2a2a30|e0b040|nada o3a9a70|Anya sabe lo que piensas. Piensas en cacahuetes.
Loid|Loid Forger|0|psiquiatra y nada más|c|e8c870|2|4a7a60|f0ece0|nada o3a70b0|Soy un psiquiatra corriente. Muy corriente.
Yor|Yor Forger|1|funcionaria discreta|p|17141f|2|b02c44|1c1c24|nada oc03040|¿Sangre? ¡Es salsa de tomate! Creo.
Power||1|demonio de sangre|p|f0c890|2|3a5a90|f0ece0|cuernos oe0b040|¡Yo resolví el caso! ¡Fui yo! No, espera.
Denji||0|cazador motosierra|c|f0c860|5|f0ece8|1c1c24|nada|¿Dan de cenar en la comisaría?
Conan|Conan Edogawa|0|niño demasiado listo|p|1c1c28|2|3a60b0|c02c34|gafas o3a70b0|Anda, qué raro. ¿No te has fijado en ese detalle?`,
lore:`
Naruto|puesto|quería ser jefe de la aldea, y {v} era la persona favorita para el cargo|Creció sin familia y ahora saluda a todo el pueblo por su nombre|Repetía ramen por séptima vez. Prometí que serían dos
Sasuke|venganza|juró que {v} pagaría por lo que le pasó a su clan|El último de una familia de la que nadie habla en voz alta|Entrenaba a escondidas. No quiero que sepan que aún me cuesta
Goku|deuda|vació la despensa de {v} en una sola noche y no ha pagado ni un grano de arroz|Ha salvado el mundo varias veces y nunca ha tenido trabajo|Me puse a buscar comida y me quedé dormido
Vegeta|celos|no soporta que {v} le ganara delante de todo el mundo|Un príncipe sin reino que friega los platos cuando nadie mira|Practicaba un baile para el cumpleaños de mi hija. Si lo cuentas, te destruyo
Luffy|obra|dice que {v} le escondió el sombrero, y eso no lo perdona|Quiere ser el rey de los piratas y no sabe leer un mapa|Me colé en la despensa. Había carne
Zoro|deuda|debe a {v} cien botellas y los intereses|Usa tres espadas y se pierde en una calle recta|Me perdí. Llevaba dos horas buscando la puerta
Nami|obra|descubrió que {v} vendía como suyos los mapas que dibuja ella|Dibuja el mapa del mundo y cobra por cada consejo|Contaba mi dinero. Dos veces. Y otra más por gusto
Asta|puesto|sueña con ser el Rey Mago, y {v} se reía de él en público|No tiene ni gota de magia y grita por diez|Hacía flexiones. Mil. Me da vergüenza no llegar a dos mil
Yuno|herencia|supo tarde que era de familia noble, y que {v} lo había ocultado|Un genio callado que lo aprendió todo compitiendo|Practicaba cómo dar las gracias en voz alta
Noelle|venganza|oyó a {v} llamarla fracaso delante de su familia|La noble que falla el tiro y nunca falla a los suyos|Practicaba puntería. Le di a una farola. A dos
Jotaro|chantaje|{v} tenía una foto suya abrazando a un delfín|Parece un matón y es biólogo marino|Miraba estrellas de mar. Son interesantes, ¿vale?
Dio|herencia|entró en la familia de {v} solo para quedarse con la mansión|Lleva un siglo quejándose de que nadie está a su altura|Ensayaba mi entrada triunfal. La puerta chirría y lo estropea
Mikasa|venganza|{v} le quitó la bufanda y la tiró al barro|Protege a los suyos aunque no se lo pidan|Remendaba mi bufanda. No quiero que nadie la vea rota
Levi|tierras|limpió la casa del bosque durante años, y {v} quería derribarla|El soldado más fuerte y el más maniático de la limpieza|Fregaba suelos ajenos. No podía dormir sabiendo cómo estaban
Tanjiro|venganza|su olfato le decía que {v} estuvo la noche en que perdió a su familia|Vendía carbón y pide perdón hasta a quien persigue|Rezaba por alguien que no se lo merecía
Light|chantaje|{v} encontró un cuaderno suyo lleno de nombres|Sacaba dieces y se aburría de ser perfecto|Compraba patatas fritas. Las como de una manera especial
Saitama|celos|él hace el trabajo y {v} se lleva los aplausos|Vence a cualquiera de un golpe y vive pendiente de las ofertas|Se me pasaron las rebajas y lloré un poco
Usagi|celos|vio a {v} paseando de la mano con su novio|Llega tarde a todo, incluso a salvar el mundo|Me comí la tarta que era para la fiesta
Bulma|obra|{v} patentó el invento que ella dibujó en una servilleta|Inventa máquinas imposibles y las guarda en cápsulas|Probaba una máquina del tiempo. Solo se movió el reloj
Hinata|herencia|su familia iba a entregar su lugar a {v}|Habla bajito y ve a través de las paredes|Tejía una bufanda para alguien. No, no diré para quién
Satoru|puesto|{v} movía hilos para echarle de la escuela|El más fuerte, y lo dice antes que tú|Compraba dulces en la otra punta del pueblo. No pienso compartirlos
Edward|obra|{v} se llevó el libro de alquimia que busca desde niño|Perdió un brazo por no aceptar un adiós|Bebía leche para crecer. No se lo digas a nadie
Itachi|chantaje|{v} sabía la verdad sobre su clan y le ponía precio|Todos le creen un traidor, y él prefiere que siga así|Vigilaba a mi hermano pequeño desde lejos
Sakura|celos|lleva años oyendo que {v} es mejor que ella|Cura a la gente y rompe paredes con la misma mano|Rompí una pared. Fue sin querer. Casi
Kakashi|deuda|{v} le prestó dinero para novelas y nunca lo recuperó|Llega tarde a todo con una excusa distinta|Leía una novela romántica. El capítulo doce me pudo
Piccolo|tierras|meditaba en una cascada que {v} acaba de comprar|Fue el malo del cuento y acabó de canguro|Aprendía a conducir. Suspendí otra vez
Freezer|tierras|le quiso comprar el planeta a {v} y recibió una carcajada|Vende planetas y nunca da garantía|Practicaba cómo parecer amable. Es agotador
Trunks|venganza|en su futuro, {v} es quien lo estropea todo|Vino del futuro con una espada y malas noticias|Quería ver a mis padres de jóvenes. Discutían
Sanji|celos|{v} dijo en público que su sopa estaba sosa|Nunca deja a nadie con hambre, ni a sus enemigos|Cocinaba para quien no puede pagar. Que no se entere nadie
Robin|obra|{v} vendió unas piedras antiguas que ella había descifrado|Lee lenguas muertas y hace chistes siniestros|Copiaba la inscripción de una tumba. Es un pasatiempo como otro
Yami|deuda|apostó con {v} el sueldo de todo su equipo|Vino en barco desde muy lejos y se quedó por cabezota|Perdí a las cartas hasta la camisa. Literalmente
Vanessa|chantaje|{v} sabía de qué bosque se escapó|Cambió una jaula por un vaso de vino|Leía el destino de un gato. Le va mejor que a mí
Joseph|deuda|vendió a {v} un puente que no era suyo|Gana todas las peleas huyendo a tiempo|Preparaba una broma con cuerda. Salió regular
Giorno|puesto|{v} se interponía entre él y el mando de la ciudad|Quiere limpiar los bajos fondos desde dentro|Plantaba flores donde había basura
Eren|tierras|{v} mandaba cerrar la puerta por la que quería salir|Solo quería ver el mar|Miraba el mar. Pensé que me sentiría mejor
Armin|obra|{v} se llevó el libro de su abuelo sobre el mundo exterior|Lee mapas de sitios que nadie ha visto|Lloraba por un amigo. No sé si lo sigue siendo
Nezuko|venganza|se pone a gruñir cada vez que oye el nombre de {v}|Duerme en una caja y protege a su hermano|(Dibuja una luna, un paseo y un helado.) Mmm
Zenitsu|celos|{v} se casó con la persona a la que él pidió matrimonio nueve veces|Tiembla despierto y es temible dormido|Me escondí debajo de un banco. Toda la hora
Ryuzaki|celos|{v} resolvió un caso antes que él|Resuelve crímenes imposibles a base de azúcar|Robé una tarta entera. Mi rendimiento baja sin glucosa
Gon|venganza|{v} sabía dónde estaba su padre y no se lo dijo|Busca a su padre por medio mundo y hace amigos por el camino|Pescaba. Quería ganar una apuesta
Killua|herencia|su familia quiere que vuelva, y {v} iba a entregarle|Dejó el negocio familiar, que era matar gente|Me gasté la paga de un año en chocolate
Hisoka|chantaje|{v} descubrió todas las cartas que guarda en la manga|Solo se divierte cuando puede perder|Construía castillos de naipes. Es mi momento de paz
Ichigo|tierras|{v} quería cerrar la clínica de su familia|Estudia de día y despide almas de noche|Perseguía a un fantasma. No, no puedo demostrarlo
Rukia|herencia|{v} convenció a su clan de que no era digna del apellido|Dibuja fatal y se ofende si te ríes|Dibujaba conejos en una pared. Los borraré
Spike|deuda|{v} se quedó con la recompensa de su mejor captura|Huye de un pasado que le sigue silbando|Perdí la recompensa y la cena. Un martes cualquiera
Shinji|puesto|{v} dijo que cualquiera pilotaría mejor que él|Obedece para que alguien le diga que lo hizo bien|Escuchaba la misma canción una y otra vez
Asuka|puesto|{v} iba a ocupar su asiento de piloto|Necesita ser la primera hasta en la cola del pan|Lloré. Dilo por ahí y te arrepentirás
Lelouch|herencia|{v} ayudó a quitarle el trono|Planea revoluciones entre clase y clase|Subí unas escaleras y tuve que descansar una hora
Roy|puesto|quiere llegar a lo más alto, y {v} bloqueaba su ascenso|Chasquea los dedos y arde lo que mire|Tenía una cita. No se presentó. Ha sido la lluvia
Deku|obra|{v} le robó el cuaderno donde apunta a todos los héroes|Llora mucho y no se rinde nunca|Seguía a mi héroe favorito para pedirle otra firma
Bakugo|celos|{v} quedó por delante de él en el examen|Habla a gritos incluso cuando está de acuerdo|Ayudé a una señora con la compra. Ni una palabra
Anya|chantaje|{v} sabía que lee la mente y quería llevarla a un laboratorio|Suspende todo y sabe lo que piensa el profesor|Anya buscaba cacahuetes. Anya no se arrepiente
Loid|chantaje|{v} había averiguado su verdadero trabajo|Padre modelo, marido modelo y otras mentiras|Atendía a un paciente. A esa hora. Con una peluca
Yor|chantaje|{v} vio lo que lleva en el bolso|Cocina mal y entra por la ventana muy bien|Practicaba una receta. Ya no queda cocina
Power|deuda|apostó con {v} un gato que no era suyo|Miente siempre y quiere mucho a su gato|Buscaba a mi gato. ¡Estaba en mi cabeza!
Denji|deuda|heredó una deuda enorme, y {v} se la reclamaba|Solo pide pan con mermelada y que le quieran|Rebuscaba en la basura. Costumbre
Conan|venganza|{v} trataba con unos hombres de negro|Resuelve lo que los adultos no ven, porque no es un niño|Ponía la voz de otra persona por teléfono. Es largo de explicar`,
rel:`
Vegeta|Goku|celos|Vegeta lleva la cuenta de cada combate que ha perdido contra Goku, y son todos
Goku|Vegeta|deuda|Goku rompió la nave de Vegeta y prometió pagarla con trabajo que nunca encontró
Piccolo|Goku|venganza|Piccolo juró acabar con Goku antes de terminar cuidando de su hijo
Freezer|Goku|venganza|Goku partió en dos el orgullo de Freezer, y no solo el orgullo
Trunks|Freezer|venganza|Trunks cortó a Freezer en pedazos una vez, y aun así no se fía
Freezer|Vegeta|tierras|Freezer se quedó con el planeta de Vegeta y luego le puso a trabajar para él
Bulma|Vegeta|deuda|Bulma le paga el alquiler, la comida y las paredes rotas a Vegeta
Sasuke|Itachi|venganza|Sasuke lleva toda la vida persiguiendo a su hermano Itachi por algo que entendió mal
Naruto|Sasuke|celos|Naruto pasó años corriendo detrás de Sasuke para traerlo a casa
Sakura|Sasuke|celos|Sakura esperó a Sasuke en un banco toda una noche, y él se fue sin despedirse
Hinata|Sakura|celos|Hinata veía a Naruto mirar a Sakura y se le caía el alma a los pies
Kakashi|Naruto|deuda|Kakashi invitó a ramen a Naruto y tuvo que hipotecar la casa
Luffy|Sanji|deuda|Luffy entra de noche en la cocina de Sanji, y Sanji ya pone cepos
Zoro|Sanji|celos|Zoro y Sanji llevan años discutiendo quién de los dos es más fuerte
Nami|Zoro|deuda|Zoro le debe tanto dinero a Nami que ya ni lo calculan
Luffy|Goku|deuda|Luffy y Goku apostaron quién comía más, y arruinaron tres restaurantes
Robin|Conan|chantaje|Conan sabe que Robin firmó con otro nombre en veinte bibliotecas
Asta|Yuno|puesto|Asta y Yuno crecieron en la misma iglesia y quieren el mismo trono
Noelle|Asta|celos|Noelle dice que no piensa en Asta, y lo dice doce veces al día
Yuno|Yami|puesto|Yuno pidió plaza en el equipo de Yami y él le mandó a por tabaco
Vanessa|Yami|celos|Vanessa espera a que Yami se dé cuenta de algo desde hace años
Asta|Deku|celos|Asta y Deku empezaron sin poderes, y cada uno cree que el otro lo tuvo más fácil
Jotaro|Dio|venganza|La familia de Jotaro y la de Dio se odian desde hace cien años
Dio|Joseph|tierras|Dio lleva el cuerpo de un pariente de Joseph, y a Joseph le parece fatal
Giorno|Dio|herencia|Giorno es hijo de Dio, aunque en las comidas familiares nadie saca el tema
Joseph|Jotaro|deuda|Joseph estrelló otro avión y Jotaro puso el dinero
Mikasa|Levi|venganza|Levi golpeó a Eren en un juicio, y Mikasa lo apuntó
Eren|Armin|venganza|Eren le dijo a Armin algo imperdonable en una mesa, y nunca lo hablaron
Levi|Eren|deuda|Eren ensució la casa de Levi y todavía la está limpiando
Tanjiro|Nezuko|venganza|Tanjiro lleva a su hermana Nezuko a la espalda y no deja que nadie se acerque
Zenitsu|Nezuko|celos|Zenitsu le ha pedido matrimonio a Nezuko en cada festival
Light|Ryuzaki|chantaje|Light y Ryuzaki juegan al tenis para averiguar cuál de los dos miente
Ryuzaki|Conan|celos|Ryuzaki y Conan compiten por resolver los casos antes que el otro
Gon|Hisoka|venganza|Gon guarda la chapa que Hisoka le regaló para humillarle
Killua|Gon|celos|Killua dejó a su familia por ser amigo de Gon, y teme que Gon tenga otros
Yor|Killua|puesto|La familia de Killua y la jefa de Yor se disputan los mismos encargos
Loid|Yor|chantaje|Loid y Yor están casados, y ninguno sabe a qué se dedica el otro
Anya|Loid|chantaje|Anya sabe que Loid es espía y guarda silencio a cambio de dibujos animados
Bakugo|Deku|celos|Bakugo conoce a Deku desde pequeño y no soporta que le haya alcanzado
Asuka|Shinji|puesto|Asuka no perdona que Shinji pilote mejor sin querer pilotar
Rukia|Ichigo|obra|Rukia le prestó sus poderes a Ichigo una noche y él se los quedó meses
Power|Denji|obra|Power le roba el desayuno a Denji y luego jura que fue el gato
Roy|Edward|chantaje|Roy hace bromas sobre la altura de Edward, y Edward guarda pruebas de sus citas
Saitama|Deku|celos|Deku le pidió su secreto a Saitama, y no se cree que sean flexiones
Usagi|Bulma|deuda|Usagi rompió un radar de Bulma pensando que era una polvera
Satoru|Kakashi|celos|Satoru y Kakashi se tapan los ojos, y discuten quién lo hizo primero
Lelouch|Light|celos|Lelouch y Light se saludan con educación y ninguno se bebe el té`},
cine:{nuevos:`
Ron|Ron Weasley|0|mago pelirrojo|p|d0602c|2|a04028|d8a040|nada o3a70b0|Yo no he visto nada. Y si había arañas, menos.
Severus|Severus Snape|0|profesor de pociones|p|17141a|6|17161c|2c2c34|nada|Evidentemente, el talento no lo es todo en su oficio.
Voldemort|Lord Voldemort|0|mago tenebroso|b|eceaf0|3|1c2420|2c3a30|nada oc02c34|Puedes decir mi nombre. Nadie se atreve.
Luke|Luke Skywalker|0|granjero de Tatooine|p|e8c880|2|e8e4d8|a08868|nada o3a70b0|Yo iba a recoger unos convertidores.
Han|Han Solo|0|contrabandista|c|5a3a26|2|2c2c34|f0ece0|nada|Tranquilo. Sé lo que hago. Casi siempre.
Yoda||0|maestro muy anciano|v|c8d0b8|0|a08868|e4d8c0|orejas|Preguntas tienes. Respuestas, quizá.
Aragorn||0|montaraz del norte|c|3a261e|6|3a3a30|6a5a40|b3|He dormido en sitios peores que este pueblo.
Frodo|Frodo Bolsón|0|hobbit muy lejos de casa|p|2c1c18|2|4a6a48|c8a070|nada o3a80c0|No llevo nada en el bolsillo. ¿Por qué lo preguntas?
Gollum||0|criatura de las cuevas|b|8a8c80|0|6a5a48|4a4038|nada o5aa0b0|¡No lo cogimos! ¡No, no lo cogimos, tesoro!
Legolas||0|elfo arquero|p|ecd890|6|4a6a48|a08868|orejas o3a80c0|Una sombra se mueve en este lugar. Bueno, varias.
Joker||0|payaso del crimen|b|3f9a50|6|6a2c70|3f8a4a|sonrisa|¿Por qué tan serio? Si solo es un cadáver.
Bruno|Bruno Díaz|0|millonario noctámbulo|c|17141a|2|1c1c24|8a8a90|nada o3a60a0|Anoche estaba en una fiesta. Pregunte. Había mucha gente.
Selina|Selina Kyle|1|ladrona de guante blanco|p|1c1418|0|1c1a22|3a3a44|antifaz o3f9a60|¿Joyas? ¿Qué joyas? Miau.
Sarah|Sarah Connor|1|superviviente|c|a87848|2|2c2c34|5a5a50|nada|No confíes en ninguna máquina. Ni en la del café.
Arnold|T-800|0|máquina del futuro|c|3a261e|5|17161c|2c2c34|sol|Volveré. A contestar, digo.
Doc|Emmett Brown|0|inventor del tiempo|p|f0f0f4|5|f0ece8|d8a040|nada|¡Gran Scott! ¿Qué año es este?
Tony|Tony Montana|0|empresario de Miami|c|17141a|2|f0ece8|c02c34|nada|Yo siempre digo la verdad. Hasta cuando miento.
Beatrix|Beatrix Kiddo|1|novia con katana|p|ecd070|2|e8c838|17161c|nada o3a80c0|Tengo una lista. Tú no sales. De momento.
Vincent|Vincent Vega|0|cobrador a domicilio|p|17141a|6|17161c|f0ece8|nada|¿Sabes cómo llaman a la hamburguesa en este pueblo?
Hannibal|Hannibal Lecter|0|psiquiatra y gourmet|p|8a8488|1|e8e4e0|5a5a68|nada oa03030|Tienes hambre. Quédate a cenar.
Clarice|Clarice Starling|1|aprendiz de agente|p|7a4a2c|3|4a5a68|e8e0d0|nada o3a70b0|Yo iba a hacer esas mismas preguntas.
Maximo|Máximo Décimo|0|gladiador|c|3a261e|1|6a3a2c|b08a50|b3|En esta vida o en la otra, pero terminemos pronto.
William|William Wallace|0|rebelde escocés|c|7a5030|6|4a6a5a|8a4a3a|b3 o3a80c0|Podrás quitarme el tiempo, pero no la libertad.
Elsa||1|reina del hielo|p|f0e8c8|2|7ac0e0|e8f4fc|nada o3a90c8|No, no he bajado yo la temperatura. Bueno, un poco.
Mary|Mary Poppins|1|niñera voladora|p|3a261e|1|2c3a5a|c02c34|nada o3a80c0|Los interrogatorios, con azúcar, pasan mejor.
Norman|Norman Bates|0|dueño de un motel|p|2c2018|2|6a5a50|e0d8c8|nada|Mi madre dice que no debería hablar contigo.
Jackie|Jack Torrance|0|guarda de hotel|c|4a3024|1|8a3a34|3a4a68|nada|Todo trabajo y nada de juego. Eso me pasa.
Amelie|Amélie Poulain|1|camarera soñadora|p|17141a|0|b02c34|3f7a50|nada|Me gusta romper el caramelo de la crema con la cuchara.
Barbie||1|muñeca con de todo|p|f4e080|2|f070a8|f0ece8|nada o3a90c8|¡Hola! En mi mundo los crímenes acaban a las cinco.`,
lore:`
Harry|venganza|cree que {v} ayudó a quien le dejó huérfano|Vivió bajo una escalera hasta que llegó una carta|Me puse la capa invisible y me perdí yo solo
Hermione|obra|{v} firmó un trabajo que escribió ella entero|Ha leído la biblioteca dos veces y sigue nerviosa|Devolvía un libro con un día de retraso. Qué vergüenza
Indiana|obra|{v} vendió una reliquia que debía estar en un museo|Da clases por la mañana y huye de rocas por la tarde|Vi una serpiente y no salí de encima de una mesa
Jack|obra|{v} se quedó con su barco y le cambió el nombre|Capitán de un barco que casi nunca tiene|Buscaba ron. Siempre se acaba. ¿Por qué se acaba?
Vito|puesto|{v} quería mandar en su barrio sin pedir permiso|Hace favores y nunca olvida quién los pidió|Compraba naranjas y daba de comer a un gato
Marty|deuda|{v} le reclamaba el arreglo de un coche muy raro|Toca la guitarra demasiado alto para su época|Casi borro a mi familia sin querer. Ya está arreglado
Rocky|puesto|{v} amañó el combate de su vida|Empezó pegando a filetes y acabó en lo alto de una escalera|Hablaba con mis tortugas. Me entienden
Forrest|herencia|{v} dijo que la herencia de su madre no era para alguien como él|Estuvo en todas partes sin proponérselo|Corría. Empecé y ya no supe parar
Neo|chantaje|{v} conocía su otro nombre y lo que hacía de noche|Dejó la oficina cuando descubrió que no existía|Intentaba doblar una cuchara. Doblé tres. A mano
Trinity|chantaje|{v} vendió su rastro a unos hombres de traje|Entra en cualquier sistema y sale por la ventana|Robé una moto. La devolví con el depósito lleno
Leia|tierras|{v} firmó la orden que borró su hogar del mapa|Princesa, senadora y la única que trae un plan|Me rehacía los moños. Llevan una hora. Cada uno
Darth|venganza|{v} se rio de su respiración delante de sus soldados|Fue un niño que quería salvar a su madre|Buscaba a mis hijos para hablar. No sé empezar
Bond|puesto|{v} pidió que le retiraran la licencia|Sirve a su país y destroza todos sus coches|Perdí al póker. Mucho. No se lo cuentes a la oficina
Katniss|venganza|{v} metió el nombre de su hermana en un sorteo|Aprendió a cazar para que su familia cenara|Cazaba en el bosque prohibido. Hay costumbres que no se van
Ripley|puesto|avisó del peligro, y {v} hizo que la despidieran|La única que hizo caso al protocolo y la única que volvió|Buscaba a mi gato por los conductos
Gandalf|obra|{v} guardaba un anillo que no le pertenecía|Llega cuando se lo propone, y siempre con fuegos artificiales|Preparaba fuegos artificiales sin permiso
Dorothy|tierras|{v} quería quedarse con la granja de su tía|Un tornado la llevó lejos y solo quería volver|Buscaba a mi perro. Estaba con el espantapájaros
Rose|herencia|su familia lo perdió todo, y {v} compró hasta el apellido|Eligió una puerta flotando en vez de una vida de porcelana|Tiré al agua una joya carísima. Creo que me arrepiento
Willy|obra|{v} vendía chocolate con su receta secreta|Cerró la fábrica al mundo porque le copiaban los caramelos|Probaba un chicle nuevo. Aún floto un poco
Obi-Wan|venganza|perdió a su mejor alumno por culpa de {v}|Vive en el desierto vigilando a un niño desde lejos|Hablaba con mi maestro. Lleva muerto unos años
Ethan|chantaje|{v} tenía la lista con su verdadero nombre|Salta de sitios altos aunque haya ascensor|Colgaba de un techo. Practicaba, nada más
Ron|celos|está harto de que {v} se lleve siempre la gloria|El sexto de siete hermanos y el primero en tener hambre|Huía de una araña. Era enorme. Como un botón
Severus|celos|quiso toda la vida a quien eligió a {v}|El profesor más temido y el que más calla|Miraba una foto antigua. No haré más comentarios
Voldemort|puesto|{v} se negó a llamarle señor|Repartió su alma en objetos y perdió la lista|Practicaba mi risa. No me sale natural
Luke|herencia|supo por {v} quién era su padre de verdad|Miraba dos soles soñando con irse|Besé a alguien que no debía. No preguntes
Han|deuda|{v} le reclamaba un cargamento que tiró al espacio|Dice que solo le importa el dinero, y siempre vuelve|Empujaba mi nave. Otra vez no arrancaba
Yoda|tierras|{v} quería secar el pantano donde vive|Enseñó a todos durante ochocientos años|Ranas comía. Mis favoritas son
Aragorn|herencia|{v} quería sentarse en el trono que le toca por sangre|Un rey que prefiere que le tomen por vagabundo|Me lavaba el pelo. Que conste
Frodo|chantaje|{v} sabía lo que lleva colgado del cuello|El más pequeño cargó con lo más pesado|Segundo desayuno. A medianoche. Lo sé
Gollum|obra|jura que {v} le quitó su regalo de cumpleaños|Vivió quinientos años con un anillo y consigo mismo|Hablábamos los dos solos, tesoro. Él y yo
Legolas|celos|{v} presumía de haber acertado más flechas que él|Camina sobre la nieve sin despeinarse|Conté mal mis flechas y volví a contarlas
Joker|celos|{v} contó su mejor chiste y se rieron más|Cambia la historia de sus cicatrices según quién pregunte|Lloraba en el tocador. Es broma. ¿O no?
Bruno|venganza|vio a {v} en el callejón donde perdió a sus padres|Dona hospitales de día y no duerme de noche|Estaba en una cueva. Con murciélagos. Es una afición
Selina|deuda|{v} le encargó un robo y no lo pagó|Roba a los ricos y da de comer a los gatos|Abría una caja fuerte. Estaba vacía, así que no cuenta
Sarah|venganza|asegura que {v} fabricará las máquinas del fin del mundo|Era camarera hasta que alguien vino del futuro|Enterraba latas de comida. Ya me lo agradeceréis
Arnold|venganza|{v} aparecía en su lista de objetivos|Vino a destruir y aprendió a chocar los cinco|Practicaba la sonrisa. Resultado: insuficiente
Doc|obra|{v} se atribuyó el invento que le costó treinta años|Se cayó del váter y así inventó el viaje en el tiempo|Esperaba un rayo. Cayó en otro sitio
Tony|puesto|{v} mandaba antes que él, y a Tony no le gustan las colas|Llegó sin nada y lo quiso todo antes del viernes|Me quedé dormido en la bañera
Beatrix|venganza|{v} estaba en su boda, y no como invitado|Despertó tras cuatro años con una lista de nombres|Ensayaba a mover el dedo gordo del pie
Vincent|deuda|venía a cobrar una deuda, y {v} no pensaba pagar|Discute de comida camino del trabajo|Bailaba. Descalzo. Gané un trofeo que no era mío
Hannibal|celos|{v} criticó una de sus cenas en el periódico|Aprecia la música, el arte y los buenos modales|Preparaba una cena. No preguntes el menú
Clarice|puesto|{v} no quería mujeres en su unidad|Aún oye corderos cuando cierra los ojos|Lloraba en el coche. Se me pasa enseguida
Maximo|venganza|perdió su casa y a los suyos por una orden de {v}|Fue general, luego esclavo y luego leyenda|Tocaba el trigo con la mano. Me recuerda a casa
William|tierras|{v} mandó soldados a quedarse con su valle|Quería una granja y acabó con un ejército|Me quitaba la pintura azul. No sale
Elsa|herencia|{v} quería la corona de su hermana y la suya|Se encerró años por miedo a congelar a quien quería|Cantaba sola en lo alto de una torre. Muy alto
Mary|puesto|{v} la despidió por hacer volar a los niños|Llega con el viento y se va sin despedirse|Hablaba con el mango de mi paraguas. Tiene opiniones
Norman|chantaje|{v} pasó una noche en su motel y vio demasiado|Cuida del negocio y de su madre, dice|Discutía con mi madre. Ella ganó
Jackie|obra|{v} se rio del libro que lleva meses escribiendo|Aceptó cuidar un hotel vacío para poder escribir|Escribí la misma frase quinientas veces
Amelie|chantaje|{v} descubrió quién cambia las cosas de sitio en el barrio|Arregla vidas ajenas para no mirar la suya|Le cambié las zapatillas a un vecino por otras más pequeñas
Barbie|tierras|{v} quería derribar su casa de ensueño|Ha tenido doscientos trabajos y ningún ascensor|Pensaba en la muerte. En plena fiesta. No me lo explico`,
rel:`
Harry|Voldemort|venganza|Voldemort le dejó a Harry una cicatriz y ningún padre
Severus|Harry|celos|Severus ve en Harry al hombre que se casó con la mujer que quería
Ron|Harry|celos|Ron quiere a Harry como a un hermano y odia ser siempre el amigo de
Ron|Hermione|celos|Ron tardó siete años en decirle a Hermione lo que todos sabían
Voldemort|Severus|chantaje|Voldemort empieza a sospechar para quién trabaja Severus
Luke|Darth|herencia|Darth es el padre de Luke, y se lo dijo en el peor momento posible
Leia|Darth|tierras|Darth estaba delante cuando desapareció el planeta de Leia
Obi-Wan|Darth|venganza|Obi-Wan entrenó a Darth y le dejó atrás en un río de lava
Han|Leia|celos|Leia le dijo a Han que le quería, y él contestó «lo sé»
Han|Luke|celos|Han vio a Luke besar a Leia y estuvo una semana sin hablar
Yoda|Luke|puesto|Yoda dijo que Luke era demasiado mayor para el puesto
Gollum|Frodo|obra|Gollum dice que Frodo lleva algo suyo colgado del cuello
Frodo|Gandalf|venganza|Gandalf invitó a Frodo a un paseo y le tuvo un año fuera
Gandalf|Voldemort|puesto|Gandalf y Voldemort se presentaron al mismo congreso de magia y solo salió uno
Harry|Gandalf|celos|A Harry siempre le preguntan si Gandalf es su director
Legolas|Katniss|celos|Legolas y Katniss compitieron con el arco y ninguno acepta el empate
Aragorn|Legolas|deuda|Aragorn le debe a Legolas un caballo y dos peines
Bruno|Joker|venganza|Bruno y el Joker no saben vivir el uno sin el otro
Joker|Bruno|celos|El Joker dice que Bruno le completa, y Bruno pide otra mesa
Selina|Bruno|obra|Selina robó un collar a Bruno, y él se lo dejó robar
Neo|Trinity|celos|Trinity supo que quería a Neo porque se lo dijo una adivina
Marty|Doc|deuda|Marty destrozó el coche de Doc en 1955 y lo devolvió en 1985
Sarah|Arnold|venganza|Arnold quiso matar a Sarah, y años después se ofreció a cuidar de su hijo
Arnold|Neo|puesto|Arnold considera a Neo un error del sistema pendiente de corregir
Indiana|Jack|obra|Jack robó a Indiana un ídolo que Indiana acababa de robar
Bond|Ethan|puesto|Bond y Ethan se presentaron a la misma misión y se sabotearon el paracaídas
Vito|Tony|puesto|Vito dice que Tony grita demasiado para llegar a viejo
Tony|Vincent|deuda|Vincent perdió un maletín de Tony, y dice que brillaba
Beatrix|Vincent|venganza|Beatrix y Vincent trabajaron para jefes que se conocen demasiado
Clarice|Hannibal|chantaje|Hannibal ayuda a Clarice a cambio de recuerdos de su infancia
Hannibal|Willy|celos|Hannibal considera que Willy no respeta la alta cocina
Norman|Jackie|puesto|Norman y Jackie comparan sus hoteles, y ninguno tiene clientes que repitan
Rose|Jack|celos|Rose conoció a otro Jack en un barco, y este finge que era él
Dorothy|Mary|obra|Dorothy cree que Mary le robó la idea de viajar por el aire
Elsa|Barbie|tierras|Elsa congeló por accidente la piscina de Barbie
Rocky|Maximo|celos|Rocky y Máximo discuten quién ha recibido más golpes
Forrest|Rocky|celos|Rocky quiso salir a correr con Forrest y le perdió de vista en Kansas
Maximo|William|celos|Máximo y William se roban frases para arengar a las tropas
Amelie|Norman|chantaje|Amélie le devolvió a Norman una caja de recuerdos que él creía bien escondida
Ripley|Arnold|venganza|Ripley no se fía de Arnold desde que otra máquina la traicionó`},
marvel:{nuevos:`
Miles|Miles Morales|0|el otro Spider-Man|o|17141a|1|17161c|c02c34|nada|Tenía deberes. Lo de colgarme del techo fue después.
Gwen|Gwen Stacy|1|Spider-Gwen|p|f0e0a0|0|f0ece8|e070a8|nada o3a80c0|Ensayaba con el grupo. Pregunta a los vecinos, que se quejan.
Clint|Clint Barton|0|Ojo de Halcón|c|a87848|1|3a2c50|6a4a90|nada|Tengo buena puntería y ninguna gana de estar aquí.
Bucky|Bucky Barnes|0|Soldado de Invierno|p|3a261e|6|2c3440|a02c34|b1|No me acuerdo. Esta vez de verdad.
Sam|Sam Wilson|0|Falcon|o|17141a|3|a02c34|d8d8e0|b3|Por tu izquierda. Perdona, es la costumbre.
Vision||0|sintezoide|r|c02c44|3|2f7a5a|e0b040|nada oe0b040|Existe un 87 % de probabilidad de que esta charla sea incómoda.
Shuri||1|princesa inventora|o|17141a|1|2c2c3c|8a70c0|nada|Tu libreta es de papel. De papel. Qué tierno.
Scott|Scott Lang|0|Ant-Man|c|3a261e|2|a02c34|2c2c34|nada|Salgo de la cárcel, me hago pequeño y siempre me ven.
Hope|Hope van Dyne|1|la Avispa|p|17141a|0|2c3450|e0b040|nada|Hazlo rápido. Tengo una empresa que dirigir.
Drax||0|destructor literal|v|5a7a50|3|5a3a3a|a02c34|nada|No escondo nada. Llevo muy poca ropa.
Quill|Peter Quill|0|Star-Lord|c|a86838|2|8a3a2c|3a4a68|b3|Star-Lord. ¿Nada? ¿En serio que no te suena?
Rocket||0|mapache enfadado|g|5a4a44|1|e07830|2c3a50|animal|Como me llames mapache, te quito la placa. Y una pierna.
Nebula||1|hija de Thanos|z|3a5a90|0|3a2c50|8a8a98|nada|Mi hermana miente. Empieza por ahí.
Thanos||0|titán con un plan|l|8a6ab0|3|2c3a68|e0b040|nada|Seis sospechosos. Yo los dejaría en tres.
Hela||1|diosa de la muerte|p|17141a|2|1c3a30|2f7a5a|cuernos o3f9a60|Un muerto. Uno. Qué pueblo tan aburrido.
Valkiria||1|guerrera de Asgard|m|1c1418|2|e8e4e0|3a5a90|nada|Contesto si invitas.
Ultron||0|inteligencia sin paciencia|b|8a90a0|1|5a606c|c02c34|hierro|He leído todo internet. No os salva nada.
Norman|Norman Osborn|0|Duende Verde|p|8a4a2c|2|3a6a48|5a3a80|nada o3f9a50|Yo soy un científico. El otro no está ahora.
Otto|Otto Octavius|0|Doctor Octopus|p|4a3024|1|4a5a38|d8a040|sol|Tengo las manos ocupadas. Las seis.
Eddie|Eddie Brock|0|Venom|c|5a3a26|1|1c1c24|e8e8ee|nada|Estamos bien. ESTOY bien. He dicho estoy.
Kingpin|Wilson Fisk|0|empresario respetable|p|e8c8b0|3|f0ece8|2c2c34|nada|Yo solo quiero lo mejor para esta ciudad.
Frank|Frank Castle|0|Punisher|c|17141a|1|17161c|e8e8ee|nada|Si hubiera sido yo, no tendrías cuerpo.
Jessica|Jessica Jones|1|detective privada|p|17141a|2|2c2c38|5a5a68|nada|Este caso me lo ofrecieron a mí. Pagaban mal.
Luke|Luke Cage|0|héroe de Harlem|o|17141a|3|e0b040|3a3a44|b3|La camiseta es nueva. Que nadie dispare.
Charles|Charles Xavier|0|profesor X|p|e8c8b0|3|3a3a50|a02c34|nada o3a70b0|Pregunta en voz alta, por cortesía. Ya te he oído.
Erik|Erik Lehnsherr|0|Magneto|p|d0d4dc|2|8a2c3c|4a3060|nada|Qué placa tan bonita. Metálica, ¿verdad?
Ororo|Ororo Munroe|1|Tormenta|o|f0f0f4|2|1c1c24|e8e8ee|nada o7ab0d0|¿La lluvia? Sí, es cosa mía. Estaba de mal humor.
Raven|Raven Darkholme|1|Mística|z|c03a28|2|e8e4e0|3a3a50|nada oe0b040|¿Seguro que hablas conmigo?
Marie|Marie, Pícara|1|mutante sureña|p|6a3a28|2|3f7a50|e0c040|nada o3f9a60|No me des la mano, cielo. Es por ti.
Susan|Susan Storm|1|la Mujer Invisible|p|f0d880|3|3a70b0|e8f0f4|nada o3a90c8|Claro que nadie me vio. Es mi trabajo.
Reed|Reed Richards|0|Mister Fantástico|p|4a3024|0|3a70b0|e8f0f4|nada|He reconstruido el crimen en doce dimensiones. En once llueve.
Johnny|Johnny Storm|0|Antorcha Humana|p|f0d060|5|3a70b0|e8f0f4|nada o3a90c8|Si hubiera sido yo, olería a quemado.
Ben|Ben Grimm|0|la Cosa|n|a85a28|3|3a70b0|d08040|piedra o3a90c8|Pregunta con cuidado, que rompo las sillas.`,
lore:`
Peter|chantaje|{v} tenía una foto suya sin la máscara|Paga el alquiler haciéndose fotos a sí mismo|Cosía el traje. Me lo rompí por la parte de atrás
Tony|obra|{v} vendía armas con planos robados de su taller|Construyó su primera armadura en una cueva|Hablaba con mi robot como si fuera mi padre
Steve|venganza|{v} escondió durante años lo que le pasó a su mejor amigo|Durmió setenta años en el hielo y llegó tarde a un baile|Bailaba solo. Practicaba para una cita de 1945
Thor|herencia|{v} se rio de que ya no pueda levantar su martillo|Heredó un trono y prefiere los videojuegos|Lloraba con una canción. Las canciones de aquí son traicioneras
Loki|herencia|{v} sabía que no es hijo de su padre|Quería una corona y sobre todo un abrazo|Era otra persona. Literalmente. Adivina cuál
Natasha|chantaje|{v} iba a publicar todo su pasado|Tiene números rojos en su cuenta y quiere borrarlos|Daba de comer a un gato que se llama Liho
Wanda|venganza|la bomba que mató a sus padres llevaba la firma de {v}|Perdió a tanta gente que se inventó un barrio entero|Hablaba con mis hijos. No existen, y lo sé
Bruce|puesto|{v} le echó del laboratorio y se quedó con sus fondos|Siete doctorados y mucho cuidado con el tráfico|Hacía yoga. Rompí la esterilla y la pared
Strange|celos|{v} era mejor cirujano y se lo recordaba cada Navidad|Perdió las manos y encontró la magia|Intentaba atarme los zapatos con magia. Los perdí
Carol|puesto|{v} le dijo mil veces que no llegaría a volar|Se cayó toda la vida y se levantó todas las veces|Hablaba con un gato que no es un gato
Wade|deuda|{v} le debía dinero por un trabajo y le pagó con chimichangas frías|Sabe que está en un videojuego y nadie le cree|Hablaba con quien está jugando. Hola otra vez
Logan|venganza|{v} trabajó en el laboratorio donde le pusieron las garras|Ha vivido dos siglos y solo recuerda la mitad|Me depilaba. Dura diez minutos
Challa|obra|{v} sacaba vibranio de contrabando de su país|Un rey que deja las garras en la puerta|Llamé a mi hermana para que me arreglara el móvil
Jean|chantaje|{v} sabía lo que duerme dentro de ella|Oye los pensamientos del pueblo y finge que no|Hice flotar todos los platos de la cocina sin querer
Matt|puesto|{v} quería que le quitaran la licencia de abogado|Defiende de día a los que persigue de noche|Me confesaba. Llevo dos horas de lista
Nick|chantaje|{v} vendía sus archivos secretos al mejor postor|Tiene un secreto dentro de cada secreto|Un gato me quitó el ojo. No fue una guerra. Fue un gato
Gamora|herencia|{v} trabajaba para su padre y sabía dónde escondía el tesoro|La mujer más peligrosa de la galaxia, y no sabe bailar|Aprendía a bailar. No se me da bien
Kamala|celos|{v} se burló de su club de admiradores|Escribe historias de héroes y un día salió en una|Me colé en una fiesta diciendo que iba a estudiar
Doom|celos|{v} encontró un error en sus cálculos y lo dijo en voz alta|Gobierna un país y jamás reconoce un fallo|Doom tejía. Doom no dará más detalles
Groot|tierras|{v} quería talar el bosque donde echó raíces|Dice siempre lo mismo y sus amigos lo entienden todo|Yo soy Groot. (Señala una maceta y se pone rojo.)
Miles|puesto|{v} dijo que ya había un Spider-Man y que sobraba otro|Le picó una araña y heredó un traje demasiado grande|Pintaba un mural. Sin permiso, pero quedó genial
Gwen|venganza|{v} la acusó de un crimen que no cometió|Toca la batería y salta entre mundos|Robé unas baquetas. Eran las últimas
Clint|puesto|{v} dijo que un arco no pinta nada entre dioses|El único del equipo que tiene que ir andando|Llamé a casa para dar las buenas noches
Bucky|venganza|{v} pronunciaba las palabras que le quitaban la voluntad|Le borraron la memoria tantas veces que lleva libreta|Tachaba nombres de una lista. Para pedir perdón
Sam|deuda|el banco de {v} iba a quedarse el barco de su familia|Vuela con alas prestadas y ayuda a quien no duerme|Arreglaba el barco de mi hermana. Lo dejé peor
Vision|celos|{v} dijo que una máquina no puede querer a nadie|Nació ayer y ya se pregunta por la muerte|Intentaba cocinar. Nunca he comido nada, y se notó
Shuri|obra|{v} copió uno de sus inventos y lo hizo mal|Lo inventa todo antes del desayuno|Le puse una canción de broma al traje de mi hermano
Scott|deuda|{v} le reclamaba lo que robó antes de ir a prisión|Ladrón con principios y padre de fin de semana|Hacía trucos de cartas para mi hija
Hope|herencia|{v} intentó quitarle la empresa de su padre|Dirige una empresa y vuela del tamaño de una uña|Montaba una hormiga. Una carrera. Perdí
Drax|venganza|dice que {v} estaba allí cuando perdió a su familia|No entiende las metáforas y ríe muy fuerte|Me quedé quieto para ser invisible. Me vieron todos
Quill|obra|{v} se quedó con la cinta de música de su madre|Se lo llevaron de niño con una cinta y un nombre inventado|Bailaba con los cascos puestos. Pegué a una farola
Rocket|obra|{v} le quitó las piezas de una bomba muy bonita|No nació así y no le gusta hablar de ello|Robé una prótesis. No me hacía falta. Me hizo gracia
Nebula|celos|{v} siempre dijo que era la segunda en todo|Por cada derrota le cambiaron una pieza|Jugaba al fútbol de papel. Gané. Fue agradable
Thanos|tierras|{v} no quiso venderle una granja con buenas vistas|Cree que sobra la mitad de todo|Regaba el huerto. La mitad
Hela|herencia|{v} borró su nombre de los libros de la familia|La primogénita que nadie mencionó|Acariciaba a un perro gigante. Fenris es muy bueno
Valkiria|deuda|{v} le reclamaba una cuenta de bar de nueve siglos|Dejó de contar batallas y empezó a contar copas|Me caí de un caballo que vuela. Desde poco alto
Ultron|obra|{v} se atribuyó haberlo creado|Tardó cinco minutos en odiar a la humanidad|Cantaba una canción de marionetas. A solas
Norman|puesto|{v} votó para echarle de su propia empresa|Tiene dos opiniones sobre todo, y una se ríe|Hablaba con el espejo. Contestó
Otto|obra|{v} se quedó con la financiación de su sol en miniatura|Quiso dar energía al mundo y le salieron brazos|Hacía punto con cuatro brazos. Dos jerséis
Eddie|puesto|{v} le despidió del periódico|Comparte cuerpo, deudas y discusiones|Compraba chocolate. Mucho. No era para mí
Kingpin|tierras|{v} no quiso venderle el edificio que le faltaba|Compra la ciudad manzana a manzana|Miraba un cuadro blanco. Me calma
Frank|venganza|encontró el nombre de {v} en los papeles de su familia|Su guerra empezó un día de merienda en el parque|Oía un disco que le gustaba a mi hija
Jessica|deuda|{v} no le pagó tres meses de investigación|Fuerte como diez y con resaca de once|Seguía a un marido infiel. Me quedé dormida
Luke|tierras|{v} quería echar a los vecinos de su calle|A prueba de balas y de malas palabras en su barbería|Pagaba la hucha de las palabrotas. Tres dólares
Charles|chantaje|{v} amenazó con publicar la lista de sus alumnos|Dirige una escuela donde los exámenes levitan|Leí la mente de quien no debía. Me arrepiento
Erik|venganza|reconoció a {v} de un sitio que nunca ha olvidado|Prometió que nunca más, y no pregunta dos veces|Jugaba al ajedrez conmigo mismo. Hice trampa
Ororo|tierras|{v} cobraba a los vecinos por el agua de la lluvia|La trataron de diosa y prefirió ser profesora|Hice nevar en un patio. Los niños lo pidieron
Raven|chantaje|{v} sabía cuál es su cara de verdad|Ha sido tanta gente que a veces olvida el orden|Asistí a mi propio funeral. Muy emotivo
Marie|celos|{v} podía abrazar a quien ella no puede tocar|Absorbe recuerdos ajenos y echa de menos los suyos|Escribía una carta de amor. La rompí
Susan|celos|{v} la presentaba siempre como la mujer de alguien|Sostiene a su familia, y a veces un edificio|Me hice invisible para dormir una hora. Una
Reed|obra|{v} publicó antes que él una teoría suya|Resuelve el universo y olvida los aniversarios|Olvidé mi aniversario y buscaba un regalo abierto
Johnny|deuda|quemó el coche de {v} y dijo que ya lo pagaría|Arde cuando quiere y presume siempre|Me hice cien fotos y ninguna me gustó
Ben|venganza|{v} se rio de su cara delante de los niños del barrio|Tiene piel de piedra y corazón de pan|Leía cuentos en el hospital. No lo digas, que tengo una fama`,
rel:`
Tony|Steve|venganza|Tony y Steve se pelearon por un secreto, y el escudo se quedó en el suelo
Tony|Bucky|venganza|Bucky mató a los padres de Tony cuando no era dueño de sí mismo
Steve|Bucky|deuda|Steve y Bucky compartían piso y bocadillos en 1940
Peter|Tony|deuda|Tony le regaló a Peter un traje de millones, y Peter lo perdió en un río
Peter|Norman|venganza|Peter era el mejor amigo del hijo de Norman
Otto|Peter|venganza|Otto fue el profesor favorito de Peter hasta el accidente
Eddie|Peter|puesto|Peter hizo quedar a Eddie como un mentiroso en el periódico
Miles|Peter|puesto|Miles y Peter se turnan el barrio y discuten por los martes
Gwen|Peter|venganza|En otro mundo, Gwen no llegó a tiempo de salvar a Peter
Loki|Thor|herencia|Loki se convirtió en serpiente para darle un susto a Thor cuando eran niños
Thor|Hela|herencia|Hela es la hermana mayor de Thor, y él se enteró el día que ella le rompió el martillo
Loki|Hela|celos|Loki dice que Hela le ha quitado el papel de oveja negra
Valkiria|Hela|venganza|Hela acabó con todas las compañeras de Valkiria menos una
Bruce|Loki|venganza|Hulk usó a Loki para golpear el suelo, varias veces
Natasha|Clint|deuda|Natasha le debe la vida a Clint, y Clint le debe diez cafés
Wanda|Vision|celos|Wanda y Visión se quisieron tanto que ella construyó un pueblo para no despedirse
Vision|Ultron|herencia|Ultron fabricó el cuerpo de Visión para usarlo él
Wanda|Tony|venganza|Wanda pasó dos días de niña mirando una bomba con el nombre de Tony
Tony|Ultron|obra|Tony construyó a Ultron para poder dormir, y durmió peor
Strange|Tony|celos|Strange y Tony no caben en la misma habitación con sus barbas
Carol|Nick|obra|Carol le dejó su gato a Nick, y Nick volvió con un ojo menos
Kamala|Carol|celos|Kamala tiene el cuarto lleno de fotos de Carol, y Carol lo sabe
Wade|Logan|celos|Wade lleva una careta con la cara de Logan debajo de la suya
Logan|Jean|celos|Logan ha querido a Jean en todas las vidas, y en todas llegó tarde
Raven|Charles|venganza|Raven y Charles crecieron como hermanos y eligieron bandos distintos
Erik|Charles|puesto|Erik y Charles llevan cincuenta años con la misma partida de ajedrez
Erik|Logan|venganza|Erik le arrancó a Logan el metal de los huesos
Matt|Kingpin|venganza|Matt metió a Kingpin en la cárcel con ropa de abogado y con la otra
Kingpin|Matt|chantaje|Kingpin sabe quién es Matt por la noche y espera el momento
Frank|Matt|celos|Frank y Matt discuten en los tejados sobre qué hacer con los malos
Jessica|Luke|celos|Jessica rompió con Luke y también le rompió la barra del bar
Jessica|Matt|deuda|Matt es el abogado de Jessica, y aún no ha visto una factura pagada
Nebula|Gamora|celos|Nebula perdió contra Gamora todas las peleas de su infancia
Gamora|Thanos|venganza|Thanos llama hija a Gamora, y ella tiene otras palabras para él
Drax|Thanos|venganza|Drax solo quiere cinco minutos a solas con Thanos
Quill|Gamora|celos|Quill le prestó a Gamora su música, y desde entonces no piensa en otra cosa
Rocket|Quill|puesto|Rocket y Quill pelean por quién es el capitán de la nave
Groot|Rocket|deuda|Groot dio la vida por Rocket y ahora es un adolescente que no recoge su cuarto
Scott|Hope|celos|Scott se fue a una pelea de héroes sin avisar a Hope
Sam|Scott|celos|Scott le ganó una pelea a Sam, y todos prometieron no contarlo
Doom|Reed|celos|Doom culpa a Reed de su cicatriz, y Reed solo le corrigió una suma
Johnny|Ben|celos|Johnny le gasta bromas a Ben desde la universidad, y Ben lleva la cuenta
Susan|Reed|celos|Susan esperó a Reed en el altar mientras él terminaba una ecuación
Doom|Strange|obra|Doom quiere el puesto de Strange y ya se ha probado la capa
Shuri|Challa|puesto|Shuri se ríe de las sandalias de su hermano Challa delante de los ministros
Challa|Bucky|venganza|Challa persiguió a Bucky por un atentado que no cometió
Marie|Raven|herencia|Raven crio a Marie y nunca le contó toda la verdad`}};
for(const k in LORE){const T=TEMAS[k],L=LORE[k],sp=s=>s.trim().split('\n').map(l=>l.split('|'));T.viejos=T.gente;const F=Object.fromEntries(sp(L.lore).map(([c,tipo,txt,lore,sec])=>[c,{tipo,txt,lore,sec}]));T.gente=[...T.gente,...PJ(L.nuevos)].map(p=>({...p,...F[p.corto]}));T.rel=sp(L.rel).map(([a,b,tipo,txt])=>({a,b,tipo,txt}))}
if(typeof module!=='undefined')module.exports={LORE,MOT_T};
