/* Vuelca los dibujos de la lupa del juego web para compararlos con juego/pruebas/lupa.gd. node pruebas/web_lupa.js carpeta */
const{chromium}=require('/opt/node22/lib/node_modules/playwright'),fs=require('fs'),path=require('path'),d=path.join(__dirname,'..','..'),S=process.argv[2];
(async()=>{const b=await chromium.launch(),p=await b.newPage({viewport:{width:1366,height:768}});p.on('pageerror',e=>console.log('ERR',e.stack));
await p.goto('file://'+path.resolve(d,'index.html'));await p.waitForTimeout(500);fs.mkdirSync(S,{recursive:true});
const bin=[],txt=[];await p.evaluate(()=>{window.vis={};window.G=document.createElement('canvas');G.width=1366;G.height=768});
for(const[t,s]of[['',1],['',7],['',57],['cerezo',9],['rodaje',9],['capas',9],['cruce',9],['anime',12],['cine',5],['marvel',9],['multi',9],['multi',20270101]]){const r=await p.evaluate(([t,s])=>{document.querySelector(`[data-t="${t}"]`).click();PRU.nuevo(s);const C=PRU.C;
 return C.pruebas.map((o,i)=>{const q=rng(C.semilla*41+i),d=LUPA[o.tipo](o,q,C),b=mk(LW,LH,d.base);
  let k=o.tipo+(o.rasgo??'')+(/guante/.test(o.texto)?'guante':o.tipo!=='hora'?'':/reloj/.test(o.texto)?'reloj':/vela/.test(o.texto)?'vela':'');if(['herida','hueco','arma','intacta'].includes(o.tipo))k+=SITIOS[C.arma].arma.t;const n=Object.keys(vis).length;
  if(!vis[k]&&n<25){vis[k]=1;const g=G.getContext('2d'),e=272/240,z=1+.7/(1+1.49*9);g.save();g.beginPath();g.rect(n%5*273,(n/5|0)*154,272,153);g.clip();g.translate(n%5*273,(n/5|0)*154);g.scale(e,e);g.imageSmoothingEnabled=false;g.translate(...d.m);g.scale(z,z);g.translate(-d.m[0],-d.m[1]);g.drawImage(b,0,0);d.det(g);g.restore()}
  const a=b.getContext('2d').getImageData(0,0,LW,LH).data;let s='';for(let i=0;i<a.length;i+=8192)s+=String.fromCharCode(...a.subarray(i,i+8192));return[o.tipo+' '+Math.round(d.m[0])+' '+Math.round(d.m[1]),btoa(s)]})},[t,s]);
 for(const[a,z]of r){txt.push(a);bin.push(Buffer.from(z,'base64'))}}
fs.writeFileSync(S+'/lupa.bin',Buffer.concat(bin));fs.writeFileSync(S+'/lupa.txt',txt.join('\n')+'\n');fs.writeFileSync(S+'/detalles.png',Buffer.from((await p.evaluate(()=>G.toDataURL())).split(',')[1],'base64'));await b.close()})();
