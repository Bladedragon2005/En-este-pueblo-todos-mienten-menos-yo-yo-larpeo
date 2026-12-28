/* Vuelca paseos, conversaciones y comentarios de la calle del juego web, para compararlos con juego/pruebas/vida.gd. node pruebas/web_vida.js salida.txt */
const{chromium}=require('/opt/node22/lib/node_modules/playwright'),fs=require('fs'),path=require('path'),d=path.join(__dirname,'..','..');
(async()=>{const b=await chromium.launch(),p=await b.newPage();p.on('pageerror',e=>console.log('ERR',e.stack));
await p.route('**/juego.js',r=>r.fulfill({contentType:'text/javascript; charset=utf-8',body:fs.readFileSync(path.join(d,'juego.js'),'utf8').replace('window.PRU={','window.PRU={comenta,nervios,ponT(t){T=t},')}));
await p.goto('file://'+path.resolve(d,'index.html'));await p.waitForTimeout(500);
const o=await p.evaluate(()=>{const o=[],j=x=>o.push(JSON.stringify(x));
 for(const t of['','cerezo','rodaje','capas','cruce','anime','cine','marvel','multi']){document.querySelector(`[data-t="${t}"]`).click();for(const s of[1,2,3,4,5,6,7,8,20270101]){PRU.nuevo(s);const{C,E}=PRU;
  j(PRU.paseo.map(g=>[g.x.corto,g.a,g.b,g.px,g.d,Math.floor(g.f*1000)]));
  for(const con of[0,1,2]){if(con==1){for(const q of C.pruebas)E.visto[q.sitio+'-'+q.h]=1;for(const x of C.gente)E.habl[x.i]={ya:1,ruta:1,rum:1}}if(con==2)for(const x of C.gente)E.rotas[x.i]=0;
   for(let k=1;k<20;k++){const r=PRU.verdad(rng(k));j([r.y.corto,r.z.corto,r.o.corto,r.h])}
   for(const x of C.gente)j([0,1,2,3,4].map(k=>{PRU.ponT(k*14+1);return PRU.comenta(x)}).concat(!!PRU.nervios(x)))}}}
 return o});
fs.writeFileSync(process.argv[2],o.join('\n')+'\n');await b.close()})();
