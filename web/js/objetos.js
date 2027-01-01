let view='inicio',IT={},IID={},patch='',ih=null;
const PH=[['start_game_items','Inicio'],['early_game_items','Early (0–10 min)'],['mid_game_items','Mid (10–25 min)'],['late_game_items','Late (25+ min)']];
async function loadItemsMeta(){
  if(Object.keys(IT).length)return;
  const [items,ids,pat]=await Promise.all([cached('it3',`${API}/constants/items`,6048e5,slimItems),cached('cIds',`${API}/constants/item_ids`,6048e5),cached('cPatch',`${API}/constants/patch`,864e5)]);
  IT=items;IID=ids;const l=pat[pat.length-1];patch=l?l.name:'';
}
const loadTiempos=id=>cached('tm'+id,`${API}/scenarios/itemTimings?hero_id=${id}`,6048e5,l=>l.map(r=>[r.item,r.time,+r.games])).then(l=>{tiempos[id]=l}).catch(()=>{tiempos[id]=[]});
async function loadPop(id){
  const [d]=await Promise.all([cached('ip'+id,`${API}/heroes/${id}/itemPopularity`,864e5),
    loadTiempos(id)]);
  return pop[id]=d;
}
// --- Habilidades: el orden más común en tu rango (habilidades.json, lo arma habilidades.py en el servidor) ---
const NIVELES_H=[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,20];
let HAB={},nivel=null,nivelT=0;
// Con tu posición se usa el orden de core o de support; sin ella o con pocos datos, el de todos
function habDe(id,p=+pos){
  const d=HAB[id];if(!d)return null;
  const rol=p>=4?'support':p>=1?'core':'todos',x=d[rol]||d.todos||d.core||d.support;
  return x&&x.o.length?{...x,rol:d[rol]&&rol!=='todos'?rol:'',ab:d.ab,tal:d.tal}:null;
}
// Lo que ya subiste, según Dota: nivel de cada habilidad del orden y cuántos talentos. null = no se sabe
let habs=null,tals=null;
function subido(x){
  if(!habs)return null;
  const v=x.ab.map(([,img])=>{const k=(/abilities\/([a-z0-9_]+)\.png/.exec(img||'')||[])[1],h=habs.find(z=>z[0]===k);return h?[h[1],h[2]]:[0,false]});
  const lv=v.map(z=>z[0]),n=lv.reduce((a,b)=>a+b,0);
  return n||nivel<3?{lv,ult:v.map((z,i)=>z[1]||i===x.ab.length-1&&!habs.some(h=>h[2])),n,tal:tals||0}:null;
}
function falta(x,u,N){ // el primer punto del orden que te falta y que se puede subir en el nivel N
  const w=u.ult.findIndex(Boolean),k0=x.o.findIndex((a,k)=>a===w&&x.o.slice(0,k+1).filter(b=>b===w).length>u.lv[w]);
  if(k0>=0&&NIVELES_H[k0]<=N&&u.lv[w]<Math.floor(N/6))return k0; // la ulti atrasada va primero
  const c={};
  for(let k=0;k<x.o.length;k++){
    const a=x.o[k];c[a]=(c[a]||0)+1;
    if(a<0){if(c[a]>u.tal&&N>=[10,15,20,25][u.tal])return k;continue}
    if(c[a]>u.lv[a]&&(u.ult[a]?u.lv[a]<Math.floor(N/6):u.lv[a]<Math.min(4,Math.ceil(N/2))))return k;
  }
  return -1;
}
function toca(id){ // qué subir: lo que de verdad te falta o, si Dota no dice qué subiste, lo de tu nivel
  const x=habDe(id);if(!x||!nivel)return null;
  const nom=k=>x.o[k]===undefined?'':x.o[k]<0?'un talento':x.ab[x.o[k]][0],img=k=>x.o[k]<0?'':x.ab[x.o[k]][1],u=subido(x);
  if(u){
    const ya=u.n+u.tal<NIVELES_H.filter(n=>n<=nivel).length,N=ya?nivel:NIVELES_H.find(n=>n>nivel);if(!N)return null;
    const i=falta(x,u,N);if(i<0)return null;
    const c={},hechos=x.o.map(a=>(c[a]=(c[a]||0)+1)<=(a<0?u.tal:u.lv[a])),d={...u,lv:[...u.lv]};
    if(x.o[i]<0)d.tal++;else d.lv[x.o[i]]++;
    const j=falta(x,d,NIVELES_H.find(n=>n>N)||N);
    return {i,n:N,ya,nuevo:ya,nom:nom(i),sig:j<0?'':nom(j),img:img(i),hechos};
  }
  const i=NIVELES_H.findIndex(n=>n>=nivel);if(i<0||i>=x.o.length)return null;
  return {i,n:NIVELES_H[i],ya:NIVELES_H[i]===nivel,nuevo:NIVELES_H[i]===nivel&&Date.now()-nivelT<2e4,nom:nom(i),sig:nom(i+1),img:img(i)};
}
function habHtml(id,i=-1,hechos){
  const x=habDe(id);if(!x)return '';
  const max=[...new Set([...x.o].filter(a=>a>=0&&x.o.filter(b=>b===a).length>=4))].sort((a,b)=>x.o.lastIndexOf(a)-x.o.lastIndexOf(b)).map(a=>x.ab[a][0]);
  const pico=t=>`<img src="${esc(pic(t[1],t[0]))}" alt="${esc(t[0])}" data-i="${esc(t[0].split(' ').map(w=>w[0]).join('').slice(0,2))}" onerror="const i=document.createElement('i');i.textContent=this.dataset.i;this.replaceWith(i)">`;
  return `<div class="hb">${x.o.map((a,k)=>`<span class="${k===i?'toca':(hechos?hechos[k]:k<i)?'hecho':''}" title="Nivel ${NIVELES_H[k]}: ${a<0?'talento':esc(x.ab[a][0])}">${a<0?'<i>T</i>':pico(x.ab[a])}${NIVELES_H[k]}</span>`).join('')}</div>
    ${max.length>1?`<div style="margin-top:10px">Al máximo: ${esc(max.join(', luego '))}.</div>`:''}
    <div class="tls">${x.tal.map((t,k)=>[t,[10,15,20,25][k]]).filter(([t])=>t.length===2).map(([t,n])=>{const [a,b]=[...t].sort((p,q)=>q[1]-p[1]);return `<div><strong>${n}</strong><span>${esc(a[0])}</span><span>${a[1]}%</span><span class="no">${esc(b[0])}</span><span class="no">${b[1]}%</span></div>`}).join('')}</div>
    <div class="note">Lo que más se sube con este héroe${x.rol?' de '+x.rol:''} en tu rango: ${num(x.n)} partidas. Es lo común, no siempre lo mejor.</div>`;
}
// --- Ruta de compra: los items grandes que más se compran con un héroe y en qué minuto (OpenDota, todas las medallas) ---
let tiempos={};
const CORTES=[240,450,600,720,900,1200,1500,1800]; // OpenDota agrupa así los segundos y no mira después del minuto 30
const SUELTOS=['blink','ghost','aghanims_shard'],INTERMEDIOS=['pers','soul_booster','sange','yasha','kaya'];
const BOTAS=['phase_boots','power_treads','arcane_boots','tranquil_boots','travel_boots','travel_boots_2','guardian_greaves','boots_of_bearing'];
function minuto(f,q){ // f: compras en cada tramo; en qué segundo cae la fracción q
  let r=f.reduce((a,b)=>a+b,0)*q;
  for(let i=0;i<f.length;i++){if(r<=f[i]&&f[i])return CORTES[i]+(CORTES[i+1]-CORTES[i])*r/f[i];r-=f[i]}
  return 1800;
}
function ruta(id){
  const m={};
  for(const [k,t,g] of tiempos[id]||[]){
    const it=IT[k],i=CORTES.indexOf(t)-1;
    if(i<0||!it||INTERMEDIOS.includes(k)||k.startsWith('recipe_')||(!(it.comp||[]).length&&!SUELTOS.includes(k)))continue;
    (m[k]=m[k]||[0,0,0,0,0,0,0])[i]+=g;
  }
  const l=Object.entries(m).map(([key,f])=>({key,it:IT[key],g:f.reduce((a,b)=>a+b,0),lo:minuto(f,.25),mid:minuto(f,.5),hi:minuto(f,.75)})).sort((a,b)=>b.g-a.g);
  const bota=l.find(x=>BOTAS.includes(x.key)),top=l.filter(x=>x.g>=25&&x.g>=l[0].g*.12&&(!BOTAS.includes(x.key)||x===bota)); // unas solas botas
  return top.slice(0,6).sort((a,b)=>a.mid-b.mid);
}
const cuando=x=>{const a=Math.round(x.lo/60),b=Math.round(x.hi/60);return b>=28?`desde el min ${a}`:a===b?`min ${a}`:`min ${a} a ${b}`};
const contiene=(k,parte)=>((IT[k]||{}).comp||[]).some(c=>c===parte||contiene(c,parte));
// Lo tienes si está en tu inventario, si ya lo convertiste en otro item o si llevas otras botas
const tiene=k=>!!live&&!!live.items&&live.items.some(i=>i===k||contiene(i,k)||(BOTAS.includes(k)&&BOTAS.includes(i)));
function rutaHtml(id,sig){
  const r=ruta(id);if(!r.length)return '';
  return `<div class="rt">${r.map(x=>{
    const ya=tiene(x.key),g=!ya&&live&&live.items&&x.key!=='aghanims_shard'?progress(x.key):null;
    return `<div class="${ya?'ya':sig===x.key?'sig':''}"><img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" data-n="${esc(x.it.dname||x.key)}" ${SIN}><p><b>${esc(x.it.dname||x.key)}</b>Normal: ${cuando(x)}${ya?'<br><span class="w">Ya lo tienes</span>':g?`<br>${g.left?`Te faltan ${num(g.left)}`:'<span class="w">Te alcanza ya</span>'}`:''}</p></div>`}).join('')}</div>`;
}
async function loadThreats(){
  try{const r=await fetch('habilidades.json',{cache:'no-cache'});if(r.ok)HAB=(await r.json()).heroes||{}}catch(e){}
  try{const r=await fetch('posiciones.json',{cache:'no-cache'});if(r.ok)PO=await r.json()}catch(e){}
  try{const r=await fetch('amenazas.json',{cache:'no-cache'});if(r.ok)TH=await r.json()}catch(e){}}

