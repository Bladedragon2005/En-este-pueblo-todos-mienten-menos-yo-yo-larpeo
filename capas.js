'use strict';
/* Ciudad de las capas: reparto y edificios originales. Gente con poderes pequeños y problemas normales.
   Mismo formato que cerezo.js. Trajes nuevos: heroe:emblema (rayo, estrella, gota, ojo, llama, luna, espiral, diana, reloj, iman, sol, doble) y bata.
   Tocados nuevos: antifaz, embozo, yelmo, lentes, coral, hojas, llamas, prensa */
const CAPAS={gente:`
Amparo|Amparo Voltio|1|heroína eléctrica|e8b894|f0d860|0|2c4a8c|f0c838|heroe:rayo|antifaz||o3a70a8|No me dé la mano. Lo digo por usted.
Bruno|Bruno Baldosa|0|portero superfuerte|b07850|2a2024|3|7a5a48|d8a858|peto|||b3 o4a3428|Pase, pase. La puerta la arranqué ayer sin querer.
Casilda|Casilda Bruma|1|mujer invisible a ratos|f0dce0|b8c0d8|2|8a98b8|e8ecf4|heroe:luna|embozo||o7a88b0|¿Me ve? ¡Me ve! Perdone, es que casi nunca pasa.
Damián|Damián Eco|0|villano retirado|dcb090|9a98a4|2|4a2c5a|58a868|smoking||cicatriz|b2 arr o5a8a5a|Hace años le habría soltado un discurso. Ahora doy clases de cerámica.
Elvira|Elvira Imán|1|heroína magnética|d8a47c|7a2c34|3|b83848|c8ccd8|heroe:iman|yelmo||o5a5a68|Guarde el reloj. Y las llaves. Y el empaste, si puede.
Félix|Félix Minuto|0|relojero del tiempo|e8c09c|6a4a34|1|3a6a68|e0b850|camisa|lentes||b1 o4a6a5a|Puedo parar el tiempo un minuto. Lo uso para aparcar.
Greta|Greta Plomo|1|modista de capas|e0b090|a8a0ac|1|5a4a68|d84868|peto|||gafas arr o5a4a58|Esa gabardina suya pide a gritos una capa. Corta, eso sí.
Horacio|Horacio Grande|0|gigante vergonzoso|d8986c|5a3424|4|c86838|3a4a78|heroe:sol|||o4a5a38|Si me pongo colorado, crezco. Pregunte cosas fáciles, que el techo es bajo.
Irene|Irene Tinta|1|tatuadora de criaturas|c89070|28202c|3|28303c|50b8a8|chaqueta||pintura|o3a8a80|No toque el dragón del brazo. Está dormido.
Julián|Julián Mañana|0|adivino de cinco segundos|ecc8a8|3a3040|2|5a4a90|e8d070|heroe:ojo|antifaz||o7a60b0|De nada. Ah, perdón: ahora iba usted a darme las gracias.
Karim|Karim Cometa|0|volador con vértigo|b88058|241c20|5|2c7a98|f08840|heroe:estrella|lentes||b2 o4a3424|Vuelo a un palmo del suelo. Es más seguro y se saluda mejor.
Lucía|Lucía Faro|1|heroína luminosa|f8dcb8|f0b058|2|f0ece0|f0b838|heroe:sol|||o8a6a28|Cierre un poco los ojos. Cuando me pongo nerviosa, brillo.
Mateo|Mateo Raíz|0|jardinero vegetal|98b878|4a7a3c|2|7a5a3c|88b050|peto|hojas||o5a7a28|Hablo con las plantas. El problema es que ellas también contestan.
Nieves|Nieves Trueno|1|bibliotecaria de voz sísmica|e4b898|d8dce8|1|3a5a78|c8d8e8|camisa|||gafas arr o4a6a88|(En un susurro.) Si levanto la voz, se caen tres edificios.
Olga|Olga Rescate|1|capitana de la Liga de Barrio|a86c48|2c2028|0|a83038|f0ece4|heroe:estrella|antifaz||o4a3428|Salvé la ciudad el lunes. El martes me pusieron una multa.
Próspero|Próspero Caos|0|científico casi loco|ecd0b4|e8e8ec|4|e4e8ec|70c850|bata|lentes||b1 o50a858|¡Todo salió según mis cálculos! Mis cálculos estaban mal.
Quique|Quique Rebote|0|repartidor saltarín|d8a078|c84830|1|e8a030|2c3a5a|chaqueta|yelmo|tirita|o4a7a4a|Entrego en diez minutos. Aterrizo en once.
Rita|Rita Portada|1|reportera de sucesos|e8bc98|8a3c28|3|8a7050|d8483c|camisa|prensa|lunar|o4a6a3a|Aquí las preguntas las hago yo. Pero venga, le presto una.
Samuel|Samuel Sombra|0|vigilante nocturno|dcac88|1c1a24|1|24262f|6a78a8|heroe:luna|embozo||o6a78a0|Soy la noche. ¿Le importa dejar la luz encendida?
Tadeo|Tadeo Tuerca|0|inventor de ayudantes|c88c64|4a4048|0|4a5a68|e87838|peto|lentes||b2 gafas o4a4a40|Hice un robot para que me ayudara. Ahora me ha contratado él.
Úrsula|Úrsula Abismo|1|reina de las profundidades|88b8c8|2c6a78|2|1c4a60|f08870|gala|coral||oe0b050|En mi reino nadie me hace esperar. Tampoco hay sillas, es verdad.
Valentina|Valentina Dardo|1|arquera sin puntería|e0a884|6a3c28|1|3a6a40|e0b048|heroe:diana|antifaz||o4a7a38|Yo le doy a todo. Lo que pasa es que apunto a otra cosa.
Wilma|Wilma Doble|1|mujer que se duplica|f0c8a8|e07848|0|d85888|58b8c8|heroe:doble|cinta||o3a8a90|Yo estaba en casa. Y la otra también, si le ha dicho lo mismo.
Yeray|Yeray Volcán|0|bombero ardiente|c87850|e85828|4|3a2c34|f07030|heroe:llama|llamas||od86820|Apago fuegos. La mitad los empiezo yo, pero sin mala intención.
Zacarías|Zacarías Cero|0|inspector de poderes|e4c4a8|7a7880|0|6a6a72|a8b0b8|smoking|||gafas arr o5a5a60|Yo no tengo poderes. Tengo formularios, que dan más miedo.`,
lore:`
Amparo|deuda|debía a {v} la factura de luz de un barrio entero|Lanza rayos y no se fía de los enchufes|Cargaba los móviles de los vecinos a escondidas. Por propina
Bruno|venganza|cargó con la culpa de un puente que rompió {v}|Levanta camiones y no consigue abrir un bote de pepinillos|Pedí ayuda para abrir un bote. A una niña de siete años
Casilda|celos|salvó un tren entero, y en la foto solo salía {v}|Desaparece cuando se pone triste, y nadie se da cuenta|Me colé en mi propia fiesta sorpresa. No había nadie
Damián|chantaje|guardaba un rayo destructor en el trastero, y {v} lo encontró|Amenazó al mundo doce veces y ahora riega geranios|Practicaba mi risa malvada. Se echa de menos
Elvira|obra|inventó la moneda voladora que {v} patentó|Atrae todo el metal y a casi nadie más|Se me pegó un coche. Lo devolví al amanecer
Félix|herencia|esperaba el reloj de su abuelo, que {v} se llevó a una subasta|Ha vivido tres años más que los demás, de minuto en minuto|Paré el tiempo para comerme un pastel ajeno. Dos veces
Greta|obra|vio en un escaparate su mejor capa con la firma de {v}|Viste a héroes y a villanos, y a todos les cobra igual|Me probé todas las capas y corrí por el taller haciendo «fiu»
Horacio|tierras|no cabía en su casa, y {v} le negó el permiso para el piso de arriba|Mide uno setenta, salvo cuando alguien le echa un piropo|Me tropecé y aplasté una fuente. He puesto una más pequeña
Irene|venganza|perdió su mejor tatuaje: {v} abrió la ventana y salió volando|Dibuja criaturas en la piel, y algunas piden cenar|Buscaba a un gato tatuado. Se había ido con otra persona
Julián|puesto|vio venir que {v} iba a despedirle, con cinco segundos de ventaja|Sabe lo que va a pasar, pero nunca le da tiempo a explicarlo|Jugaba a piedra, papel o tijera por dinero
Karim|celos|quedó por detrás de {v} en la carrera anual, que era volando|Cruza la ciudad por el aire, muy abajo y muy despacio|Me quedé enganchado en un tendedero. Con calcetines de otro
Lucía|deuda|fundió el alumbrado del puerto, y {v} le mandó la cuenta|Ilumina una calle entera y duerme con antifaz|Leía bajo las sábanas. Con mi propia luz. Se nota desde fuera
Mateo|tierras|cuidaba un solar lleno de flores que {v} iba a asfaltar|Es mitad helecho por parte de madre|Me regaba. Es íntimo. Cambie de pregunta
Nieves|venganza|se quedó sin biblioteca el día en que {v} la hizo gritar|Lleva veinte años sin levantar la voz, por el bien de todos|Cantaba bajo el agua. Los peces aún me saludan mareados
Olga|puesto|iba a perder el mando de la Liga en favor de {v}|Dirige a siete héroes y a ninguno le funciona el despertador|Lavaba la capa. Se me quedó rosa. Tengo otra de repuesto
Próspero|deuda|gastó el dinero de {v} en una máquina que hace tostadas cuadradas|Ha destruido su laboratorio once veces, nueve por la merienda|Me transformé en monstruo. Un ratito. Fregué y me fui
Quique|celos|entrega el doble, y la propina es siempre para {v}|Rebota por los tejados y nunca derrama la sopa|Derramé la sopa. No me mire así
Rita|chantaje|sabía quién se esconde bajo cada antifaz, y {v} la tenía grabada|Ha descubierto noventa identidades secretas y ha perdido noventa bolígrafos|Rebuscaba en la basura de un héroe. Recicla fatal
Samuel|chantaje|dormía con una lamparita, y {v} amenazó con publicarlo|Vigila la ciudad desde las azoteas, siempre cerca de una farola|Se fundió la farola y llamé a mi madre
Tadeo|obra|construyó el robot con el que {v} ganó una medalla|Tiene doce ayudantes mecánicos y ninguno le hace caso|Perdí al ajedrez contra la tostadora. Otra vez
Úrsula|herencia|iba a recuperar un tesoro hundido que {v} ya había vendido|Gobierna el fondo del mar y se marea en los barcos|Comía palitos de merluza. Si se entera mi pueblo, me destrona
Valentina|puesto|supo que {v} quería cambiarla por un arquero con gafas|Nunca acierta en la diana, pero siempre salva a alguien|Le di a una veleta. Apuntaba a la luna
Wilma|herencia|no cobró su parte, porque {v} dijo que ya se la había dado a la otra|Son dos y discuten sobre quién es la copia|Jugaba al dominó conmigo. Las dos hacíamos trampa
Yeray|venganza|perdió la medalla de bombero por un fuego que provocó {v}|Apaga incendios con las manos y luego hay que apagarle a él|Hacía palomitas en la mano. Me pasé de punto
Zacarías|tierras|quería cerrar la azotea donde {v} aterrizaba sin permiso|Ha puesto más multas que nadie y sueña con volar|Me puse una capa. Cinco minutos. Que no conste en acta`,
rel:`
Amparo|Lucía|celos|Lucía y Amparo compiten por alumbrar la verbena, y siempre saltan los plomos
Amparo|Elvira|venganza|Elvira se quedó pegada a Amparo durante un apagón, y fueron tres días
Bruno|Horacio|tierras|Horacio rompió con la cabeza el portal que cuida Bruno
Bruno|Quique|deuda|Quique le debe a Bruno nueve ventanas y un felpudo
Casilda|Samuel|celos|Casilda acompaña a Samuel todas las noches, y él cree que patrulla solo
Damián|Olga|venganza|Olga metió a Damián en la cárcel seis veces, y él le manda jarrones
Damián|Próspero|obra|Próspero le copió a Damián el rayo destructor y lo usa para fundir queso
Elvira|Tadeo|deuda|Elvira pasó por el taller de Tadeo y se llevó pegados cuatro robots
Félix|Julián|chantaje|Félix y Julián hicieron trampas en la lotería, y ganaron un jamón
Félix|Zacarías|venganza|Zacarías multó a Félix por parar el tiempo en zona azul
Greta|Karim|deuda|Karim ha roto diecisiete capas de Greta contra la misma antena
Greta|Úrsula|celos|Úrsula dijo que la capa de Greta le hacía aletas
Horacio|Wilma|celos|Wilma le dio dos besos a Horacio, y hubo que evacuar la plaza
Irene|Mateo|obra|Irene tatuó una rosa a Mateo, y a él le brotó de verdad
Irene|Samuel|chantaje|Samuel lleva un tatuaje de Irene que ronronea en mitad de las persecuciones
Julián|Valentina|celos|Julián se agacha cinco segundos antes de que Valentina dispare
Karim|Quique|puesto|Quique y Karim se disputan el reparto aéreo de churros
Lucía|Samuel|venganza|Lucía saludó a Samuel en plena vigilancia y le vio toda la ciudad
Mateo|Yeray|venganza|Yeray estornudó en el jardín de Mateo, y hubo que plantarlo otra vez
Mateo|Greta|obra|Greta hizo una capa con hojas de Mateo sin decirle que eran suyas
Nieves|Rita|chantaje|Rita grabó a Nieves roncando, y la cinta agrietó la redacción
Nieves|Irene|celos|Nieves guarda el libro que Irene dibujó, y los personajes se escapan de noche
Olga|Valentina|puesto|Valentina quiere mandar en la Liga de Olga, y vota tres veces en cada elección
Olga|Zacarías|deuda|Zacarías le reclama a Olga once años de tasas por salvar el mundo
Próspero|Tadeo|celos|Próspero y Tadeo se pelean por el premio al inventor del año, que está vacante
Próspero|Yeray|deuda|Yeray cobra a Próspero por incendio, y ya le hace descuento
Quique|Úrsula|venganza|Quique entregó un pedido a Úrsula en el fondo del mar, y llegó mojado
Rita|Damián|chantaje|Rita encontró los planos malvados de Damián, y eran de una pérgola
Rita|Casilda|obra|Rita publicó una entrevista con Casilda, y salió la silla vacía
Samuel|Bruno|deuda|Samuel entra siempre por la ventana, y a Bruno le toca cambiar el cristal
Tadeo|Félix|obra|Félix usó una pieza única de Tadeo para arreglar un cuco
Úrsula|Yeray|celos|Úrsula y Yeray bailaron una vez, y el salón se llenó de vapor
Valentina|Bruno|venganza|Valentina apuntó a un ladrón y le dio al sombrero de Bruno
Wilma|Lucía|deuda|Wilma pidió dinero a Lucía dos veces, y dice que fue la otra
Yeray|Karim|celos|Yeray subió a rescatar a Karim de un árbol, y era un arbusto
Zacarías|Horacio|tierras|Zacarías le cobra a Horacio por metros, y Horacio se pone colorado`};
montaReparto('capas',CAPAS,{...TEMAS.marvel,n:'Capas',es:'Marvel',pueblos:['Ciudad Antifaz','Puerto Capa','Villa Relámpago'],rot:['METRO','CHURROS','INVENTOS','MUSEO','LA LIGA','DIARIO','PANTEÓN','PUERTO'],
 cielo:['#0a1430','#14305a','#245a80','#4a90a0','#e0b878'],lejos:['#24507a','#17345a'],farol:'#ffd070',
 sitios:[['la estación de metro','la tapa de alcantarilla'],['la churrería','el cuchillo de los churros',['Barra','Mesa del rincón','Barriles de aceite']],['el taller de inventos','el suero fluorescente',['Mostrador','Estantería de frascos','Mesa de inventos']],['el museo del primer héroe','la estatuilla de bronce',['Vitrina central','Traje original','Urna de donativos']],['la sede de la Liga','el abrecartas con forma de rayo',['Escritorio','Archivador','Retrato del equipo']],['la hemeroteca del diario','la cinta de teletipo'],['el panteón de los héroes','el refresco radiactivo'],['el puerto','el cable de la grúa']],
 pared:[['#3c5468','#486478','#38404c'],['#b87840','#c88a50','#5a3c30'],['#3c6470','#487480','#38444c'],['#5a4a6a','#685878','#40384a'],['#28508a','#34609c','#343c54'],['#6a5a48','#7a6a54','#443c38'],['#1c1830','#382848','#2c3444'],['#1c1830','#382848','#4a4a54']]});
