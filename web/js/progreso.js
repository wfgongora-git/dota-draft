// --- Historial: lo guarda el LXC; aquí se muestra y se completa ---
const post=(u,d)=>window.CELULAR?Promise.resolve({ok:false}):fetch(u,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(d)});
let savedDraft='';
function saveDraft(s){ // cada cambio del draft de la partida en curso, con el porcentaje que mostró la página
  if(window.CELULAR||!s.match_id||s.match_id!==lastMatch||!s.team||st.a.length+st.e.length===0)return;
  const [r,d]=s.team==='radiant'?[st.a,st.e]:[st.e,st.a];
  const b={match_id:s.match_id,team:s.team,own:own||0,pos:st.a.includes(own)&&+pos||0,radiant:r,dire:d,p:st.a.length===5&&st.e.length===5?predict():null},k=JSON.stringify(b);
  if(k===savedDraft)return;
  savedDraft=k;post('gsi/draft',b).then(r=>{if(!r.ok)savedDraft=''}).catch(()=>{savedDraft=''});
}
// Tus partidas del último año en OpenDota: una llamada, como mucho cada hora
const CAMPOS=['heroes','start_time','hero_id','kills','deaths','assists','gold_per_min','xp_per_min','last_hits','denies','hero_damage','tower_damage'];
async function traerOD(){
  const get=async u=>{const r=await fetch(`${API}/players/${acc}/${u}`);if(!r.ok)throw new Error('OpenDota '+r.status);return r.json()};
  const l=await get('matches?date=365&'+CAMPOS.map(c=>'project='+c).join('&'));
  if(!l.length||(l[0].start_time&&l[0].heroes&&l[0].hero_id))return l;
  // OpenDota no aceptó pedir varios campos juntos: se piden por partes y se unen
  const [base,he,rec]=[await get('matches?date=365'),await get('matches?date=365&project=heroes'),await get('recentMatches').catch(()=>[])];
  const x={};for(const p of [base,he,rec])for(const m of p)if(p!==rec||x[m.match_id])x[m.match_id]={...x[m.match_id],...m};
  return Object.values(x);
}
async function importOD(force){
  const k='impt'+acc;
  if(!acc||window.CELULAR||(!force&&Date.now()-S.get(k,0)<36e5))return false;
  try{
    const matches=(await traerOD()).filter(m=>m.start_time).map(m=>({...m,heroes:Object.fromEntries(Object.entries(m.heroes||{}).map(([i,p])=>[i,{hero_id:p&&p.hero_id}]))}));
    if(!matches.length)return false;
    if(!(await post('gsi/import',{matches})).ok)return false;
    S.set(k,Date.now());return true;
  }catch(e){return false}
}
async function loadHist(){
  try{const r=await fetch('gsi/history',{cache:'no-store'});if(!r.ok)throw 0;HG=await r.json()}catch(e){HG=null}
  hist2mine={};
  for(const g of HG||[])if(g.own&&g.win!==null){const m=hist2mine[g.own]=hist2mine[g.own]||{g:0,w:0};m.g++;m.w+=g.win}
  if((HG||[]).some(g=>(g.items||[]).length))await loadItemsMeta().catch(()=>{});
  if(view==='historial'&&H.length)renderHist();
  if(view==='inicio')renderInicio();
  // Si saliste antes de que Dota anunciara el ganador, se le pregunta a OpenDota
  const pend=(window.CELULAR?[]:HG||[]).filter(g=>g.win===null&&Date.now()/1000-g.t>5400&&!S.get('sin'+g.id)).slice(0,3);
  let ch=false;
  for(const g of pend){
    try{
      const r=await fetch(`${API}/matches/${g.id}`);
      if(r.status===404){if(Date.now()/1000-g.t>172800)S.set('sin'+g.id,1);continue}
      if(!r.ok)break;
      const m=await r.json();
      if(typeof m.radiant_win==='boolean'){await post('gsi/result',{match_id:g.id,win:m.radiant_win===(g.team==='radiant')});ch=true}
    }catch(e){break}
  }
  if(ch)return loadHist();
}
// --- Nota de la partida: tu rendimiento frente a lo normal con ese héroe (OpenDota, por medalla y core/support) ---
// campo, nombre, dato de OpenDota, por minuto, [peso core, peso support], qué decir si quedó flojo
const MET=[
  ['deaths','Muertes','deaths_per_min',1,[3,3],'Antes de avanzar, cuenta cuántos rivales no ves en el mapa.'],
  ['assists','Asistencias','assists_per_min',1,[1,3],'Acércate a donde esté peleando tu equipo y lleva siempre un TP.'],
  ['kills','Kills','kills_per_min',1,[1,1],'Busca pelear cuando tus habilidades fuertes estén listas.'],
  ['gpm','Oro / min','gold_per_min',0,[3,1],'Entre pelea y pelea, limpia una oleada o un campamento.'],
  ['xpm','XP / min','xp_per_min',0,[2,2],'Quédate cerca de las oleadas y no dejes pasar la sabiduría cada 7 minutos.'],
  ['lh','Last hits','last_hits_per_min',1,[2,0],'Recoge las oleadas que nadie está tomando.'],
  ['hd','Daño a héroes','hero_damage_per_min',1,[2,2],'Entra a la pelea a tiempo de usar todas tus habilidades.'],
  ['td','Daño a torres','tower_damage',0,[1,0],'Después de ganar una pelea, pega a una torre.']];