// --- Qué comprar contra estos enemigos ---
// Amenazas: amenazas.json, revisadas con los datos del parche. Reglas: qué amenaza responde cada item y cuánto.
const NEED={ctrl:['su control',1],magia:['su daño mágico',.7],fis:['su daño físico',.7],cura:['su curación',1.1],eva:['su evasión',1.6],inv:['sus invisibles',1.7],ilu:['sus ilusiones e invocaciones',1.1],unit:['sus hechizos dirigidos',1],dis:['sus silencios y raíces',.8],pas:['sus pasivas',.9],esc:['sus escapes',.8]};
const RULES={
  black_king_bar:[{ctrl:1,dis:.6,magia:.5},'Los hechizos no te afectan mientras dura'],
  pipe:[{magia:1},'Escudo mágico para todo el equipo'],
  eternal_shroud:[{magia:.8},'Resistes más cuanto más daño mágico recibes'],
  mage_slayer:[{magia:.75},'Al que golpeas le baja el daño de hechizos'],
  glimmer_cape:[{magia:.7},'Salva a un aliado: invisibilidad y barrera mágica'],
  sphere:[{unit:1.2},'Bloquea un hechizo dirigido cada cierto tiempo'],
  lotus_orb:[{unit:1,dis:.6},'Devuelve hechizos dirigidos y disipa'],
  manta:[{dis:1.2},'Disipa silencios y raíces de ti mismo'],
  cyclone:[{dis:1.1},'Te disipa y te vuelve invulnerable un momento'],
  spirit_vessel:[{cura:1.1},'Recorta la curación del objetivo'],
  skadi:[{cura:.9},'Tus golpes recortan su curación y lo frenan'],
  monkey_king_bar:[{eva:1.3},'Tus golpes atraviesan la evasión'],
  silver_edge:[{pas:1.2},'Apaga las pasivas del que golpeas'],
  dust:[{inv:1.2},'Revela a los invisibles cerca de ti'],
  ward_sentry:[{inv:1.1},'Visión de invisibles en una zona'],
  gem:[{inv:.9},'Visión de invisibles permanente; se cae si mueres'],
  heavens_halberd:[{fis:1},'Desarma a su golpeador'],
  ghost:[{fis:.9},'Inmune a golpes unos segundos'],
  shivas_guard:[{fis:.9},'Armadura y les baja la velocidad de ataque'],
  crimson_guard:[{fis:.7,ilu:.9},'Bloquea parte de cada golpe a todo el equipo'],
  blade_mail:[{fis:.65,magia:.3},'Les devuelve el daño que te hacen'],
  mjollnir:[{ilu:1.1},'Rayos que saltan entre varias unidades'],
  radiance:[{ilu:1},'Quema a todo lo que esté cerca'],
  orchid:[{esc:1},'Los silencia antes de que escapen'],
  sheepstick:[{esc:1.1},'Los convierte en animal: no escapan'],
  rod_of_atos:[{esc:.9},'Los deja enraizados para que no escapen']};
