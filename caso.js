'use strict';
/* Generador de casos. Todo sale de un número. Reglas que se cumplen siempre:
   1) las pruebas físicas no mienten; 2) cada cual solo miente sobre dónde estuvo, nunca sobre a quién vio;
   3) hay una sola persona culpable y todo inocente tiene coartada comprobable a la hora del crimen. */
const HORAS=['20:00','21:00','22:00','23:00','00:00'];
if(typeof require==='function'&&typeof TEMAS==='undefined'){Object.assign(globalThis,require('./temas.js'));Object.assign(globalThis,require('./lore.js'));Object.assign(globalThis,require('./cerezo.js'));require('./rodaje.js');require('./capas.js');require('./multi.js');require('./cruce.js')}
let TEMA=null,VIEJO=false;const BASE=[
 {id:'estacion',n:'la estación',oficio:['jefe de estación','jefa de estación'],arma:{n:'la llave inglesa',t:'golpe'},m:['Taquilla','Banco de espera','Caja de herramientas'],reg:'El libro de la cantina apunta un café a las {h}, firmado por {p}.'},
 {id:'taberna',n:'la taberna',oficio:['tabernero','tabernera'],arma:{n:'el cuchillo de trinchar',t:'corte'},m:['Barra','Mesa del rincón','Barriles'],reg:'La pizarra de deudas dice: «{p}, dos vinos, {h}».'},
 {id:'botica',n:'la botica',oficio:['boticario','boticaria'],arma:{n:'el frasco de láudano',t:'veneno'},m:['Mostrador','Estantería de frascos','Rebotica'],reg:'El cuaderno de recetas tiene una entrega a las {h}, recogida por {p}.'},
 {id:'iglesia',n:'la iglesia',oficio:['sacristán','sacristana'],arma:{n:'el candelabro de bronce',t:'golpe'},m:['Altar','Confesionario','Cepillo de las velas'],reg:'En el cuaderno de limosnas pone: «{h}, una vela, {p}».'},
 {id:'ayuntamiento',n:'el ayuntamiento',oficio:['alcalde','alcaldesa'],arma:{n:'el abrecartas de plata',t:'corte'},m:['Escritorio','Archivador','Retrato del fundador'],reg:'El registro de visitas recoge la firma de {p} a las {h}.'},
 {id:'biblioteca',n:'la biblioteca',oficio:['bibliotecario','bibliotecaria'],arma:{n:'el cordón de la cortina',t:'asfixia'},m:['Mesa de lectura','Fichero','Estantería alta'],reg:'Una ficha de préstamo lleva el sello de las {h} y el nombre de {p}.'},
 {id:'cementerio',n:'el cementerio',oficio:['enterrador','enterradora'],arma:{n:'el bote de matarratas',t:'veneno'},m:['Caseta','Panteón','Tumba reciente'],reg:'El candado de la verja guarda un registro: {p} pidió la llave a las {h}.'},
 {id:'muelle',n:'el muelle',oficio:['farero','farera'],arma:{n:'la cuerda de amarre',t:'asfixia'},m:['Barca','Redes','Puerta del faro'],reg:'El cuaderno de mareas anota: «{h}, {p} pregunta por el tiempo».'}];
