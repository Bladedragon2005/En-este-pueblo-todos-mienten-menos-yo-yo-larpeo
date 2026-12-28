/* Uso: node prueba-historia.js [desde] [cuántas]. Comprueba que cada historia se puede jugar entera */
const m=require('./caso.js');Object.assign(globalThis,m);const{CAPS,planHistoria,otroCap,rasgosDe}=require('./historia.js');
const de=+process.argv[2]||1,n=+process.argv[3]||25;let mal=0,tmax=0,un=0,rep=0;const ig=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const mira=(H,q)=>{const cs=H.sem.map((s,k)=>{ponTema(CAPS[k].tema,false,s);const c=creaCaso(s);if(revisa(c).length||c.pueblo!==H.pue[k])mal++;return c}),f=cs[4],r=rasgosDe(f),nom=c=>[...c.gente,c.victima].map(x=>x.nombre),fu=c=>[c.victima.nombre,c.gente[c.culpable].nombre];
 if(!ig(r,H.ras))mal++;for(let k=0;k<4;k++)for(let j=k+1;j<5;j++)if(fu(cs[k]).some(x=>nom(cs[j]).includes(x))){mal++;console.log('se repite',H.n,k,j,q)}
 if(f.gente.filter(x=>x.zurdo===r.zurdo&&x.pie===r.pie&&x.olor===r.olor).length===1)un++};
for(let i=de;i<de+n;i++){let t=Date.now();const H=planHistoria(i);tmax=Math.max(tmax,Date.now()-t);if(!ig(H,planHistoria(i)))mal++;mira(H,'plan');for(const k of[0,2,4]){H.cap=k;t=Date.now();const a=H.sem[k],r=H.ras;otroCap(H);rep=Math.max(rep,Date.now()-t);if(H.sem[k]===a||H.ras.pie!==r.pie||H.ras.olor!==r.olor||H.ras.zurdo!==r.zurdo)mal++}mira(H,'repetida')}
console.log(`${n} historias, fallos ${mal}, los tres rastros señalan a una sola persona en ${un} de ${n*2}, plan ${tmax} ms, repetir ${rep} ms`);