function percentil(l,v){ // l: [percentil, valor] de menor a mayor
  let p0=0,v0=0;
  for(const {percentile:p,value:x} of l){
    if(v<x)return p0+(p-p0)*(v-v0)/(x-v0||1);
    if(v===x){const u=l.filter(r=>r.value===x);return (u[0].percentile+u[u.length-1].percentile)/2}
    p0=p;v0=x;
  }
  return .99;
}
// Tu rol: lo que marcaste, la posición que leyó el lector o, si no, tus last hits. El héroe solo desempata
function rolPor(g){
  const mano=S.get('rol'+g.id,null);if(mano)return [mano,'mano'];
  if(g.pos)return [g.pos<4?'core':'support','pos'];
  const ps=PO[g.own]||[],l=g.dur&&g.lh!==null&&g.lh!==undefined?g.lh/(g.dur/60):null;
  if(l!==null&&l>3.2)return ['core','lh'];
  if(l!==null&&l<2.2&&!(ps.length&&ps.every(p=>p<3)))return ['support','lh'];
  return [ps.length?ps.every(p=>p>3)?'support':ps.every(p=>p<4)?'core':'':'','heroe'];
}
const rolDe=g=>rolPor(g)[0];
const conNota=g=>g.own&&g.win!==null&&g.mode!==23&&g.dur>=900&&g.gpm!==null&&g.gpm!==undefined&&g.deaths!==null;
async function nota(g){
  const rol=rolDe(g),u=`${API}/benchmarks?hero_id=${g.own}&bracket=${br}`+(rol?'&role='+rol:'');
  const d=(await cached(`bm${g.own}_${br}_${rol}`,u,2592e5)).result||{},min=g.dur/60,m=[];
  for(const [k,name,key,per,w,tip] of MET){
    const l=(d[key]||[]).filter(x=>typeof x.value==='number'),v=g[k];
    if(v===null||v===undefined||l.length<8)continue;
    const p=percentil(l,per?v/min:v),n=l.find(x=>x.percentile===.5);
    m.push({k,name,v,tip,w:rol?w[rol==='support'?1:0]:['gpm','lh','td'].includes(k)?0:1, // sin saber el rol, el oro no se compara
      p:k==='deaths'?1-p:p,n:Math.round((n?n.value:0)*(per?min:1))});
  }
  const c=m.filter(x=>x.w),t=c.reduce((s,x)=>s+x.w,0);
  if(c.length<4)return null;
  return {rol,m:c,n:Math.round(c.reduce((s,x)=>s+x.w*x.p,0)/t*100)};
}
const num=x=>x.toLocaleString('es',{useGrouping:'always'});
const frase=x=>({deaths:`Moriste ${num(x.v)} ${x.v===1?'vez':'veces'}; lo normal eran ${num(x.n)}.`}[x.k]||`${x.name}: ${num(x.v)}; lo normal eran ${num(x.n)}.`);
let notaId='';
const marcaG=()=>document.querySelectorAll('#lista .g').forEach(x=>{const y=x.dataset.m===String(notaId);y?x.setAttribute('aria-current','true'):x.removeAttribute('aria-current')});
async function verNota(g){
  if(!g)return;
  if(view!=='historial')setView('historial');if(subH!=='part')verSub('part');
  const box=$('notaBox');if(!box)return;
  notaId=g.id;
  let r;try{r=conNota(g)?await nota(g):null}catch(e){r=undefined}
  if(notaId!==g.id||!$('notaBox'))return;
  const nom=(by[g.own]||{}).localized_name||'';
  marcaG();
  const cab=`<div class="ncab">${foto(by[g.own]||{})}<div><small>${g.id===(HG.find(conNota)||{}).id?'Tu última partida':new Date(g.t*1000).toLocaleDateString('es',{day:'numeric',month:'long'})}</small><h2 class="nom">${esc(nom)}</h2><span>${[g.win===null?'Sin resultado':g.win?'<b class="w">Ganaste</b>':'<b class="x">Perdiste</b>',g.kills!==null&&g.kills!==undefined?`${g.kills}/${g.deaths}/${g.assists}`:'',g.dur?Math.round(g.dur/60)+' min':''].filter(Boolean).join(' · ')}</span></div></div>`;
  if(!r){$('notaBox').innerHTML=`${cab}<div class="note">${!conNota(g)?'Esta partida no lleva nota: le faltan datos, duró menos de 15 minutos o fue Turbo.':r===null?'OpenDota todavía no tiene suficientes partidas de este héroe en tu medalla para comparar.':'No se pudo pedir la comparación a OpenDota. Prueba en un minuto.'}</div>`;return}
  const o=[...r.m].sort((a,b)=>b.p-a.p),b=o[0],w=o[o.length-1];
  const t=r.n>=65?'Muy por encima de lo normal':r.n>=55?'Mejor que lo normal':r.n>=45?'Una partida normal':r.n>=35?'Por debajo de lo normal':'Una partida difícil';
  const eq=[g.radiant,g.dire].sort(a=>a.includes(g.own)?-1:1).map((t,i)=>`<div style="--c:var(--${i?'en':'al'})"><small>${i?'Enemigos':'Tu equipo'}</small><span>${t.map(id=>picH(id,id===g.own?'yo':'')).join('')}</span></div>`).join('');
  $('notaBox').innerHTML=`${cab}<div class="cifras"><strong>${r.n}</strong><span>de 100</span><div class="aire"></div><b>${t}</b></div>
    <p class="note">50 es lo normal para ${esc(nom)}${r.rol?' de '+r.rol:''} en ${esc(med())}.</p>
    ${b.p>=.55?`<p><b class="w">Lo mejor.</b> ${esc(frase(b))}</p>`:''}${w.p<.45?`<p><b class="o">Para mejorar.</b> ${esc(frase(w))} ${esc(w.tip)}</p>`:'<p>Nada quedó por debajo de lo normal.</p>'}
    <div class="mt">${r.m.map(x=>`<span>${x.name}</span><div class="bar"><i style="width:${Math.round(x.p*100)}%;--b:${x.p>=.45?'var(--al)':'var(--acc)'}"></i></div><span>${num(x.v)} <em>/ ${num(x.n)}</em></span>`).join('')}</div>
    <div class="note">A la derecha: lo tuyo / lo normal en ese tiempo, ganes o pierdas. Fuente: OpenDota.${g.hd===null?' El daño se suma cuando OpenDota procese la partida.':''}${g.mode===null?' Si fue Turbo, no la tengas en cuenta.':''}</div>
    <div class="eqs">${eq}</div>
    <p>${!r.rol?'No sé si fuiste core o support, así que no comparé tu oro. ¿Qué jugaste?':`Te comparé como ${r.rol}${{pos:', por tu posición en el draft',lh:', por tus last hits',heroe:', por lo usual en este héroe',mano:''}[rolPor(g)[1]]}. Si no fue así, cámbialo:`}</p>
    <div class="ctl" data-rol="${esc(g.id)}">${['core','support'].map(x=>`<button data-r="${x}" aria-pressed="${r.rol===x}">Jugué de ${x}</button>`).join('')}<button data-he="${g.own}">Ver ficha</button></div>`;
}
// --- Tu progreso: la nota de tus partidas recientes, semana a semana, y lo que se repite ---
const PG=100; // partidas que mira
let prog=null,progK='',progN=0;
async function cadaNota(l,avisa){ // una consulta por héroe y rol, con pausa: OpenDota admite unas 60 por minuto
  const out=[],falla=new Set();let malas=0;
  for(let i=0;i<l.length&&malas<3;i++){
    const g=l[i],k=`bm${g.own}_${br}_${rolDe(g)}`,nueva=!S.get(k);
    if(falla.has(k))continue;
    try{const r=await nota(g);malas=0;if(r)out.push({g,...r})}catch(e){falla.add(k);malas++}
    if(nueva){avisa(i);await new Promise(r=>setTimeout(r,350))}
  }
  return {l:out,corto:malas>=3};
}
const media=l=>l.reduce((a,b)=>a+b,0)/l.length;
function lunes(t){const d=new Date(t*1000);d.setHours(0,0,0,0);d.setDate(d.getDate()-(d.getDay()+6)%7);return d.getTime()}
// Compara las 20 más recientes con las anteriores. Solo dice que cambió si la diferencia supera el ruido normal entre partidas
function tendencia(l){
  const a=l.slice(0,20).map(x=>x.n),b=l.slice(20,60).map(x=>x.n);
  if(a.length<15||b.length<15)return null;
  const v=x=>{const m=media(x);return x.reduce((t,y)=>t+(y-m)**2,0)/(x.length-1)/x.length},d=media(a)-media(b);
  return {a:media(a),b:media(b),n:b.length,d,claro:Math.abs(d)>2*Math.sqrt(v(a)+v(b))};
}
// Lo que se repite: cuántas veces quedaste por debajo (o por encima) de lo normal. Pide más de lo que daría la suerte
function repetido(l){
  const cu=(l,k)=>{const p=l.map(r=>r.m.find(m=>m.k===k)).filter(Boolean).map(m=>m.p);return {n:p.length,mal:p.filter(x=>x<.5).length}};
  const raro=(x,n,z)=>n&&(x-n/2)/Math.sqrt(n/4)>=z,mal=[],bien=[],ya=new Set();
  for(const [k,name,,,,tip] of MET){
    const c=cu(l,k);if(c.n<15)continue;
    if(raro(c.mal,c.n,2.5)){mal.push({k,name,tip,n:c.n,x:c.mal,s:(c.mal/c.n-.5)*Math.sqrt(c.n)});ya.add(k)}
    else if(raro(c.n-c.mal,c.n,2.5))bien.push({k,name,n:c.n,x:c.n-c.mal,s:(.5-c.mal/c.n)*Math.sqrt(c.n)});
  }
  const hs={};for(const r of l)(hs[r.g.own]=hs[r.g.own]||[]).push(r);
  const por=[];
  for(const [id,x] of Object.entries(hs))if(x.length>=9&&by[id])for(const [k,name,,,,tip] of MET){
    if(ya.has(k))continue;const c=cu(x,k);
    if(c.n>=9&&raro(c.mal,c.n,3))por.push({id:+id,k,name,tip,n:c.n,x:c.mal,s:(c.mal/c.n-.5)*Math.sqrt(c.n)});
  }
  const o=(a,b)=>b.s-a.s;
  return {mal:[...mal.sort(o).slice(0,3),...por.sort(o).slice(0,2)],bien:bien.sort(o).slice(0,1)};
}
const enFrase=k=>{const n=MET.find(m=>m[0]===k)[1];return n.startsWith('XP')?n:n.toLowerCase()};
const menos=k=>k==='deaths'?'moriste más de lo normal':`tuviste menos ${enFrase(k)} de lo normal`;
const mas=k=>k==='deaths'?'moriste menos de lo normal':`tuviste más ${enFrase(k)} de lo normal`;
// Una nota por partida, de la más vieja a la más nueva. Con el ratón o las flechas se lee cada valor
function grafNotas(l,titulo,alto=190){
  const x=[...l].reverse(),n=x.map(p=>p.n),W=600,T=14,B=10,lo=Math.min(25,...n)-3,hi=Math.max(75,...n)+3,X=i=>x.length<2?W/2:i/(x.length-1)*W,Y=v=>T+(hi-v)/(hi-lo)*(alto-T-B);
  const pts=n.map((v,i)=>X(i).toFixed(1)+','+Y(v).toFixed(1)),tip=p=>`${(by[p.g.own]||{}).localized_name||'Partida'}, ${new Date(p.g.t*1000).toLocaleDateString('es',{day:'numeric',month:'short'})}: ${p.n} de 100, ${p.g.win?'ganada':'perdida'}`;
  return `<div class="gr" tabindex="0" role="img" aria-label="${esc(titulo)}: de ${n[0]} a ${n[n.length-1]} en ${n.length} partidas. Flechas izquierda y derecha para leer cada una." data-p="${esc(JSON.stringify(x.map((p,i)=>[+(X(i)/W*100).toFixed(2),+(Y(p.n)/alto*100).toFixed(2),tip(p)])))}">
    <svg viewBox="0 0 ${W} ${alto}" preserveAspectRatio="none" style="height:${alto}px" aria-hidden="true"><path class="gar" d="M${pts[0]} L${pts.join(' L')} L${W},${alto} L${x.length<2?W/2:0},${alto}Z"/><line x1="0" x2="${W}" y1="${Y(50)}" y2="${Y(50)}"/><polyline points="${pts.join(' ')}"/></svg>
    <i class="g50" style="top:${(Y(50)/alto*100).toFixed(1)}%">50</i><i class="gp" style="left:${X(n.length-1)/W*100}%;top:${(Y(n[n.length-1])/alto*100).toFixed(1)}%"></i><div class="tip" aria-live="polite" hidden></div></div><div class="gpie"><span>Hace ${n.length} partidas</span><span>La última</span></div>`;
}
const tablaNotas=l=>`<details class="tabla"><summary>Ver en tabla</summary><div><table class="tb"><thead><tr><th>Fecha</th><th>Héroe</th><th>Resultado</th><th>Nota</th></tr></thead><tbody>${l.map(p=>`<tr><td>${new Date(p.g.t*1000).toLocaleDateString('es',{day:'numeric',month:'short'})}</td><td>${esc((by[p.g.own]||{}).localized_name||'')}</td><td class="${p.g.win?'w':'x'}">${p.g.win?'Ganada':'Perdida'}</td><td>${p.n}</td></tr>`).join('')}</tbody></table></div></details>`;
function leeG(g,i){ // muestra un punto de la gráfica
  const p=JSON.parse(g.dataset.p),t=g.querySelector('.tip'),d=g.querySelector('.gp');
  if(i===null){t.hidden=true;i=p.length-1}else{t.hidden=false;t.textContent=p[i][2];const m=t.offsetWidth/2,w=g.clientWidth,x=p[i][0]/100*w;t.style.left=Math.max(m,Math.min(w-m,x))+'px';t.style.top=p[i][1]+'%';t.classList.toggle('bajo',p[i][1]<45)}
  d.style.left=p[i][0]+'%';d.style.top=p[i][1]+'%';g._i=i;
}
document.addEventListener('pointermove',e=>{const g=e.target.closest&&e.target.closest('.gr');document.querySelectorAll('.gr').forEach(x=>{if(x!==g&&x._on){x._on=0;leeG(x,null)}});if(!g)return;const r=g.getBoundingClientRect(),n=JSON.parse(g.dataset.p).length;g._on=1;leeG(g,Math.max(0,Math.min(n-1,Math.round((e.clientX-r.left)/r.width*(n-1)))))});
document.addEventListener('focusin',e=>{if(e.target.matches('.gr')&&!e.target._on)leeG(e.target,JSON.parse(e.target.dataset.p).length-1)});
document.addEventListener('focusout',e=>{if(e.target.matches('.gr'))leeG(e.target,null)});
document.addEventListener('keydown',e=>{const g=e.target.matches&&e.target.matches('.gr')&&e.target;if(!g||!['ArrowLeft','ArrowRight','Escape'].includes(e.key))return;e.preventDefault();if(e.key==='Escape')return leeG(g,null);const n=JSON.parse(g.dataset.p).length;leeG(g,Math.max(0,Math.min(n-1,(g._i??n-1)+(e.key==='ArrowRight'?1:-1))))});
// --- Tu pool ideal ---
// Puntos sobre 50% que te da un héroe: su fuerza en tu rango, cómo le va contra lo que más sale, y tu historial con él
function valor(id){
  const h=by[id],tot=H.reduce((t,x)=>t+(x[br+'_pick']||0),0)||1;let L;
  if(M)L=hw(id)+H.reduce((t,x)=>t+(x[br+'_pick']||0)/tot*pw(id,x.id),0)*5;
  else{const p=Math.min(.7,Math.max(.3,wr(h)));L=Math.log(p/(1-p))}
  const g=myGames(),all=Object.values(g),n=all.reduce((t,r)=>t+r.g,0),p0=n?(all.reduce((t,r)=>t+r.w,0)+25)/(n+50):.5,r=g[id],lg=p=>Math.log(p/(1-p));
  return {base:sig(L)-.5,s:sig(L+(r?lg((r.w+100*p0)/(r.g+100))-lg(p0):0))-.5,r};
}
function poolIdeal(notas){
  const usados=new Set(),nt={};for(const x of notas)(nt[x.g.own]=nt[x.g.own]||[]).push(x.n);
  const grupo=(t,ps,n)=>{
    const c=H.filter(h=>(PO[h.id]||[]).some(p=>ps.includes(p))&&!usados.has(h.id)).map(h=>({h,...valor(h.id),nt:nt[h.id]&&nt[h.id].length>=3?Math.round(media(nt[h.id])):null}));
    const conoce=c.filter(x=>x.r&&x.r.g>=5),juega=conoce.filter(x=>x.s>-.005).sort((a,b)=>b.s-a.s).slice(0,n),nuevo=c.filter(x=>!x.r||x.r.g<5).sort((a,b)=>b.base-a.base)[0];
    juega.forEach(x=>usados.add(x.h.id));if(nuevo)usados.add(nuevo.h.id);
    return {t,juega,resta:conoce.length-conoce.filter(x=>x.s>-.005).length,nuevo:nuevo&&nuevo.base>0?nuevo:null};
  };
  return [grupo('Offlane',[3],2),grupo('Support y hard support',[4,5],3)];
}
let poolIds=[];
function poolHtml(notas){
  const gs=poolIdeal(notas);poolIds=gs.flatMap(g=>g.juega.map(x=>x.h.id));
  const f=(x,n)=>`<button class="fil" data-he="${x.h.id}">${foto(x.h)}<span>${esc(x.h.localized_name)}<small>${n===true?'<b class="o">Para aprender</b> · ':''}${[x.r?`ganaste ${x.r.w} de ${x.r.g}`:'no lo has jugado este año',`en tu rango ${pct(x.base)}`,x.nt!==null?`nota media ${x.nt}`:''].filter(Boolean).join(' · ')}</small></span><b class="${x.s>=0?'w':'x'}">${pct(x.s)}</b></button>`;
  return `<div class="tit"><h2>Tu pool ideal</h2>${poolIds.length?`<button data-pl>${poolIds.every(i=>pool.has(i))&&pool.size===poolIds.length?'Este ya es tu pool':'Usar como mi pool'}</button>`:''}</div><div class="dos pl">${gs.map(g=>`<div><h3>${g.t}</h3>${g.juega.map(x=>f(x)).join('')||`<div class="note">${g.resta?'Ninguno de los que juegas aquí te suma puntos hoy.':'Aún no tienes un héroe con 5 partidas en esta posición.'}</div>`}${g.nuevo?f(g.nuevo,true):''}</div>`).join('')}</div>
    <div class="note">El número son los puntos que suma el héroe a tu probabilidad de ganar: su fuerza en tu rango en este parche, más tu historial con él. Con pocas partidas, tu historial pesa poco. “Para aprender” es el más fuerte de los que casi no juegas.</div>`;
}
async function progreso(){
  if(!$('prNota'))return;
  const tope=Math.max(PG,2*ven),l=(HG||[]).filter(conNota).slice(0,tope),k=[br,l.map(g=>g.id+rolDe(g)+(g.hd||'')).join()].join('|');
  const pon=()=>{if(!$('prNota')||!prog)return;pintaProg(prog)};
  if(k===progK&&prog)return pon();
  const yo=++progN;
  if(!prog)$('prNota').innerHTML='<h2>Nota media</h2><p class="note" id="progT">Comparando tus partidas…</p>';
  const r=await cadaNota(l,i=>{const t=$('progT');if(t&&yo===progN)t.textContent=`Comparando tus partidas con OpenDota: ${i+1} de ${l.length}. Solo tarda la primera vez.`});
  if(yo!==progN)return;
  prog={...r,total:l.length};progK=r.corto?'':k;pon();
}
function pintaProg({l,corto,total}){
  const a=l.slice(0,ven),b=l.slice(ven,2*ven),box=$('prNota');
  if(l.length<5){box.innerHTML=`<h2>Nota media</h2><div class="vacia"><p>${corto?'OpenDota no respondió. Vuelve a abrir Progreso en un minuto.':`Hacen falta al menos 5 partidas con datos para ver tu progreso; hay ${l.length}.`}</p></div>`;$('prPri').hidden=$('prRep').hidden=true;$('poolBox').innerHTML=poolHtml(l);return}
  const m=media(a.map(x=>x.n)),d=a.length>=10&&b.length===a.length?Math.round(m)-Math.round(media(b.map(x=>x.n))):null,t=tendencia(l),{mal,bien}=repetido(l.slice(0,PG)),n=l.slice(0,PG).length;
  box.innerHTML=`<div class="tit"><h2>Nota media</h2>${d===null?'':`<span class="${d>0?'w':d<0?'x':''}">${d?I(d>0?'sube':'baja'):''}${d>0?'+':d<0?'−':''}${Math.abs(d)} frente a las ${b.length} anteriores</span>`}</div>
    <div class="cifras"><strong>${Math.round(m)}</strong><span>de 100, en ${a.length} ${a.length===1?'partida':'partidas'}</span></div>${grafNotas(a,'Nota de cada partida')}
    <p class="note">50 es lo normal en ${esc(med())} con tu mismo héroe y tu rol. Sin Turbo ni partidas de menos de 15 minutos. Fuente: OpenDota.${d===null?' Para comparar hacen falta otras tantas partidas anteriores.':''}${corto?` OpenDota cortó la consulta: se compararon ${l.length} de ${total}. Vuelve a abrir Progreso en un minuto.`:''}</p>${tablaNotas(a)}`;
  const p=mal[0],li=(x,c,tx)=>`<li style="--b:${c}">${x.id?`Con <b>${esc(by[x.id].localized_name)}</b>, en`:'En'} <b>${x.x} de ${x.n}</b> partidas ${tx(x.k)}.${x.tip?` <small>${esc(x.tip)}</small>`:''}</li>`;
  $('prPri').hidden=$('prRep').hidden=false;
  $('prPri').innerHTML=`<div class="rank"><small>Tu prioridad en las próximas partidas</small>${p?`<h2>En ${p.x} de ${p.n} partidas ${menos(p.k)}</h2><p>${p.tip?esc(p.tip)+' ':''}La meta: que te pase en la mitad o menos.</p>`:'<h2>Sin un patrón claro que corregir</h2><p>Ninguna falla se repite más de lo que daría la suerte. Sigue jugando igual y vuelve a mirar.</p>'}</div>`;
  const sr=l.slice(0,PG).filter(x=>!x.rol).length;
  $('prRep').innerHTML=`<h2>Lo que se repite</h2><ul class="hz">${mal.slice(1).map(x=>li(x,'var(--acc)',menos)).join('')||(p?'<li style="--b:var(--line)">Aparte de tu prioridad, no hay otra falla que se repita más de lo que daría la suerte.</li>':'<li style="--b:var(--line)">No hay una falla que se repita más de lo que daría la suerte.</li>')}${bien.map(x=>li(x,'var(--al)',mas)).join('')}</ul>
    <p>${t?(t.claro?`En las últimas 20 ${t.d>0?'subiste':'bajaste'} de ${Math.round(t.b)} a ${Math.round(t.a)}.`:`En las últimas 20 no hay un cambio claro: ${Math.round(t.a)}, y antes ${Math.round(t.b)}.`):'Con unas 35 partidas ya se puede decir si vas subiendo.'}</p>
    <div class="note">Mira tus ${n} partidas más recientes con datos.${sr?` En ${sr} no sé si fuiste core o support, así que ahí no comparo oro ni last hits. Puedes marcarlo en la partida.`:''}</div>`;
  $('poolBox').innerHTML=poolHtml(l.slice(0,PG));
}
let ven=S.get('ven',50),fil={own:'',win:'',rol:''};
const picH=(id,c='')=>by[id]?`<img class="${c}" src="${esc(img(by[id]))}" alt="${esc(by[id].localized_name)}" title="${esc(by[id].localized_name)}" data-n="${esc(by[id].localized_name)}" ${SIN}>`:'';
function lista(){ // las partidas, con los filtros puestos
  const l=HG.filter(g=>(!fil.own||String(g.own)===fil.own)&&(!fil.win||String(g.win)===fil.win)&&(!fil.rol||rolDe(g)===fil.rol));
  $('lista').innerHTML=(l.length>50?`<div class="note">Las 50 más recientes de ${l.length}.</div>`:'')+(l.slice(0,50).map(g=>{
    const [a,e]=g.team==='radiant'?[g.radiant,g.dire]:[g.dire,g.radiant],caros=(g.items||[]).filter(k=>IT[k]&&IT[k].cost>=1000);
    return `<div class="g" data-m="${esc(g.id)}" tabindex="0">${picH(g.own)}<div class="l"><b class="${g.win===null?'':g.win?'w':'x'}">${g.win===null?'Sin resultado':g.win?'Ganada':'Perdida'}</b><span>${new Date(g.t*1000).toLocaleDateString('es',{day:'numeric',month:'short',hour:'numeric',minute:'2-digit'})}</span>${g.p!==null?`<span class="pd">Te daba ${Math.round(g.p*100)}%</span>`:''}${g.kills!==null?`<span>${g.kills}/${g.deaths}/${g.assists}</span>`:''}${g.dur>0?`<span>${Math.round(g.dur/60)} min</span>`:''}${g.mode===23?'<span>Turbo</span>':''}</div>
      <div class="r"><span style="--c:var(--al)">${a.map(id=>picH(id,id===g.own?'yo':'')).join('')||'sin draft'}</span><span style="--c:var(--en)">${e.map(id=>picH(id)).join('')||'sin draft'}</span></div>
      ${caros.length?`<div class="r"><span style="--c:transparent">${caros.map(k=>`<img src="${esc(pic(IT[k].img,IT[k].dname||k))}" alt="${esc(IT[k].dname||k)}" title="${esc(IT[k].dname||k)}" data-n="${esc(IT[k].dname||k)}" ${SIN}>`).join('')}</span></div>`:''}
      <div class="l">${g.win===null?'<button data-w="1">La gané</button><button data-w="0">La perdí</button>':''}<button class="llano" data-del>Borrar</button></div></div>`}).join('')||'<div class="note">Ninguna partida con esos filtros.</div>');
  marcaG();
}
$('vHist').addEventListener('change',e=>{const k=e.target.dataset.f;if(k){fil[k]=e.target.value;lista()}});
const share=(w,g)=>Math.round(w/g*100)+'%';
const SUBS=[['res','Resumen'],['part','Partidas']];let subH='res';
function verSub(k=subH){subH=k;document.querySelectorAll('#vHist .sub').forEach(x=>{x.hidden=x.dataset.s!==k});document.querySelectorAll('#vHist [data-sub]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.sub===k));document.querySelectorAll('#vHist .vens').forEach(x=>{x.hidden=k!=='res'})}
function renderHist(){
  const box=$('vHist');
  if(!HG){box.innerHTML='<section class="panel vacia"><h2>No se pudo leer tu historial</h2><p>El programa que lo guarda no respondió.</p><button data-otra>Probar otra vez</button></section>';return}
  if(!HG.length){box.innerHTML='<section class="panel vacia"><h2>Todavía no hay partidas</h2><p>Se guardan solas desde la próxima que juegues con Dota conectado. Si tu perfil de OpenDota es público, también se traen las del último año.</p><button data-ir="estado">Ver la conexión</button></section>';return}
  const done=HG.filter(g=>g.win!==null),w=done.reduce((t,g)=>t+g.win,0);
  const pr=done.filter(g=>g.p!==null),hit=pr.filter(g=>(g.p>=.5)===!!g.win).length;
  // Partidas de antes: qué habría dicho el modelo de hoy, sin usar tu historial (sería hacer trampa)
  const old=M?done.filter(g=>g.p===null&&g.mode===22&&g.radiant.length===5&&g.dire.length===5).map(g=>({...g,q:sig(M.intercept+g.radiant.reduce((t,x)=>t+hw(x),0)-g.dire.reduce((t,x)=>t+hw(x),0)+g.radiant.reduce((t,x)=>t+g.dire.reduce((u,z)=>u+pw(x,z),0),0)+juntos(g.radiant)-juntos(g.dire))})).map(g=>({win:g.win,q:g.team==='radiant'?g.q:1-g.q})):[];
  const oh=old.filter(g=>(g.q>=.5)===!!g.win).length,of=old.filter(g=>g.q>=.5),oc=old.filter(g=>g.q<.5);
  const fav=pr.filter(g=>g.p>=.5),con=pr.filter(g=>g.p<.5),sum=l=>l.reduce((t,g)=>t+g.win,0);
  const agg=pick=>{const m={};for(const g of done)for(const id of pick(g)){const x=m[id]=m[id]||{id,g:0,w:0};x.g++;x.w+=g.win}return Object.values(m).filter(x=>by[x.id])};
  const mis=agg(g=>g.own?[g.own]:[]).sort((a,b)=>b.g-a.g||b.w-a.w).slice(0,6);
  const riv=agg(g=>g.team==='radiant'?g.dire:g.radiant).filter(x=>x.g>=(done.length>=100?8:3)&&x.w/x.g<.5).sort((a,b)=>a.w/a.g-b.w/b.g||b.g-a.g).slice(0,6);
  const row=x=>fila(by[x.id],share(x.w,x.g),x.w/x.g>=.5?'w':'x',`Ganaste ${x.w} de ${x.g}`);
  const vl=done.slice(0,ven),vw=sum(vl),va=done.slice(ven,2*ven),vp=vl.length?vw/vl.length:0,vd=va.length===vl.length&&vl.length>=10?Math.round(vp*100)-Math.round(sum(va)/va.length*100):null;
  box.innerHTML=`<div class="fila"><div class="seg" role="group" aria-label="Qué mirar">${SUBS.map(([k,n])=>`<button data-sub="${k}">${n}</button>`).join('')}</div><div class="aire"></div><div class="ctl vens" role="group" aria-label="Cuántas partidas mirar">${[20,50,100].map(n=>`<button data-ven="${n}" aria-pressed="${ven===n}">Últimas ${n}</button>`).join('')}</div></div>
  <div class="sub" data-s="res">
    <div class="p21"><section class="panel" id="prNota"></section>
    <section class="panel vic"><div class="tit"><h2>Victorias</h2>${vd===null?'':`<span class="${vd>0?'w':vd<0?'x':''}">${vd>0?'+':vd<0?'−':''}${Math.abs(vd)} puntos</span>`}</div><div class="aro" role="img" aria-label="${vw} ganadas de ${vl.length}"><svg viewBox="0 0 120 120"><circle cx="60" cy="60" r="52"/><circle class="v" cx="60" cy="60" r="52" pathLength="100" stroke-dasharray="${(vp*100).toFixed(1)} 100"/></svg><strong>${vl.length?share(vw,vl.length):'–'}</strong></div><div class="fila"><span class="w">${vw} ganadas</span><div class="aire"></div><span class="x">${vl.length-vw} perdidas</span></div><p class="note">${vl.length<ven?`Solo hay ${vl.length} con resultado.`:`En tus últimas ${vl.length} con resultado.`}${done.length>vl.length?` En total, ${w} de ${done.length}.`:''}</p></section></div>
    <section class="panel" id="prPri" hidden></section>
    <div class="dos"><section class="panel"><h2>Tus héroes</h2><p class="note">Los que más juegas, en ${done.length} partidas con resultado.</p>${mis.map(row).join('')||'<p class="note">Aún sin datos.</p>'}</section>
    <section class="panel"><h2>Rivales que más te ganan</h2><p class="note">Tus victorias cuando están en el otro equipo.</p>${riv.map(row).join('')||'<p class="note">Aparecen cuando te hayas cruzado varias veces con un héroe.</p>'}</section></div>
    <section class="panel" id="prRep" hidden></section>
    <section class="panel" id="poolBox"></section>
    <section class="panel"><h2>¿Acierta el modelo contigo?</h2>${pr.length?`<div class="nums"><div><b>${share(hit,pr.length)}</b><small>acertó: ${hit} de ${pr.length} partidas</small></div><div><b>${fav.length?`${sum(fav)} de ${fav.length}`:'–'}</b><small>ganadas cuando te daba ventaja</small></div><div><b>${con.length?`${sum(con)} de ${con.length}`:'–'}</b><small>ganadas cuando te daba desventaja</small></div></div>${pr.length<30?`<p class="note">Con ${pr.length} ${pr.length===1?'partida':'partidas'}, el acierto todavía es casi suerte: desde unas 30 empieza a decir algo.</p>`:''}`:'<p>Desde tu próxima partida con Draftor abierto, aquí verás cuántas veces acierta.</p>'}
    ${old.length?`<p>En tus ${old.length} partidas All Pick de antes, el modelo de hoy habría acertado <b>${oh}</b> (${share(oh,old.length)}). Ganaste ${of.length?`${share(sum(of),of.length)} de las ${of.length} donde te veía con ventaja`:'0 con ventaja'} y ${oc.length?`${share(sum(oc),oc.length)} de las ${oc.length} donde te veía en desventaja`:'0 en desventaja'}.</p><p class="note">Es un cálculo hacia atrás, no lo que te dijo Draftor antes de jugar. Si los dos últimos porcentajes son parecidos, el draft no está decidiendo tus partidas.</p>`:''}</section>
  </div>
  <div class="sub p12" data-s="part">
    <section class="panel" id="partidas"><div class="ctl">
      <select data-f="own" aria-label="Héroe"><option value="">Héroe: todos</option>${[...new Set(HG.map(g=>g.own).filter(i=>by[i]))].sort((a,b)=>by[a].localized_name.localeCompare(by[b].localized_name)).map(i=>`<option value="${i}" ${fil.own===String(i)?'selected':''}>${esc(by[i].localized_name)}</option>`).join('')}</select>
      <select data-f="win" aria-label="Resultado"><option value="">Resultado</option><option value="1" ${fil.win==='1'?'selected':''}>Ganadas</option><option value="0" ${fil.win==='0'?'selected':''}>Perdidas</option></select>
      <select data-f="rol" aria-label="Rol"><option value="">Rol</option>${['core','support'].map(x=>`<option ${fil.rol===x?'selected':''}>${x}</option>`).join('')}</select></div>
      <div id="lista"></div><div class="note"><a href="gsi/history" download="historial-dota.json">Descargar una copia del historial</a></div></section>
    <section class="panel" id="notaBox"></section></div>`;
  verSub();lista();progreso();if(subH==='part')muestraPart();
}
const muestraPart=()=>{const p=HG.find(g=>g.id===notaId)||HG.find(conNota);if(p)verNota(p);else $('notaBox').innerHTML='<div class="vacia"><h2>Aquí sale tu nota</h2><p>Termina una partida con Dota conectado y Draftor la compara con lo normal para tu héroe y tu medalla.</p></div>'};
$('vHist').addEventListener('click',async e=>{
  const b=e.target.closest('button');
  if(!b){const g=e.target.closest('.g');if(g){verNota(HG.find(x=>x.id===g.dataset.m));if(matchMedia('(max-width:900px)').matches)MAIN.scrollTop=0}return}
  if('otra' in b.dataset)return loadHist();if(b.dataset.he||b.dataset.ir)return;
  if(b.dataset.sub){verSub(b.dataset.sub);if(subH==='part')muestraPart();return}
  if(b.dataset.ven){ven=+b.dataset.ven;S.set('ven',ven);return renderHist()}
  if('pl' in b.dataset){
    if(pool.size&&!b.dataset.ok&&!(poolIds.every(i=>pool.has(i))&&pool.size===poolIds.length)){b.dataset.ok=1;b.textContent=`Reemplaza tus ${pool.size} actuales. Pulsa otra vez`;return}
    pool=new Set(poolIds);S.set('pool',[...pool]);b.textContent='Listo: ya es tu pool';render();return}
  if(b.dataset.r){const id=b.closest('[data-rol]').dataset.rol;S.set('rol'+id,b.dataset.r);await verNota(HG.find(g=>g.id===id));return progreso()}
  if(!b.closest('.g'))return;const id=b.closest('.g').dataset.m;
  if('del' in b.dataset&&!b.dataset.ok){b.dataset.ok=1;b.textContent='¿Borrar? Pulsa otra vez';return}
  try{await ('del' in b.dataset?post('gsi/forget',{match_id:id}):post('gsi/result',{match_id:id,win:b.dataset.w==='1'}))}catch(x){}
  loadHist();
});