let SITIOS=BASE;
/* Cambia los nombres, no la estructura: las parejas de armas del mismo tipo se conservan */
function ponTema(k,viejo=false,sem=0){VIEJO=viejo;/* viejo: partidas guardadas antes de que hubiera historias */TEMA=TEMAS[k]||null;/* el multiverso toma prestado el pueblo de otra temática */if(TEMA?.mezcla){const o=TEMAS[TEMA.mezcla[sem%3]];TEMA={...o,...TEMA,es:o.es||o.n}}SITIOS=TEMA?BASE.map((b,i)=>{const[n,a,m]=TEMA.sitios[i];return{...b,n,arma:{n:a,t:b.arma.t},m:m||b.m}}):BASE}
const en=i=>'en '+SITIOS[i].n,a_=i=>('a '+SITIOS[i].n).replace('a el ','al '),de=i=>('de '+SITIOS[i].n).replace('de el ','del ');
const HERIDA={golpe:'Un solo golpe en la nuca, con algo pesado y de metal.',corte:'Una herida limpia y estrecha: una hoja afilada.',veneno:'Ni una marca. Los labios azulados y olor amargo en la copa: veneno.',asfixia:'Marcas finas alrededor del cuello: algo largo y trenzado.'};
const MOTIVOS={
 deuda:{n:'Una deuda',f:'«…y si el viernes no tengo hasta la última moneda, embargaré…»',c:'{p} debía a {v} más dinero del que gana en tres años',r:'{v} iba a cobrarse la deuda quitándole todo'},
 herencia:{n:'Una herencia',f:'«…he cambiado el testamento. No verás ni una cucharilla…»',c:'{p} es familia lejana de {v} y salía en su testamento',r:'{v} acababa de borrar su nombre del testamento'},
 chantaje:{n:'Un chantaje',f:'«…otro sobre el lunes, o todo el pueblo verá las fotografías…»',c:'{p} dejaba cada lunes un sobre bajo la puerta de {v}',r:'{v} llevaba meses cobrándole por callar'},
 celos:{n:'Los celos',f:'«…deja de esperarme bajo la ventana. Quiero a otra persona…»',c:'{p} bebía los vientos por {v}, y no le correspondía',r:'{v} le había roto el corazón por última vez'},
 venganza:{n:'Una vieja venganza',f:'«…lo del incendio fue hace veinte años. Olvídalo…»',c:'{p} perdió su casa en un incendio, y siempre culpó a {v}',r:'{v} provocó el incendio que le dejó sin nada'},
 puesto:{n:'Perder su puesto',f:'«…mañana firmo tu destitución. Recoge tus cosas…»',c:'{v} quería que echaran a {p} de su trabajo',r:'{v} iba a conseguir que perdiera su trabajo'},
 obra:{n:'Una obra robada',f:'«…nadie creerá que esas páginas las escribiste tú…»',c:'dicen que el libro famoso de {v} lo escribió en realidad {p}',r:'{v} se hizo famoso con el libro que le robó'},
 tierras:{n:'Unas tierras',f:'«…las lindes son las que dice mi plano, no el tuyo…»',c:'{p} pleiteaba con {v} por el prado del río',r:'{v} había falsificado el plano para quedarse el prado'}};
const SECRETOS=['Esperaba a alguien con quien no debería verme, y no apareció','Jugaba a las cartas por dinero, y solo, para practicar trampas','Escondía una caja de tabaco de contrabando','Escribía las cartas anónimas que recibe medio pueblo. Son poemas, no amenazas','Fui a beber donde nadie me viera. Prometí dejarlo','Daba de comer a los gatos que prohibí en público','Buscaba el tesoro del que hablaba mi abuelo. Ríase','Ensayaba un discurso para marcharme de este pueblo','Lloraba. ¿Contento? Hay días en que hace falta'];
const NOM=[['Rosa','Elvira','Carmen','Inés','Matilde','Petra','Úrsula','Leonor'],['Bruno','Tomás','Fermín','Jacinto','Gaspar','Nicolás','Horacio','Sebastián']],APE=['Marín','Olmedo','Vidal','Cuervo','Salas','Quiroga','Ferrer','Luna','Bravo','Peñalver','Robles','Zamora'];
const VICTIMAS=[['el notario','la notaria'],['el doctor','la doctora'],['el prestamista','la prestamista'],['el periodista','la periodista'],['el anticuario','la anticuaria'],['el escritor','la escritora']];
const PUEBLOS=['Valdeniebla','Puerto Cendal','Aguasnegras','Robledal del Mar','Santa Bruma','Villasombra'];
const PIES=['pequeño (37)','mediano (41)','grande (45)'],OLORES=['tabaco de pipa','lavanda','aceite de máquina','incienso','menta'];
const TEMPER=['Contesta deprisa, demasiado deprisa.','No aparta la vista de la puerta.','Sonríe sin que venga a cuento.','Habla bajo, como si alguien escuchara.','Cruza los brazos antes de empezar.','Parece llevar días sin dormir.'];
const rng=s=>{let a=(s>>>0)*2654435761>>>0;const f=()=>{a=a+0x6D2B79F5|0;let t=Math.imul(a^a>>>15,1|a);t=t+Math.imul(t^t>>>7,61|t)^t;return((t^t>>>14)>>>0)/4294967296};f.i=n=>Math.floor(f()*n);f.e=l=>l[f.i(l.length)];f.m=l=>{l=[...l];for(let i=l.length;i-->1;){const j=f.i(i+1);[l[i],l[j]]=[l[j],l[i]]}return l};return f};
const rell=(s,o)=>s.replace(/\{(\w)\}/g,(_,k)=>o[k]);

