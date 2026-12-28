'use strict';
/* Pueblo de rodaje: reparto y edificios originales. Un plató donde nadie gritó nunca «corten».
   Mismo formato que cerezo.js. Trajes nuevos: gala, smoking, vaquero, espacio, vendas, chaqueta, robot, casaca, camisa.
   Tocados nuevos: cowboy, pluma, casco, lobo, tricornio, visera, turbante, vendas, antena, bombin, boina.
   Marcas nuevas: colmillos, mimo, labios, tirita */
const RODAJE={gente:`
Aurora|Aurora Vidal|1|diva del cine mudo|f4dccc|e8d8b0|0|3a3448|e8e4ec|gala|pluma|lunar|arr o5a7a98|(Se lleva la mano a la frente.) Perdone. Aún me cuesta usar la voz.
Basilio|Basilio Cripta|0|vampiro jubilado|dcd8e4|22202c|2|1c1a26|a02838|capa||colmillos|oc04038|Yo ya no muerdo. Tengo una dentadura postiza y una reputación.
Candela|Candela Rivas|1|vaquera de alquiler|d89c6c|8a4428|2|8a5a34|c83c30|vaquero|cowboy||o4a6a3a|El caballo es de cartón. La puntería, no.
Dorian|Dorian Faro|0|galán de escenas de lluvia|ecc4a0|3a2620|2|26263a|f0ece4|smoking|||o3a70a0|¿Mi lado bueno? Los dos. Pero empiece por el izquierdo.
Edna|Edna Robles|1|guionista|e0ac84|6a5a50|1|6a7a4a|e8d8b0|camisa|visera||gafas arr o5a4a30|Esta escena la escribí yo. Y no moría nadie hasta el tercer acto.
Fabián|Fabián Truco|0|maestro de efectos especiales|d8a47c|c8b8a8|0|c8d0d0|58a858|peto|||gafas b2 o3a7a5a|Si algo explota mientras hablamos, siga hablando. Es normal.
Gala|Gala Montes|1|directora|b87c54|1c1820|0|2c2c34|d8a030|chaqueta|boina||o4a3020|Repita la pregunta, pero con más miedo. Eso es. Acción.
Hugo|Hugo Lomas|0|sheriff de mentira|e0a880|a86838|1|8a7048|3a5a8a|vaquero|cowboy||b1 o4a6a8a|La estrella es de hojalata, pero el que la lleva también cansa.
Iris|Iris Bruma|1|vidente del plató|c08a60|2a1c28|2|5a3478|e0b048|kimono|turbante|labios|o8a5ab0|Sabía que vendría. Lo pone en el plan de rodaje.
Jacobo|Jacobo Nieto|0|proyeccionista|e8c0a0|5a4438|1|4a5a6a|c8a060|camisa|||gafas b1 o4a5a4a|Veo cada película doscientas veces. A la gente, solo una.
Kiko|Kiko Ventura|0|doble de acción|d09868|2c2420|4|b84830|2c3040|chaqueta||tirita|o5a4028|¿Caerme yo por esa ventana? ¿Con red o sin red?
Lola|Lola Relámpago|1|piloto de persecuciones|c88c60|b83428|3|d8a828|24242c|chaqueta|cinta||o3a6a4a|Hable rápido, que he dejado el motor en marcha.
Menkaura||0|momia de reparto|c8b088|c8b088|3|d8c8a0|3a8a90|vendas|vendas||o48c0b0|Cuatro mil años esperando mi papel. Un interrogatorio no me asusta.
Nuria|Nuria Sombra|1|cantante de cabaret|ecc8ac|1c1822|2|8a1c34|e8c070|gala||labios|o4a7a6a|Fuera llueve, dentro hay humo y yo no sé nada. ¿Le vale?
Octavio|Octavio Peral|0|productor|e0a488|8a8088|0|4a3448|d8b050|smoking|||b1 arr o4a4038|Sea breve: cada minuto suyo me cuesta doce extras.
Paca|Paca Tijeras|1|montadora|d8a078|b0a4a0|1|3a6a68|e8e0d0|peto|||gafas arr o4a5a5a|Yo corto lo que sobra. Lo digo por si se alarga.
Quino|Quino Platas|0|acomodador|c89068|3a2c28|1|a02c38|e0b850|casaca|bombin||b1 o4a3828|Fila siete, asiento cuatro. Desde ahí se ve muy bien quién miente.
Rufo|Rufo Colmillo|0|hombre lobo y peluquero|b88860|6a4a34|4|3a5a78|e8e4dc|camisa|lobo|colmillos|b3 od0a030|Con luna llena no doy citas. El resto del mes, corte y barba.
Stella|Stella Cosmos|1|astronauta de estudio|a87050|2a2028|3|e4e8ec|d86030|espacio|casco||o4a4a30|He pisado la luna tres veces. Está detrás del comedor.
Telmo|Telmo Ancla|0|capitán pirata sin mar|cc8c60|8a3820|5|28405a|c83c38|casaca|tricornio|parche|b3 o4a6a70|¡Alto ahí! Perdón, es la costumbre. Pase, pase.
Uli|Uli Siete|0|robot camarero|b0bcc8|788898|3|c8d0d8|d85838|robot|antena||o50d8e8|Bienvenido. Su café tiene cero gramos de veneno. Lo he medido.
Vera|Vera Carmín|1|maquilladora|f0c8b0|d8588a|0|f0e4e8|b83868|peto|flor|labios|o6a5a8a|Tiene ojeras. Se las quito mientras me interroga.
Wenceslao|Wenceslao Mudo|0|mimo charlatán|f4f0f0|1c1a20|1|f0ece8|1c1c24|camisa|boina|mimo|o3a3a48|¡Por fin alguien que pregunta! Llevo toda la semana encerrado en una caja que no existe.
Yago|Yago Cartón|0|extra profesional|e4b48c|7a5a40|2|6a6a72|9a8a70|camisa|||o5a5048|No me suena mi cara, ¿verdad? Salgo en todas. Al fondo.
Zoe|Zoe Tintero|1|pintora de decorados|e8bc94|3a9a90|3|4a4a80|f0b838|peto|boina||o4a7ab0|Cuidado con esa puerta: la pinté yo. Ya van tres narices rotas.`,
lore:`
Aurora|celos|dejó de recibir cartas de admiradores el día que llegó {v}|Fue la mujer más famosa del mundo hasta que las películas hablaron|Ensayaba decir «hola». Llevo treinta años con esa frase
Basilio|chantaje|dormía de noche como cualquiera, y {v} tenía fotos|Asustó a tres generaciones y ahora toma sopa de ajo por salud|Tomaba el sol. Con sombrilla. No se lo diga a mi agente
Candela|herencia|iba a heredar el rancho de decorado, y {v} cambió los papeles|Doma caballos que no existen y gana a gente que sí|Me caí de un caballo de cartón. Del balancín, vamos
Dorian|celos|no soportó que el último beso de la película fuera para {v}|Ha besado a cuarenta personas bajo la lluvia y siempre se resfría|Me hice una foto con mi propio cartel. Bueno, once
Edna|obra|leyó su guion con el nombre de {v} en la portada|Mata a alguien en cada página y llora si pisa un caracol|Buscaba un final. Llevo nueve años buscándolo
Fabián|obra|inventó un monstruo que {v} presentó como suyo|Fabrica tormentas en una caja y se asusta con los globos|Probaba sangre falsa. Sabe a fresa. Me bebí un litro
Gala|puesto|supo que {v} iba a terminar la película en su lugar|Lleva seis años rodando la misma escena, y ya casi está|Grité «corten» en sueños y paré el tráfico
Hugo|venganza|pasó una noche en su propia celda por una broma de {v}|Detiene a los malos a las doce y ficha a las seis|Practicaba girar la pistola. Se me cayó en el pie
Iris|herencia|vio en las cartas que la casa sería suya, y {v} la vendió antes|Acierta siempre el pasado y casi nunca el futuro|Miraba la predicción del tiempo. En el periódico
Jacobo|puesto|iba a ser sustituido por una máquina que compró {v}|Ha visto todos los finales y no cuenta ninguno|Me dormí y proyecté el rollo al revés. Aplaudieron
Kiko|celos|se rompe los huesos, y los aplausos son para {v}|Se ha caído de todos los tejados del pueblo, y a propósito|Bajaba las escaleras. Agarrado a la barandilla. Qué vergüenza
Lola|deuda|estrelló el coche de {v}, que no estaba asegurado|No ha usado un freno en su vida, y se nota|Me sacaba el carné de conducir. Suspendí por lenta
Menkaura|herencia|reclamaba una tumba con vistas que {v} convirtió en almacén|Fue príncipe, momia y ahora figurante con frase|Me enganché en una puerta y me deshice hasta la rodilla
Nuria|chantaje|cantaba con la voz de otra persona, y {v} guardaba el disco|Todas sus canciones hablan de alguien que se fue sin pagar|Tarareaba una canción alegre. Me hundiría la carrera
Octavio|deuda|pidió a {v} el dinero de cinco películas y rodó media|Ha perdido tres fortunas, y ninguna era suya|Contaba monedas del teléfono público. Es para la próxima
Paca|obra|montó una obra maestra que {v} firmó sin verla|Con unas tijeras puede salvar una película o hundir a un actor|Cortaba mis escenas favoritas para llevármelas a casa
Quino|deuda|coló gratis a medio pueblo, y {v} quería cobrárselo|Conoce a la gente por cómo mastica las palomitas|Me comí las palomitas del suelo. Eran de la primera fila
Rufo|chantaje|perdía pelo a puñados, y {v} amenazaba con contarlo|Aúlla los martes y hace unas permanentes estupendas|Me depilaba. ¿Usted sabe lo que cuesta eso?
Stella|venganza|se quedó dos días encerrada en un cohete por culpa de {v}|Sabe pilotar cualquier nave que cuelgue de un cable|Miraba las estrellas de verdad. Son más pequeñas
Telmo|tierras|ancló su barco en un estanque que {v} pensaba vaciar|Capitán de medio barco, porque la otra mitad no salía en plano|Me mareé. En el estanque. Con el barco atornillado
Uli|puesto|iba a ser desmontado, porque {v} prefería una cafetera|Sirve café a noventa grados y consejos a cuarenta|Aprendía a reírme. Asusté a dos clientes
Vera|venganza|perdió su salón por una crema caducada de {v}|Quita veinte años en una hora y los devuelve si no pagan|Me maquillé de otra persona y nadie me echó de menos
Wenceslao|venganza|lleva años sin que {v} le devuelva una pared invisible|De día no dice nada y de noche no hay quien le calle|Discutí con una pared. No estaba ahí, pero tenía razón
Yago|tierras|vivía en un decorado que {v} mandó desmontar|Ha salido en trescientas películas y su madre no le encuentra en ninguna|Ensayaba cruzar una calle. Es más difícil de lo que parece
Zoe|tierras|tenía el taller en una nave que {v} quería para aparcar|Pinta horizontes tan buenos que la gente se da contra ellos|Entré por una puerta pintada por mí. Me dolió el orgullo`,
rel:`
Aurora|Nuria|celos|Aurora perdió su público el año en que Nuria empezó a cantar
Aurora|Dorian|venganza|Dorian pisó el vestido de Aurora en un estreno, y se oyó hasta en el cine mudo
Basilio|Rufo|deuda|Basilio debe a Rufo treinta cortes de pelo, y no puede comprobar en el espejo si valían la pena
Basilio|Fabián|venganza|Fabián le puso a Basilio un ataúd con muelles, y salió por el techo
Candela|Hugo|celos|Candela dispara mejor que Hugo, y él dice que es por el viento del ventilador
Candela|Lola|puesto|Lola y Candela compiten por la misma persecución, una a caballo y otra en coche
Dorian|Kiko|chantaje|Kiko hace todas las escenas peligrosas de Dorian, incluida la de subir escaleras
Edna|Gala|obra|Gala cambió el final de Edna, y ahora se casa el asesino
Edna|Paca|venganza|Paca cortó la mejor frase de Edna porque «se hacía larga»
Fabián|Vera|celos|Vera y Fabián llevan años discutiendo quién hace mejores cicatrices
Gala|Octavio|deuda|Octavio le prometió a Gala un ejército y le mandó cuatro señores y un espejo
Gala|Yago|puesto|Yago lleva saliendo mal colocado en las tomas de Gala desde el primer día
Hugo|Telmo|tierras|Hugo quiere poner un desierto justo donde Telmo tiene su mar
Hugo|Quino|venganza|Quino echó a Hugo de la sala por hacer ruido con las espuelas
Iris|Menkaura|chantaje|Iris invocó a un espíritu y apareció Menkaura en pijama
Iris|Basilio|celos|Iris le predijo a Basilio una larga vida, y él lo tomó como un insulto
Jacobo|Paca|celos|Jacobo guarda los trozos que Paca corta, y dice que ahí está lo bueno
Jacobo|Quino|puesto|Quino y Jacobo no se hablan desde que se fundió la bombilla del estreno
Kiko|Lola|deuda|Lola atropelló a Kiko once veces, y solo tres estaban en el guion
Lola|Uli|venganza|Uli multó a Lola por aparcar dentro de la cafetería
Menkaura|Vera|deuda|Vera gasta en Menkaura cuarenta rollos de vendas al mes, y nadie los paga
Menkaura|Rufo|obra|Rufo usó las vendas de Menkaura para secar toallas
Nuria|Dorian|celos|Dorian besó a Nuria en una película y se equivocó de nombre en la entrevista
Nuria|Octavio|chantaje|Octavio tiene un contrato de Nuria que dura hasta que ella cumpla cien años
Octavio|Fabián|deuda|Fabián hundió un barco de verdad de Octavio porque «quedaba más real»
Quino|Wenceslao|venganza|Wenceslao ocupa dos asientos en la sala de Quino, uno para él y otro para su pared
Stella|Zoe|obra|Zoe pintó la luna de Stella con una errata, y nadie la ha borrado
Stella|Uli|celos|Uli echa de menos a Stella cuando rueda en el espacio, que está a diez metros
Telmo|Zoe|venganza|Zoe pintó un horizonte tan bueno que Telmo chocó contra él
Telmo|Candela|celos|Telmo y Candela se batieron en duelo, con espada contra lazo, y ganó el lazo
Uli|Octavio|puesto|Octavio quiso cambiar a Uli por una máquina de chicles
Vera|Aurora|chantaje|Vera sabe la edad de Aurora, y es la única que la ha escrito
Wenceslao|Aurora|celos|Wenceslao y Aurora se quieren desde hace años, pero ninguno lo ha dicho en voz alta
Yago|Dorian|celos|Yago tapó a Dorian en el plano más caro de su carrera
Zoe|Yago|obra|Zoe pintó a Yago en una pared y a la pared le dieron más papeles`};
montaReparto('rodaje',RODAJE,{...TEMAS.cine,n:'Rodaje',es:'Cine',pueblos:['Villa Claqueta','Puerto Bobina','Última Toma'],rot:['TRENES','CAFÉ','EFECTOS','CAPILLA','ESTUDIO','FILMOTECA','DECORADO','MUELLE'],
 cielo:['#0c1220','#14243c','#28405c','#6a4a68','#d08058'],lejos:['#2c3450','#1a2036'],
 sitios:[['la estación de cartón piedra','la claqueta de hierro'],['la cafetería del rodaje','el cuchillo del pan',['Barra','Mesa del reparto','Barriles']],['el taller de efectos','el frasco de humo verde',['Mostrador','Estantería de frascos','Mesa de inventos']],['la capilla del terror','el candelabro de atrezo'],['el despacho de producción','el abrecartas dorado',['Escritorio','Archivador','Retrato de la diva']],['la filmoteca','la cinta de celuloide'],['el cementerio de decorado','el maquillaje envenenado'],['el muelle de rodaje','el cable del foco']],
 pared:[['#6a4a38','#7c5844','#4a3830'],['#2f6a70','#3a7c80','#3c3a48'],['#4a5468','#586478','#3c4048'],['#3a2c44','#483654','#33283a'],['#6a5230','#7c623c','#4a3428'],['#5a2434','#6c2e40','#3c2028'],['#1c1830','#382848','#2c2c34'],['#1c1830','#382848','#5b4438']]});