const CHEAP=['dust','ward_sentry','gem'];
// Qué tan usual es el item en tu héroe (0 a 1), según OpenDota
function usual(hero,key){
  const d=pop[hero];if(!d)return null;
  let m=0;
  for(const k of ['early_game_items','mid_game_items','late_game_items']){
    const e=Object.entries(d[k]||{}).filter(([i])=>IID[i]&&IT[IID[i]]&&IT[IID[i]].qual!=='consumable'&&!IID[i].startsWith('recipe_'));
    const max=Math.max(1,...e.map(x=>x[1])),f=e.find(([i])=>IID[i]===key);
    if(f)m=Math.max(m,f[1]/max);
  }
  return m;
}
function counters(hero){
  const out=[];
  for(const [key,[cov,why]] of Object.entries(RULES)){
    const it=IT[key];if(!it)continue; // si un parche lo quita, deja de salir
    let sum=0;const by2={};
    for(const e of st.e)for(const [tag,w,ab] of TH[e]||[])if(cov[tag]){
      const v=w*cov[tag]*NEED[tag][1];sum+=v;const b=by2[tag]=by2[tag]||{v:0,l:[]};b.v+=v;b.l.push([w,`${ab} (${by[e].localized_name})`]);
    }
    if(sum<1.8)continue; // amenaza menor: no amerita cambiar la compra
    const u=CHEAP.includes(key)?null:usual(hero,key),fit=u===null?1:u>=.25?1.35:u>=.08?1.1:u>=.02?.75:.35;
    const [tag,b]=Object.entries(by2).sort((x,y)=>y[1].v-x[1].v)[0];
    out.push({key,it,why,tag,u,s:sum*fit,src:b.l.sort((x,y)=>y[0]-x[0]).slice(0,3).map(x=>x[1])});
  }
  const n={};
  return out.sort((a,b)=>b.s-a.s).filter(x=>(n[x.tag]=(n[x.tag]||0)+1)<=2);
}
// Oro que falta para un item, descontando las piezas que ya tienes (cada una se usa una sola vez)
function owned(key,bag){
  const i=bag.indexOf(key);if(i>=0){bag.splice(i,1);return IT[key]?IT[key].cost||0:0}
  const rc='recipe_'+key,r=bag.indexOf(rc);let base=0;
  if(r>=0&&IT[rc]){bag.splice(r,1);base=IT[rc].cost||0}
  return base+((IT[key]||{}).comp||[]).reduce((t,c)=>t+(IT[c]?owned(c,bag):0),0);
}
function progress(key){
  if(!live||!live.items)return null;
  if(!CHEAP.includes(key)&&live.items.includes(key))return {have:true};
  const cost=IT[key].cost||0,pieces=owned(key,[...live.items]);
  return {have:false,pieces,left:Math.max(0,cost-pieces-(live.gold||0))};
}
// Lo que ya pusiste en piezas, tu oro y lo que falta, a escala del costo del item
function bolsa(x){
  const g=progress(x.key),c=x.it.cost;if(!g||g.have||!c)return '';
  const o=Math.max(0,Math.min(live.gold||0,c-g.pieces)),p=v=>(v/c*100).toFixed(1);
  return `<div class="oro3" aria-hidden="true"><i style="width:${p(Math.min(c,g.pieces))}%"></i><i style="width:${p(o)}%"></i></div><div class="ley"><span style="--c:var(--neu)">Piezas ${num(g.pieces)}</span><span style="--c:var(--acc)">Oro ${num(o)}</span><span style="--c:var(--line)">Falta ${num(g.left)}</span></div>`;
}
const progText=(x,g=progress(x.key))=>!g?`${num(x.it.cost||0)} de oro`:g.have?'<b class="w">Ya lo tienes</b>':(g.left?`Te faltan <b>${num(g.left)}</b> de oro`:'<b class="w">Te alcanza ya</b>')+(g.pieces?` · tienes piezas por ${num(g.pieces)}`:'');
const deQuien=x=>{const n=[...new Set(x.src.map(t=>(String(t).match(/\(([^)]+)\)$/)||[])[1]).filter(Boolean))];return n.length?' Contra '+esc(junta(n))+'.':''};
function vsHtml(list){
  if(live&&live.items)list=[...list].sort((a,b)=>!!progress(a.key).have-!!progress(b.key).have); // lo comprado, al final
  return `<div class="its">${list.map(x=>`<div class="it ${(progress(x.key)||{}).have?'have':''}"><img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" data-n="${esc(x.it.dname||x.key)}" ${SIN}><div><b>${esc(x.it.dname||x.key)}</b><small>${progText(x)}</small><small title="${esc(x.src.join(', '))}"><em>${esc(x.why)}.</em>${deQuien(x)}</small></div></div>`).join('')}</div>`;
}
let vsBusy=0;
function renderVs(){
  const full=st.a.length>=5,hero=view==='items'?ih:own;
  $('iVs').innerHTML='';$('sugVs').innerHTML='';$('avVs').innerHTML='';
  const box=view==='items'?$('iVs'):view==='avisos'?$('avVs'):full?$('sugVs'):null;
  if(!box||!H.length)return;
  if(view==='avisos'&&own&&!pop[own]&&!st.e.length){loadItemsMeta().then(()=>loadPop(own)).then(()=>renderAv()).catch(()=>{pop[own]={}});return}
  if(view==='items'&&(!ih||!st.e.length))return;
  if(!st.e.length){if(full)box.innerHTML='<div class="note">Cuando haya enemigos, aquí verás qué comprar contra ellos.</div>';return}
  if(!Object.keys(IT).length||(hero&&!pop[hero])){ // faltan datos: se piden una vez y se vuelve a pintar
    if(vsBusy===(hero||-1))return;
    vsBusy=hero||-1;
    Promise.all([loadItemsMeta(),hero?loadPop(hero).catch(()=>{pop[hero]={}}):0]).then(()=>{vsBusy=0;renderVs()})
      .catch(e=>{box.innerHTML='<div class="note">No se pudieron cargar los items: '+esc(e.message)+'</div>'});
    return;
  }
  const l=counters(hero).slice(0,view==='items'?8:6),who=hero&&by[hero]?' con '+esc(by[hero].localized_name):'';
  const body=l.length?vsHtml(l):'<div class="note">Ninguna amenaza pide un item especial: sigue tu compra normal.</div>';
  box.innerHTML=view==='items'
    ?`<section class="panel vs"><h2>Contra estos enemigos${who}</h2><div class="vsl">${body}</div><div class="note">Son opciones, no una lista para comprar entera: elige según quién te esté matando.</div></section>`
    :(view==='avisos'?'<h2>Qué comprar contra ellos</h2>':'')+body;
}