function creaCaso(semilla){for(let k=0;k<400;k++){const c=intento(semilla,k);if(c&&!revisa(c).length)return c}throw Error('sin caso '+semilla)}
/* Siete personajes con iniciales distintas; el último es la víctima */
function reparto(n){const l=[],u=new Set();for(const p of rng(n+9).m(TEMA.viejos)){if(u.has(p.corto[0]))continue;u.add(p.corto[0]);l.push(p);if(l.length===7)break}return l}
/* Reparto con historia: primero la víctima; después, gente con iniciales y motivos distintos, buscando que se conozcan */
function elenco(n){const q=rng(n+17),v=q.e(TEMA.gente),l=[],ini=new Set([v.corto[0]]),tip=new Set(),pool=q.m(TEMA.gente);
 while(l.length<6){const ex=l.length<3&&TEMA.cruces?TEMA.cruces:TEMA.rel,con=(a,b)=>ex.some(r=>r.a===a&&r.b===b||r.a===b&&r.b===a),op=pool.filter(p=>!ini.has(p.corto[0])).map(p=>{const r=TEMA.rel.find(r=>r.a===p.corto&&r.b===v.corto);return{...p,tipo:r?r.tipo:p.tipo,mrel:r||null,mtxt:r?r.txt:p.nombre+(/^(\{v\}|el |la |él |su |en su )/.test(p.txt)?' tiene cuentas pendientes: ':' ')+rell(p.txt,{v:v.corto})}}).filter(p=>!tip.has(p.tipo));if(!op.length)return null;
  const a=l.length<2?op.filter(p=>p.mrel):op.filter(p=>l.some(x=>con(x.corto,p.corto))),p=a.length&&q()<.7?q.e(a):q.e(op);l.push(p);ini.add(p.corto[0]);tip.add(p.tipo)}
 return[...q.m(l),v]}