/* Edificios */
{const col=(x,h,k)=>{for(const g of[-1,1]){R(x+g*62-4,SUE-h,8,h,k);R(x+g*62+1,SUE-h,3,h,mx(k,'#000020',.35))}},
 estr=(x,y,r,k)=>{for(let j=-r;j<=r;j++)for(let i=-r;i<=r;i++){const a=Math.atan2(j,i)+1.571,d=Math.hypot(i,j),m=Math.abs(((a/1.2566%1)+1)%1-.5)*2;if(d<r*(.42+.58*m**1.6))R(x+i,y+j,1,1,i>j*.4?mx(k,'#000020',.18):k)}};
TEMAS.capas.edi=[
 (x,q)=>{col(x,92,'#4a5a70');R(x-88,SUE-96,176,9,'#5a6c84');for(let i=0;i<22;i++)R(x-86+i*8,SUE-90,3,3,'#34404f');/* tren elevado */R(x-84,SUE-128,168,31,'#d85040');R(x-84,SUE-128,168,4,'#f08868');R(x-84,SUE-104,168,3,'#f0e8d8');for(let i=0;i<7;i++){R(x-78+i*23,SUE-121,16,13,'#1c2434');R(x-77+i*23,SUE-120,14,11,VEN)}R(x-84,SUE-97,168,2,'#1c2030');luces.push([x-40,SUE-114,50,VE2,.6],[x+40,SUE-114,50,VE2,.6]);R(x-36,SUE-56,72,56,'#40505f');R(x-40,SUE-61,80,7,'#58b0c8');for(const s of[-28,16])vent(x+s,SUE-40,12,20,1,'#1c2430');puerta(x,'#24303c');for(const s of[-48,42]){R(x+s,SUE-30,4,30,'#20303c');El(x+s+2,SUE-34,6,6,'#58d0e8');luces.push([x+s+2,SUE-34,24,'#58d0e8',.7])}},
 (x,q)=>{plano(x,122,96,'#c07a4c',q);win(x,SUE-88,SUE-70,14,16,[-44,-15,15,44],q,'#4a2c28',.7);for(let i=0;i<16;i++){R(x-64+i*8,SUE-58,8,11,i&1?'#f4ead8':'#3a88a0');El(x-60+i*8,SUE-47,4,3,i&1?'#f4ead8':'#3a88a0')}vent(x-54,SUE-38,36,24,1,'#4a2c28');vent(x+18,SUE-38,36,24,1,'#4a2c28');/* cucurucho de churros */for(let i=0;i<5;i++)Ln(x-10+i*5,SUE-122,x-17+i*8,SUE-150+Math.abs(i-2)*4,i&1?'#e8b060':'#c88838',5);for(let j=0;j<26;j++)R(x-15+j*.55,SUE-126+j,30-j*1.1,1,(j/5|0)&1?'#f4ead8':'#d84848');luces.push([x,SUE-130,40,'#f0b050',.7]);puerta(x,'#5a3024')},
 (x,q)=>{muro(x,130,70,'#58788a',q);for(let j=0;j<46;j++){const a=60*Math.sqrt(1-((46-j)/47)**2);R(x-a,SUE-116+j,a*2,1,j%9===8?'#2c4858':'#88b8c0');R(x+a*.4,SUE-116+j,a*.6,1,j%9===8?'#203644':'#5c8c9c')}R(x-4,SUE-112,9,34,'#1c2c38');Ln(x,SUE-104,x+34,SUE-150,'#c8d0d8',7);Ln(x+30,SUE-144,x+37,SUE-154,'#e8a040',9);win(x,SUE-58,SUE-48,16,16,[-48,-26,26,48],q,'#24343e',1,'#c8ffb0','#68c868');R(x-65,SUE-70,130,4,'#e8a040');for(let i=0;i<3;i++){const y=SUE-6-i*11;R(x+70+(i&1)*3,y-5,13,11,['#8a6a48','#b85848','#58788a'][i])}luces.push([x,SUE-46,60,'#68c868',.5]);puerta(x,'#2c4450')},
 (x,q)=>{muro(x,140,78,'#988ca0',q);R(x-76,SUE-84,152,7,'#b8acc0');for(const i of[-62,-40,30,52]){R(x+i,SUE-77,10,73,'#b8acc0');R(x+i+7,SUE-77,3,73,'#746a80')}for(let i=0;i<3;i++)R(x-76-i*3,SUE-4+i,152+i*6,2,'#b8acc0');win(x,SUE-66,SUE-60,18,26,[-22,22],q,'#403848',1);/* estatua del primer héroe */const g='#c89848',d='#8a6430';R(x-16,SUE-96,32,12,'#746a80');R(x-7,SUE-122,6,26,g);R(x+2,SUE-122,6,26,d);R(x-9,SUE-146,18,25,g);R(x+3,SUE-146,6,25,d);El(x,SUE-153,6,7,g);R(x+2,SUE-157,4,8,d);Ln(x+7,SUE-142,x+22,SUE-168,g,5);El(x+23,SUE-170,4,4,g);Ln(x-8,SUE-142,x-15,SUE-130,g,5);Ln(x-15,SUE-130,x-8,SUE-124,g,4);for(let j=0;j<42;j++)R(x-10-j*.42,SUE-146+j,3+j*.35,1,j%6===5?'#8a2c30':'#b84040');luces.push([x,SUE-140,56,'#e8b858',.7]);puerta(x,'#4a3a50',1)},
 (x,q)=>{plano(x-46,52,104,'#3a5a90',q);plano(x+46,52,104,'#34507e',q);win(x-46,SUE-94,SUE-40,10,12,[-15,0,15],q,'#1c2c4c',.6);win(x+46,SUE-94,SUE-40,10,12,[-15,0,15],q,'#1c2c4c',.6);plano(x,58,158,'#4a74ac',q);win(x,SUE-116,SUE-62,12,12,[-17,0,17],q,'#1c2c4c',.8,'#c8f0ff','#78b8e0');El(x,SUE-138,17,17,'#1c2c4c');estr(x,SUE-138,14,'#f0c040');luces.push([x,SUE-138,50,'#f0c040',.9]);R(x-1,SUE-190,3,28,'#a8b8d0');R(x-9,SUE-184,19,2,'#a8b8d0');El(x,SUE-192,2,2,'#ff5848');puerta(x,'#24406a')},
 (x,q)=>{plano(x,138,108,'#a08468',q);win(x,SUE-98,SUE-62,13,14,[-54,-32,32,54],q,'#40302a',.75);R(x-22,SUE-102,44,46,'#30283a');for(let i=0;i<5;i++)R(x-19,SUE-98+i*8,38-(i%2)*9,3,'#e8dcc4');/* rotativa con el periódico saliendo */R(x-62,SUE-140,124,28,'#403040');R(x-62,SUE-140,124,3,'#705868');letrG('D',x-44,SUE-136,'#f0d890');letrG('I',x-28,SUE-136,'#f0d890');letrG('A',x-12,SUE-136,'#f0d890');letrG('R',x+4,SUE-136,'#f0d890');letrG('I',x+20,SUE-136,'#f0d890');letrG('O',x+34,SUE-136,'#f0d890');luces.push([x,SUE-126,66,'#e8b050',.8]);for(const s of[-52,22])vent(x+s,SUE-36,30,22,1,'#40302a');for(let i=0;i<4;i++)R(x+72+(i&1)*2,SUE-5-i*5,20,5,i&1?'#e8dcc4':'#c8b8a0');puerta(x,'#4a342c')},
 (x,q)=>{EDI[6](x,q);/* capas colgadas como ofrenda */for(const[a,k]of[[-66,'#c84048'],[-32,'#3a78b8'],[52,'#e0a838']]){R(x+a,SUE-32,10,3,k);for(let j=0;j<18;j++)R(x+a-j*.15,SUE-29+j,10+j*.3,1,j%5===4?mx(k,'#000020',.3):k)}},
 (x,q)=>{agua(x-90,270,['#12304a','#1c5870','#10384a'],'#68c8d0');tablas(x,'#5a5a64');/* grúa */R(x+30,SUE-150,10,142,'#e0a030');for(let j=0;j<12;j++)Ln(x+31,SUE-148+j*12,x+38,SUE-138+j*12,'#8a5a20');R(x-66,SUE-154,140,7,'#e0a030');for(let i=0;i<11;i++)Ln(x-64+i*12,SUE-148,x-56+i*12,SUE-154,'#8a5a20');R(x+60,SUE-150,14,14,'#5a5a64');R(x-50,SUE-147,1,62,'#c8c8d0');R(x-62,SUE-86,25,15,'#c84840');R(x-62,SUE-86,25,2,'#f08870');for(let i=0;i<5;i++)R(x-59+i*5,SUE-83,1,11,'#8a2c30');R(x+24,SUE-146,20,16,'#40485a');R(x+27,SUE-143,14,9,VEN);luces.push([x+34,SUE-138,40,VE2,.8]);/* submarino */El(x-66,SUE-14,30,10,'#e0b840');El(x-66,SUE-10,30,6,'#a87c28');R(x-74,SUE-32,14,12,'#e0b840');R(x-69,SUE-40,3,10,'#a87c28');R(x-69,SUE-41,8,3,'#a87c28');for(const i of[-82,-68,-54]){El(x+i,SUE-15,4,4,'#40485a');El(x+i,SUE-15,3,3,'#a8f0f0')}R(x+23,SUE-38,24,30,'#40485a');puerta(x-6,'#34404a')}]}
if(typeof module!=='undefined')module.exports={CAPAS};
