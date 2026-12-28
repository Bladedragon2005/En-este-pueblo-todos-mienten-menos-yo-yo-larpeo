/* Vuelca historias y confrontaciones del juego web. node pruebas/web_historia.js salida.txt [cuántas] */
const{chromium}=require('/opt/node22/lib/node_modules/playwright'),fs=require('fs'),path=require('path'),d=path.join(__dirname,'..','..');
(async()=>{const b=await chromium.launch({executablePath:'/usr/bin/google-chrome',args:['--no-sandbox']}),p=await b.newPage();p.on('pageerror',e=>console.log('ERR',e.stack));
const H={n:1,cap:4,sem:[1,2,3,4,77],pue:['A','B','C','D','E'],fuera:[],ras:{zurdo:true,pie:1,olor:2,motivo:'celos'},res:[{n:100,ok:true},{n:0,ok:false},{n:80,ok:true},{n:70,ok:true}],int:0};
await p.addInitScript(H=>localStorage.setItem('mienten-historia',JSON.stringify(H)),H);await p.goto('file://'+path.resolve(d,'index.html'));await p.waitForTimeout(500);
const o=await p.evaluate(n=>{const o=[],j=H=>JSON.stringify([H.n,H.cap,H.sem,H.pue,H.fuera,H.ras.zurdo,H.ras.pie,H.ras.olor,H.ras.motivo,H.int]);
 for(let i=1;i<=n;i++){const H=planHistoria(i);o.push(j(H));for(const k of[0,2,4]){H.cap=k;otroCap(H);o.push(j(H))}}
 for(const[t,s,h]of[['',7],['',57,0],['anime',12,1],['cine',5,2],['marvel',9,3],['multi',9],['multi',77,4],['multi',1234,4]]){document.querySelector(`[data-t="${t}"]`).click();PRU.nuevo(s,null,undefined,h);const{C,E}=PRU;for(const q of C.pruebas)E.visto[q.sitio+'-'+q.h]=1;for(const x of C.gente)E.habl[x.i]={ya:1,ruta:1};
  for(const x of C.gente){E.duelo={q:x.i,r:{}};o.push(JSON.stringify(PRU.pasos().map(s=>[s.k,s.p,s.o.map((q,i)=>[q[0],!!q[1],q[1]?s.si:s.no(i,q)])])))}}
 return o},+process.argv[3]||25);
fs.writeFileSync(process.argv[2],o.join('\n')+'\n');await b.close()})();