const mots=()=>TEMA&&!VIEJO?MOT_T:MOTIVOS;
/* Lo que se cuenta de alguien: su posible motivo */
const chisme=(C,x)=>{const t=x.mtxt||rell(MOTIVOS[x.motivo].c,{p:x.nombre,v:C.victima.corto});return t[0].toUpperCase()+t.slice(1)+'.'};
/* Vínculos entre sospechosos de este caso */
const vinculos=(C,x)=>TEMA&&!VIEJO?TEMA.rel.filter(r=>(r.a===x.corto||r.b===x.corto)&&C.gente.some(y=>y.i!==x.i&&(y.corto===r.a||y.corto===r.b))):[];
function intento(semilla,k){
  const q=rng(semilla*1000+k),C={semilla,pueblo:q.e(TEMA?TEMA.pueblos:PUEBLOS)},ape=q.m(APE),noms=[q.m(NOM[0]),q.m(NOM[1])],nombre=g=>noms[g?0:1].pop()+' '+ape.pop();
  const el_=TEMA?(VIEJO?reparto:elenco)(semilla*1000+k):null;if(TEMA&&!el_)return null;const vg=q.i(2),vic=C.victima=el_?{...el_[6],oficio:el_[6].of,cara:1}:{g:vg,nombre:nombre(vg),oficio:q.e(VICTIMAS)[vg]};vic.corto??=vic.nombre.split(' ')[0];
  const casas=q.m([0,1,2,3,4,5,6,7]).slice(0,6),mot=q.m(Object.keys(MOTIVOS)),sec=q.m(SECRETOS),tem=q.m(TEMPER);
  const G=C.gente=casas.map((casa,i)=>{const g=q.i(2),n=nombre(g);return{i,g,nombre:n,corto:n.split(' ')[0],casa,oficio:SITIOS[casa].oficio[g?1:0],motivo:mot[i],secreto:sec[i],temple:tem[i],zurdo:q()<.4,pie:q.i(3),olor:q.i(5),cara:q.i(1e9),ruta:[],dice:[],...(el_?{nombre:el_[i].nombre,corto:el_[i].corto,g:el_[i].g,oficio:el_[i].of,temple:el_[i].sal,look:el_[i].look,...(VIEJO?{}:{motivo:el_[i].tipo,mtxt:el_[i].mtxt,mrel:el_[i].mrel,secreto:el_[i].sec,lore:el_[i].lore,org:el_[i].org,cor0:el_[i].cor0})}:{})}});
  const cu=C.culpable=q.i(6),T=C.hora=1+q.i(3),[P,O,Hd]=q.m([0,1,2,3,4,5,6,7]);C.lugar=P;C.arma=O;C.escondite=Hd;
  const ino=q.m([0,1,2,3,4,5].filter(i=>i!==cu)),pat=q.e([[2,2,1],[3,1,1],[2,1,1,1]]),libres=q.m([0,1,2,3,4,5,6,7].filter(p=>p!==P));
  /* hora del crimen */
  G[cu].ruta[T]=P;const grupos=[];let z=0;for(const n of pat){const p=libres.pop(),g=ino.slice(z,z+=n);grupos.push({p,g});for(const i of g)G[i].ruta[T]=p}
  /* las demás horas */
  for(let s=0;s<5;s++){if(s===T)continue;const ab=q.m([0,1,2,3,4,5,6,7].filter(p=>s<T||p!==P)).slice(0,4);for(const x of G)x.ruta[s]=q.e(ab)}
  G[cu].ruta[T-1]=O;G[cu].ruta[T+1]=Hd;
  vic.ruta=[];for(let s=0;s<T;s++)vic.ruta[s]=G[q.e(ino)].ruta[s];if(vic.ruta[T-1]===O)return null;vic.ruta[T]=P;
  /* mentiras */
  for(const x of G)x.dice=[...x.ruta];const llenos=grupos.filter(g=>g.g.length>1),solos=grupos.filter(g=>g.g.length===1);
  G[cu].dice[T]=q.e(llenos).p;const menten=solos.filter((_,i)=>i===0||q()<.45);for(const g of menten){const x=G[g.g[0]];x.dice[T]=q.e(llenos).p;x.miente=T}
  const vio=C.vio=(i,s)=>{const x=G[i];if(x.dice[s]!==x.ruta[s])return null;const l=G.filter(y=>y.i!==i&&y.ruta[s]===x.ruta[s]).map(y=>y.i);if(vic.ruta[s]===x.ruta[s])l.push('v');return l};
  /* pruebas */
  const B=C.pruebas=[],pon=(sitio,tipo,titulo,texto,ex={})=>B.push({id:'p'+B.length,sitio,tipo,titulo,texto,...ex});
  pon(P,'herida','La herida',HERIDA[SITIOS[O].arma.t],{h:0});
  pon(P,'hora','La hora',rell(q.e(['El reloj de bolsillo se rompió en la caída. Las agujas marcan las {h}.','La vela se encendió a las 20:00 y pierde una marca por hora. Se apagó con {n} de menos.','Hay un telegrama sin abrir. El cartero lo entregó en mano a las {a}, y nadie contestó cuando volvió a las {d}.']),{h:HORAS[T],n:T===1?'una marca':T+' marcas',a:HORAS[T].replace(':00',':05'),d:HORAS[T].replace(':00',':50')}),{h:0});
  const cx=G[cu],igual=[x=>x.zurdo===cx.zurdo,x=>x.pie===cx.pie,x=>x.olor===cx.olor],par=q.e([[0,1],[0,2],[1,2]]),TX=[['Mano',`El ataque vino por la ${cx.zurdo?'izquierda':'derecha'}: fue una persona ${cx.zurdo?'zurda':'diestra'}.`],['Una huella',`Una pisada de barro que no es de la víctima: pie ${PIES[cx.pie]}.`],['Un olor',`En la tela queda un olor ajeno: ${OLORES[cx.olor]}.`]];
  C.rasgos=par;C.encajan=G.filter(x=>par.every(r=>igual[r](x))).map(x=>x.i);
  par.forEach((r,i)=>pon(P,'rasgo',TX[r][0],TX[r][1],{h:i+1,rasgo:r}));pon(P,'motivo','Carta rota',`Un trozo de carta con la letra de la víctima: ${mots()[cx.motivo].f}`,{h:1});
  const cap=s=>s[0].toUpperCase()+s.slice(1),ar=SITIOS[O].arma,ge=SITIOS.findIndex((s,i)=>i!==O&&s.arma.t===ar.t);
  pon(O,'hueco','Falta algo',`Aquí siempre está ${ar.n}. Hoy solo queda su marca en el polvo.`,{h:2,arma:O});
  pon(Hd,'arma',cap(ar.n),`${cap(ar.n)}, a escondidas entre trapos húmedos. Alguien ha intentado limpiar${/^la /.test(ar.n)?'la':'lo'}.`,{h:q.i(3),arma:O});
  if(ge!==P)pon(ge,'intacta',cap(SITIOS[ge].arma.n),`${cap(SITIOS[ge].arma.n)} sigue en su sitio, con el polvo intacto. No se ha usado.`,{h:2,arma:ge});
  const reg=(i,s)=>pon(G[i].ruta[s],'registro',`${G[i].corto}, ${HORAS[s]}`,G[i].miente===s?`Un guante olvidado con un recibo dentro: ${G[i].nombre}, ${HORAS[s]}.`:rell(SITIOS[G[i].ruta[s]].reg,{h:HORAS[s],p:G[i].nombre}),{quien:i,s,h:q.i(3)});
  for(const g of solos)reg(g.g[0],T);let extra=0;for(const s of q.m([0,1,2,3,4])){if(s===T||extra>2)continue;const x=q.e(G);if(x.i!==cu||s!==T+1){reg(x.i,s);extra++}}
  const an=q.m([0,1,2,3,4,5]);an.forEach((i,k)=>{G[i].sabe=[an[(k+1)%6],an[(k+2)%6]]});
  return C}
