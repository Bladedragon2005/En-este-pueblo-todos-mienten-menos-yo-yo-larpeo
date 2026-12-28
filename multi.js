'use strict';
/* Multiverso: todos los personajes en el mismo pueblo, con vínculos entre universos.
   a = anime, c = cine, m = marvel. Mismo formato que `rel` en lore.js */
const CRUCES=`
a:Goku|m:Thor|celos|Goku y Thor se pelearon por diversión y dejaron sin luna a un planeta
a:Vegeta|m:Tony|celos|Vegeta dice que la armadura de Tony es trampa, y Tony dice que el pelo de Vegeta también
a:Saitama|m:Thanos|tierras|Saitama ganó a Thanos de un golpe porque le tapaba el sol del balcón
a:Luffy|c:Jack|obra|Luffy se comió el mapa del tesoro de Jack pensando que era una galleta
a:Nami|c:Jack|deuda|Jack le debe a Nami tres barcos, y ella ya cobra intereses de los intereses
a:Zoro|c:Beatrix|celos|Zoro y Beatrix comparan espadas y ninguno quiere contar cuántas veces ha perdido
a:Light|c:Hannibal|chantaje|Hannibal invitó a cenar a Light y supo su secreto antes del postre
a:Ryuzaki|c:Clarice|puesto|Ryuzaki y Clarice llevaron el mismo caso, y él se comió las pruebas
a:Dio|m:Loki|celos|Dio y Loki ensayan juntos entradas triunfales y se odian en secreto
a:Satoru|m:Strange|celos|Satoru y Strange discuten quién dobla mejor el espacio, y el pueblo acaba torcido
a:Edward|m:Reed|obra|Reed corrigió la tesis de Edward y se le olvidó devolvérsela
a:Bulma|m:Tony|obra|Bulma y Tony se acusan de haberse copiado el taller entero
a:Conan|m:Jessica|puesto|Conan resuelve gratis los casos por los que Jessica pensaba cobrar
a:Deku|m:Steve|celos|Deku tiene un cuaderno entero sobre Steve, con medidas del escudo
a:Lelouch|c:Darth|puesto|Lelouch y Darth llevan máscara, capa y muy mal lo de la familia
a:Usagi|c:Leia|celos|Usagi y Leia se copian el peinado desde hace siglos
a:Asta|c:Harry|celos|Asta no entiende que Harry tenga magia y encima se queje
a:Yuno|c:Hermione|celos|Yuno y Hermione empataron en el examen y pidieron otro para desempatar
a:Shinji|m:Peter|deuda|Peter le prestó a Shinji unos cascos y no ha vuelto a ver a ninguno de los dos
a:Anya|m:Charles|chantaje|Anya y Charles se leen la mente a la vez, y los dos piensan en la merienda
a:Killua|m:Natasha|puesto|Killua y Natasha aprendieron el oficio de pequeños y nunca hablan de ello
a:Jotaro|m:Wade|chantaje|Wade le cuenta a Jotaro el final de su propia historia, y Jotaro se baja la gorra
a:Yor|c:Bond|puesto|Yor y Bond coincidieron en una azotea con el mismo encargo
a:Denji|c:Rocky|deuda|Rocky invitó a Denji a comer huevos crudos y Denji pidió repetir
a:Sanji|c:Hannibal|venganza|Sanji descubrió lo que Hannibal echa al guiso y tiró la olla por la ventana
a:Kakashi|m:Nick|celos|Kakashi y Nick solo enseñan un ojo, y cada uno cree que copia el otro
a:Itachi|c:Severus|chantaje|Itachi y Severus guardan secretos parecidos y se saludan sin decir nada
c:Harry|m:Strange|obra|Harry le pidió a Strange la capa prestada, y la capa no quiso volver
c:Gandalf|m:Charles|puesto|Gandalf y Charles discuten a quién le queda mejor el papel de anciano sabio
c:Joker|m:Wade|celos|El Joker no soporta que Wade haga mejores chistes con peor cara
c:Bruno|m:Tony|celos|Bruno y Tony pujan por los mismos edificios para no mirarse a la cara
c:Darth|m:Doom|puesto|Darth y Doom reclaman el mismo sastre para sus capas
c:Yoda|m:Groot|tierras|Yoda plantó a Groot en su pantano y tuvo que pedirle perdón
c:Han|m:Quill|obra|Quill le copió a Han la chaqueta, la sonrisa y las deudas
c:Legolas|m:Clint|celos|Legolas y Clint apostaron a ver quién fallaba antes, y siguen en ello
c:Indiana|m:Challa|obra|Challa pidió a Indiana que devolviera una máscara que no debía estar en un museo
c:Doc|m:Bruce|obra|Doc y Bruce discuten si se puede cambiar el pasado, y uno de los dos ya lo ha hecho
c:Forrest|m:Steve|celos|Forrest adelantó a Steve corriendo y ni se dio cuenta
c:Ripley|m:Eddie|venganza|Ripley oyó hablar solo a Eddie y fue a por el lanzallamas
c:Elsa|m:Johnny|venganza|Elsa apagó a Johnny en una fiesta, y él le derritió la pista de hielo
c:Barbie|m:Wanda|tierras|Barbie y Wanda se construyeron un pueblo perfecto en la misma parcela
c:Arnold|m:Ultron|herencia|Arnold considera a Ultron un primo del que no se habla en la familia`;
for(const k of['anime','cine','marvel']){for(const p of TEMAS[k].gente){p.org=k;p.cor0=p.corto}for(const r of TEMAS[k].rel){r.org=k;r.id=r.a+'|'+r.b}}
{const L={a:'anime',c:'cine',m:'marvel'},ks=Object.values(L),n={},cor={};for(const k of ks)for(const p of TEMAS[k].gente)n[p.corto]=(n[p.corto]||0)+1;
 /* Si dos personajes comparten nombre, aquí se usa el apellido */
 const g=ks.flatMap(k=>TEMAS[k].gente.map(p=>{const c=n[p.corto]>1&&p.nombre.includes(' ')?p.nombre.split(' ').at(-1):p.corto;cor[k+p.cor0]=c;return{...p,corto:c}})),
 cam=(t,k,r)=>[r.a,r.b].reduce((t,x)=>{const c=cor[k+x];return c===x?t:t.replaceAll(new RegExp('(?<![\\p{L}])'+x+'(?![\\p{L}])','gu'),c)},t),
 rel=ks.flatMap(k=>TEMAS[k].rel.map(r=>({...r,a:cor[k+r.a],b:cor[k+r.b],txt:cam(r.txt,k,r)}))),
 cru=CRUCES.trim().split('\n').map(l=>{const[x,y,tipo,txt]=l.split('|'),[i,a]=x.split(':'),[j,b]=y.split(':'),ca=cor[L[i]+a],cb=cor[L[j]+b];let t=txt;if(ca!==a)t=t.replaceAll(new RegExp('(?<![\\p{L}])'+a+'(?![\\p{L}])','gu'),ca);if(cb!==b)t=t.replaceAll(new RegExp('(?<![\\p{L}])'+b+'(?![\\p{L}])','gu'),cb);return{a:ca,b:cb,tipo,txt:t,org:'multi',id:x+'|'+y}});
 TEMAS.multi={n:'Multiverso',mezcla:ks,pueblos:['El Cruce','Villa Infinita','Puerto Paradoja'],gente:g,viejos:g,rel:[...cru,...rel],cruces:cru}}
if(typeof module!=='undefined')module.exports={};
