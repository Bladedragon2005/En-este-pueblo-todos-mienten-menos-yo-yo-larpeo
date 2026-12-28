'use strict';
/* Modo historia: cinco casos seguidos. En los cuatro primeros atrapas a quien lo hizo, pero alguien que se hace
   llamar Nadie se lo había preparado todo y se escapa dejando un rastro. En el quinto, Nadie es una de las seis
   personas sospechosas, y sus rasgos coinciden con los rastros. {p} = pueblo, {v} = víctima, {x} = culpable */
const CAPS=[
 {t:'La primera mentira',tema:'',
  intro:'Un telegrama sin firma te ha traído a {p}: «Habrá un crimen. Venga». Has llegado tarde por una noche.',
  tarj:'Le esperaba. Empiece por lo fácil.',
  voz:'Una niña te da un recado y sale corriendo: «De parte de Nadie, que va usted muy bien».',
  fin:'«No se me ocurrió solo», dice {x}. «Me escribieron la hora, el escondite y hasta la mentira.» ¿Quién? «Nadie.» Crees que se burla de ti, hasta que alguien con sombrero echa a correr al fondo de la plaza.'},
 {t:'Nadie es un nombre',tema:'anime',
  intro:'Otro telegrama, otro pueblo. Este sí viene firmado, y la firma lo cambia todo: «Nadie». No era una burla. Era un nombre.',
  tarj:'Ya sabe cómo me llamo. No le servirá de mucho: pregunte quién ha sido y todos dirán la verdad.',
  voz:'Alguien te observa desde el otro lado de la calle. Cuando cruzas, solo queda su voz: «No soy yo quien los mata. Yo solo les escribo la coartada».',
  fin:'«Nadie me dijo que saldría bien», murmura {x}. Esta vez lo entiendes a la primera. Corres hacia el andén, pero el sombrero ya se pierde entre la gente.'},
 {t:'La función',tema:'cine',
  intro:'En {p} hay un asiento reservado a tu nombre. Sobre la butaca, un programa: «Crimen en un acto. Texto de Nadie. Reparto: el pueblo entero».',
  tarj:'Mire qué bien actúan. Cada cual se cree que la idea fue suya.',
  voz:'Suena un teléfono en la calle y contestas. «¿Le gusta mi obra? La gente ya traía el odio de casa. Yo solo reparto los papeles.»',
  fin:'{x} te enseña un cuaderno con todas sus frases escritas de antemano. Hasta la confesión. Al levantar la vista, hay alguien aplaudiendo despacio en la última fila. Luego se apaga la luz.'},
 {t:'La trampa',tema:'marvel',
  intro:'Esta vez el telegrama lo has mandado tú, con la firma de Nadie, para que saliera de su escondite. Ha venido. Y {v} lo ha pagado.',
  tarj:'Bonita trampa. La muerte de {v} es la respuesta a su carta.',
  voz:'Una voz a tu espalda: «Me gusta usted. Los demás mienten para salvarse. Usted miente para atraparme». Te giras y no hay nadie. O sí.',
  fin:'{x} se ríe. «¿Una trampa? Nadie la vio venir.» En el suelo de la plaza hay un billete de tren y un trozo de carta. Nadie tiene prisa: el último crimen lo hará con sus propias manos.'},
 {t:'Nadie',tema:'multi',
  intro:'Final del trayecto. En {p} no te espera ningún telegrama, porque esta vez Nadie no ha escrito el crimen para otra persona: lo ha cometido. Duerme aquí con otro nombre y es una de las seis personas de siempre. Compara sus rasgos con tu Expediente.',
  tarj:'Se acabaron las cartas. Si me mira a los ojos, ¿sabrá quién soy?',
  voz:'Encuentras tu propio telegrama clavado en una puerta. Debajo pone: «Hoy hemos hablado. Me ha parecido usted muy amable».',
  fin:'«¿Por qué?», preguntas. {x} sonríe por primera vez en toda la noche. «Porque todo el mundo miente. Yo solo les escribía el guion.» El tren sale a su hora. Cuando te pregunten quién lo hizo, podrás decir la verdad: fue Nadie.'}];
/* Un caso válido para el capítulo: nadie que muriera o fuera detenido antes puede volver a salir */
function buscaCap(k,q,fuera,vale=()=>true){for(let i=0;i<4000;i++){const s=1+q.i(99999);ponTema(CAPS[k].tema,false,s);const c=creaCaso(s);if([...c.gente,c.victima].every(x=>!fuera.has(x.nombre))&&vale(c))return c}throw Error('sin capítulo')}
const rasgosDe=c=>{const x=c.gente[c.culpable];return{zurdo:x.zurdo,pie:x.pie,olor:x.olor,motivo:x.motivo}},quienesFuera=c=>[c.victima.nombre,c.gente[c.culpable].nombre];
/* Primero el final, porque los rastros salen de quien resulte ser Nadie */
function planHistoria(n){const q=rng(n+4242),f=buscaCap(4,q,new Set()),reparto=new Set([...f.gente,f.victima].map(x=>x.nombre)),sem=[],pue=[],fuera=[];
 for(let k=0;k<4;k++){const c=buscaCap(k,q,new Set(fuera),c=>!quienesFuera(c).some(x=>reparto.has(x)));sem.push(c.semilla);pue.push(c.pueblo);fuera.push(...quienesFuera(c))}
 return{n,cap:0,sem:[...sem,f.semilla],pue:[...pue,f.pueblo],fuera,ras:rasgosDe(f),res:[],int:0}}
/* Otro caso para repetir un capítulo. En el final, Nadie cambia de cara, pero no de mano, pie ni olor */
function otroCap(H){const k=H.cap,q=rng(H.n+777*(++H.int)+k);let c;
 if(k===4){c=buscaCap(4,q,new Set(H.fuera),c=>{const r=rasgosDe(c);return c.semilla!==H.sem[4]&&r.zurdo===H.ras.zurdo&&r.pie===H.ras.pie&&r.olor===H.ras.olor});H.ras=rasgosDe(c)}
 else{ponTema('multi',false,H.sem[4]);const f=creaCaso(H.sem[4]),rep=new Set([...f.gente,f.victima].map(x=>x.nombre));c=buscaCap(k,q,new Set(H.fuera),c=>c.semilla!==H.sem[k]&&!quienesFuera(c).some(x=>rep.has(x)));H.fuera.push(...quienesFuera(c))}
 H.sem[k]=c.semilla;H.pue[k]=c.pueblo;H.res.length=k;return H}
/* Lo que Nadie deja atrás al final de cada capítulo */
const RASTRO=[r=>['Una mano',`Escribe y se agarra con la ${r.zurdo?'izquierda':'derecha'}`],r=>['Una huella',`Pie ${PIES[r.pie]}`],r=>['Un olor',`Huele a ${OLORES[r.olor]}`],r=>['Un trozo de carta',MOT_T[r.motivo].f]];
if(typeof module!=='undefined')module.exports={CAPS,planHistoria,otroCap,rasgosDe,RASTRO};