/* ¿Contradice la prueba x lo que dice i sobre la hora s? x = {quien,s} registro o {test:j,s} testimonio */
function contradice(C,i,s,x){const G=C.gente;if(x.s!==s)return false;if(x.test!==undefined){if(x.test===i)return false;const v=C.vio(x.test,s);if(!v)return false;return v.includes(i)?G[x.test].ruta[s]!==G[i].dice[s]:G[x.test].ruta[s]===G[i].dice[s]}return x.quien===i&&C.gente[i].ruta[s]!==G[i].dice[s]}
/* El resolvedor solo usa lo que el jugador puede averiguar */
function revisa(C){const e=[],G=C.gente,T=C.hora,sin=[];
  for(const x of G){const visto=G.some(y=>y.i!==x.i&&(C.vio(y.i,T)||[]).includes(x.i)),reg=C.pruebas.some(p=>p.tipo==='registro'&&p.quien===x.i&&p.s===T);if(!visto&&!reg)sin.push(x.i)}
  if(sin.length!==1||sin[0]!==C.culpable)e.push('coartadas');
  for(const x of G)for(let s=0;s<5;s++)if(x.dice[s]!==x.ruta[s]&&!G.some(y=>contradice(C,x.i,s,{test:y.i,s})))e.push('mentira sin desmontar');
  if(!C.encajan.includes(C.culpable)||C.encajan.length<2||C.encajan.length>3)e.push('rasgos');
  if(!G.some(x=>(C.vio(x.i,T-1)||[]).includes('v')))e.push('última vez');
  if(new Set(G.map(x=>x.corto[0])).size<6)e.push('nombres');
  if(G.some(x=>x.ruta[T]===C.lugar&&x.i!==C.culpable)||G.some(x=>x.ruta.slice(T+1).includes(C.lugar)))e.push('escena');
  return e}
if(typeof module!=='undefined')module.exports={vinculos,chisme,ponTema,creaCaso,revisa,contradice,SITIOS,HORAS,rng,PIES,OLORES};