/* Edificios: media ciudad es fachada, y se ven los puntales */
{const punt=(x,h)=>{for(const g of[-1,1]){Ln(x+g*72,SUE-2,x+g*58,SUE-h,'#6a4c30',3);R(x+g*72-5,SUE-5,11,5,'#8a7a60')}},foco=(x,y,g=1)=>{Ln(x-7,SUE-1,x,y,'#20202c',2);Ln(x+7,SUE-1,x,y,'#20202c',2);R(x,y,2,SUE-y,'#20202c');R(x-7,y-9,15,11,'#30303e');R(x+(g>0?8:-10),y-10,3,13,'#fff0b0');luces.push([x+g*12,y-4,34,'#f6d890',.8])},bomb=(x0,x1,y)=>{for(let i=x0;i<=x1;i+=6)R(i,y,2,2,(i/6|0)&1?'#fff4c0':'#f0a840')};
TEMAS.rodaje.edi=[
 (x,q)=>{punt(x,86);R(x-62,SUE-88,124,88,'#a87848');for(let j=0;j<88;j+=6)R(x-62,SUE-88+j,124,1,'#7c5432');R(x-68,SUE-94,136,8,'#8a5a38');R(x-40,SUE-116,80,24,'#a87848');R(x-44,SUE-120,88,5,'#8a5a38');El(x,SUE-104,9,9,'#3a2820');El(x,SUE-104,7,7,'#f6e6b4');R(x,SUE-109,1,5,'#241d33');R(x,SUE-104,4,1,'#241d33');for(const i of[-54,-30,18,42])vent(x+i,SUE-78,12,18,i!==18,'#5a3a26');R(x-74,SUE-50,148,5,'#6a4430');for(const i of[-70,-24,20,66])R(x+i,SUE-46,4,46,'#6a4430');vent(x-54,SUE-36,20,22,1,'#5a3a26');vent(x+34,SUE-36,20,22,1,'#5a3a26');puerta(x,'#5a3424');R(x+76,SUE-20,15,20,'#8a6a40');R(x+76,SUE-12,15,1,'#5a4028')},
 (x,q)=>{R(x-68,SUE-62,136,62,'#b8c4cc');for(let i=0;i<4;i++)R(x-68,SUE-14+i*3,136,1,'#7a8894');El(x-66,SUE-32,8,30,'#b8c4cc');El(x+66,SUE-32,8,30,'#98a4b0');R(x-74,SUE-66,148,7,'#d84848');R(x-74,SUE-60,148,2,'#8a2830');for(const i of[-58,-36,18,40]){vent(x+i,SUE-50,19,26,1,'#40586a');R(x+i+2,SUE-28,15,4,'#d84848')}neon('ABIERTO',x,SUE-78,'#58e0e8');R(x+38,SUE-112,3,46,'#40404e');El(x+39,SUE-116,16,10,'#f0ece4');R(x+27,SUE-116,24,7,'#c84848');El(x+56,SUE-114,5,5,'#f0ece4');El(x+56,SUE-114,2,2,'#28405c');for(let i=0;i<3;i++)R(x+32+i*6,SUE-132-(i&1)*3,1,7,'#d8dce8');luces.push([x+39,SUE-114,34,'#f08870',.7]);puerta(x,'#2c5a64',1)},
 (x,q)=>{plano(x-14,104,70,'#5a6878',q);for(let j=0;j<22;j++){const a=55*Math.sqrt(1-((22-j)/23)**2);R(x-14-a,SUE-92+j,a*2,1,j%5===4?'#3a4452':'#728294')}for(let i=0;i<13;i++)R(x-66+i*8,SUE-52,8,6,i&1?'#e8c040':'#24242c');for(const s of[-56,-32,12])vent(x+s-6,SUE-40,18,18,1,'#2c3440');/* cohete de contrachapado */for(let j=0;j<112;j++){const a=j<34?15*Math.sqrt(j/34):15;R(x+58-a,SUE-124+j,a*2,1,j>38&&j<48?'#d86030':'#e4e4e0');R(x+58+a*.4,SUE-124+j,a*.6,1,j>38&&j<48?'#a04020':'#b0b0b8')}El(x+58,SUE-66,7,7,'#40404e');El(x+58,SUE-66,5,5,'#8af0d8');for(const g of[-1,1])for(let j=0;j<26;j++)R(g>0?x+72:x+44-j*.5,SUE-34+j,j*.5+1,1,'#d86030');R(x+48,SUE-12,20,12,'#40404e');luces.push([x+58,SUE-66,30,'#50d8b0',.7],[x+58,SUE-4,30,'#f0903c',.8]);R(x-50,SUE-108,3,18,'#40404e');for(let i=0;i<3;i++)El(x-48+i*5,SUE-114-i*7,5+i,4+i,'#6ab070');puerta(x-14,'#38424e')},
 (x,q)=>{gotico(x+4,104,76,'#4a4058',q,5);muro(x-40,38,122,'#584c68',q);Tr(x-40,SUE-172,46,50,'#2a2238');R(x-41,SUE-184,2,14,'#c8a050');for(const i of[-6,14,34])vent(x+i,SUE-66,9,28,1,'#201828');vent(x-46,SUE-106,12,26,1,'#201828');El(x+22,SUE-96,15,15,'#241c30');El(x+22,SUE-96,12,12,'#b04058');for(let i=0;i<8;i++)El(x+22+Math.cos(i*.785)*8,SUE-96+Math.sin(i*.785)*8,3,3,i&1?'#e0b850':'#7a5ab0');luces.push([x+22,SUE-96,32,'#b04058',.6]);/* luna colgada de un hilo */R(x+74,SUE-208,1,44,'#8a88a0');El(x+74,SUE-152,14,14,'#f0e8c0');El(x+78,SUE-150,3,3,'#d0c498');El(x+69,SUE-157,2,2,'#d0c498');luces.push([x+74,SUE-152,36,'#e8e0a8',.6]);puerta(x+4,'#3a2030',1)},
 (x,q)=>{plano(x,144,78,'#b89868',q);plano(x,92,118,'#c8a878',q);plano(x,44,150,'#d8b888',q);for(let i=0;i<5;i++)R(x-18+i*8,SUE-148,3,66,'#a08050');win(x,SUE-108,SUE-56,8,14,[-38,38],q,'#5a4028',.8);win(x,SUE-66,SUE-50,12,14,[-60,60],q,'#5a4028',.8);El(x,SUE-164,13,11,'#e2b94f');El(x,SUE-164,8,7,'#8a6a28');R(x-1,SUE-186,3,14,'#e2b94f');for(const g of[-1,1]){R(x+g*60-5,SUE-94,11,11,'#30303e');for(let j=0;j<60;j++){c.globalAlpha=.16*(1-j/60);R(x+g*(60+j*.35)-3-j*.2,SUE-94-j,6+j*.4,1,'#fff0b0')}c.globalAlpha=1}R(x-30,SUE-52,60,6,'#8a2c38');bomb(x-28,x+26,SUE-47);puerta(x,'#6a4028',1)},
 (x,q)=>{muro(x,132,102,'#6a2c40',q);R(x-70,SUE-110,140,9,'#d8b060');for(const i of[-60,-44,38,54]){R(x+i,SUE-100,6,54,'#d8b060');R(x+i+4,SUE-100,2,54,'#a07c38')}R(x-32,SUE-98,64,40,'#201820');R(x-30,SUE-96,60,36,'#f0e8d0');El(x,SUE-78,15,15,'#30283a');for(let i=0;i<5;i++)El(x+Math.cos(i*1.256)*9,SUE-78+Math.sin(i*1.256)*9,4,4,'#f0e8d0');El(x,SUE-78,2,2,'#f0e8d0');luces.push([x,SUE-78,50,'#f0d8a0',.7]);R(x-56,SUE-56,112,15,'#e8e0d0');R(x-56,SUE-56,112,2,'#c83840');R(x-56,SUE-43,112,2,'#c83840');bomb(x-54,x+52,SUE-59);bomb(x-54,x+52,SUE-40);for(const s of[-52,26]){R(x+s,SUE-34,26,30,'#d8b060');R(x+s+2,SUE-32,22,26,s<0?'#28486a':'#8a3048');El(x+s+13,SUE-22,5,6,'#f0d0b0');R(x+s+6,SUE-15,14,8,s<0?'#d86030':'#201820')}puerta(x,'#4a1c28',1)},
 (x,q)=>{EDI[6](x,q);R(x-74,SUE-24,12,24,'#8a6a48');Ln(x-68,SUE-4,x-56,SUE-22,'#6a4c30',2);foco(x+84,SUE-54,-1)},
 (x,q)=>{agua(x-90,270,['#1c3c58','#2c6478','#1a3448'],'#78c0c8');tablas(x,'#7a5a40');/* medio barco, sujeto con puntales */for(let j=0;j<34;j++)R(x-92+j*.8,SUE-42+j,92-j*.8,1,j<4?'#d8b060':j%7===6?'#5a3424':'#8a5434');R(x-92,SUE-48,3,8,'#d8b060');for(const i of[-76,-56,-36,-16]){El(x+i,SUE-26,4,4,'#d8b060');El(x+i,SUE-26,3,3,'#241c24')}R(x-46,SUE-128,4,88,'#5a3a28');for(let j=0;j<50;j++){const a=26+Math.sin(j/50*3.1)*6;R(x-44-a,SUE-118+j,a+(j%3?0:0)+a*.8,1,(j/10|0)&1?'#e8dcc4':'#c83c38')}Ln(x-2,SUE-42,x+14,SUE-4,'#6a4c30',3);Ln(x-2,SUE-24,x+8,SUE-4,'#6a4c30',3);farT(x,'#d8b060','#40586a',()=>Tr(x+34,SUE-158,28,12,'#8a2c38'));R(x+26,SUE-38,17,30,'#30283a');puerta(x-6,'#5a3a30')}]}
if(typeof module!=='undefined')module.exports={RODAJE};
