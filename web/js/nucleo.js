// Datos, modelo y cálculos. No dibuja pantallas: eso está en los demás archivos de js/
const API='https://api.opendota.com/api', CDN='https://cdn.cloudflare.steamstatic.com';
const S={get(k,d){try{const v=localStorage.getItem(k);return v?JSON.parse(v):d}catch(e){return d}},set(k,v){try{localStorage.setItem(k,JSON.stringify(v))}catch(e){}}};
const $=id=>document.getElementById(id);
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const ROLES={Carry:'Carry',Support:'Support',Initiator:'Iniciador',Disabler:'Disabler',Nuker:'Nuker',Durable:'Tanque',Escape:'Escape',Pusher:'Pusher'};
const KEY=['Carry','Support','Initiator','Disabler','Durable'];
const ALIAS={am:'anti-mage',aa:'ancient apparition',ab:'abaddon',alch:'alchemist',aw:'arc warden',axe:'axe',bb:'bristleback',bh:'bounty hunter',bm:'beastmaster',bs:'bloodseeker',bat:'batrider',brew:'brewmaster',bane:'bane',cent:'centaur warrunner',ck:'chaos knight',cm:'crystal maiden',clock:'clockwerk',clink:'clinkz',dawn:'dawnbreaker',dk:'dragon knight',dp:'death prophet',ds:'dark seer',dw:'dark willow',drow:'drow ranger',dazz:'dazzle',disr:'disruptor',ench:'enchantress',ember:'ember spirit',earth:'earth spirit',es:'earthshaker',et:'elder titan',enig:'enigma',fv:'faceless void',void:'faceless void',gyro:'gyrocopter',grim:'grimstroke',hood:'hoodwink',huskar:'huskar',invo:'invoker',io:'io',jakiro:'jakiro',jugg:'juggernaut',kotl:'keeper of the light',kunk:'kunkka',lc:'legion commander',ld:'lone druid',lesh:'leshrac',lich:'lich',ls:'lifestealer',lina:'lina',lion:'lion',luna:'luna',lyc:'lycan',mag:'magnus',mars:'mars',medu:'medusa',dusa:'medusa',meepo:'meepo',mk:'monkey king',mirana:'mirana',potm:'mirana',morph:'morphling',muerta:'muerta',naga:'naga siren',np:"nature's prophet",furion:"nature's prophet",nec:'necrophos',necro:'necrophos',ns:'night stalker',nyx:'nyx assassin',od:'outworld devourer',ogre:'ogre magi',omni:'omniknight',oracle:'oracle',pa:'phantom assassin',pl:'phantom lancer',pango:'pangolier',phx:'phoenix',primal:'primal beast',pb:'primal beast',pudge:'pudge',pugna:'pugna',qop:'queen of pain',razor:'razor',riki:'riki',rubick:'rubick',sb:'spirit breaker',bara:'spirit breaker',sd:'shadow demon',sf:'shadow fiend',sk:'sand king',ss:'shadow shaman',rhasta:'shadow shaman',sil:'silencer',sky:'skywrath mage',slardar:'slardar',slark:'slark',snap:'snapfire',sniper:'sniper',spec:'spectre',storm:'storm spirit',sven:'sven',ta:'templar assassin',tb:'terrorblade',techies:'techies',tide:'tidehunter',timber:'timbersaw',tinker:'tinker',tiny:'tiny',treant:'treant protector',troll:'troll warlord',tusk:'tusk',ug:'underlord',under:'underlord',undying:'undying',ursa:'ursa',vs:'vengeful spirit',venge:'vengeful spirit',veno:'venomancer',viper:'viper',visage:'visage',voids:'void spirit',wd:'witch doctor',wk:'wraith king',wl:'warlock',ww:'winter wyvern',wr:'windranger',weaver:'weaver',zeus:'zeus',marci:'marci',ring:'ring master',kez:'kez',chen:'chen',doom:'doom'};
const norm=t=>t.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/[^a-z0-9 ]/g,'');
// Puntaje de coincidencia: abreviatura exacta > iniciales > empieza igual > alguna palabra empieza igual > contiene
function score(h,q){
  q=norm(q).trim();if(!q)return 1;
  if(/^\d+$/.test(q))return String(h.id)===q?100:0; // por ID
  const n=norm(h.localized_name),ini=n.split(' ').map(w=>w[0]).join('');
  const al=ALIAS[q.replace(/ /g,'')];
  if(al&&norm(al)===n)return 100;
  if(n===q)return 95;
  if(ini===q)return 80;
  if(n.startsWith(q))return 70;
  if(n.split(' ').some(w=>w.startsWith(q)))return 60;
  if(n.replace(/ /g,'').includes(q.replace(/ /g,'')))return 40;
  if(Object.entries(ALIAS).some(([k,v])=>k.startsWith(q)&&norm(v)===n))return 30;
  return 0;
}
function best(q,skipUsed){
  const used=new Set([...st.a,...st.e,...st.b]);
  let b=null,bs=0;
  for(const h of H){if(skipUsed&&used.has(h.id))continue;const s=score(h,q);if(s>bs){bs=s;b=h}}
  return b;
}

const APP=matchMedia('(min-width:900px) and (min-height:520px)'); // ventana de escritorio: paneles fijos, sin desplazar la página
let H=[],by={},mu={},st=S.get('draft',{a:[],e:[],b:[]}),hist=[],role=null,onlyPool=false,fresh=false;
let br=S.get('br','5'),pool=new Set(S.get('pool',[])),acc=S.get('acc',null),side=S.get('side','0'),M=null,oldModel=false,mine={};
let HG=[],hist2mine={},TH={},pop={},apodo='',cuentaOk=null;
let PO={},pos=S.get('pos','mis'),posAuto=false,posMano=false,libres=[],live=null;
let own=S.get('own',0),auto=S.get('auto',{}),ign=new Set(S.get('ign',[])),lastMatch=S.get('match','');
// own: tu héroe · auto: id→equipo puesto por el lector · ign: los que quitaste a mano y el lector no debe reponer
for(const k of ['heroStats','cItems','it2'])try{localStorage.removeItem(k)}catch(e){}
$('br').value=br;$('acc').value=acc||'';$('side').value=side;

const msg=t=>{$('st').textContent=t;$('st').classList.toggle('listo',H.length>0&&t===status())};
async function cached(key,url,ttl,slim){
  const c=S.get(key);
  if(!fresh&&c&&Date.now()-c.t<ttl)return c.d;
  try{
    const r=await fetch(url);
    if(r.status===429)throw new Error('OpenDota limitó las peticiones (429). Espera un minuto.');
    if(!r.ok)throw new Error('OpenDota respondió '+r.status);
    let d=await r.json();if(slim)d=slim(d);
    S.set(key,{t:Date.now(),d});return d;
  }catch(e){if(c)return c.d;throw e} // mejor datos de ayer que ninguno
}
const slimHeroes=l=>l.map(h=>{const o={};for(const k of ['id','name','localized_name','primary_attr','roles','img'])o[k]=h[k];for(let i=1;i<9;i++){o[i+'_pick']=h[i+'_pick'];o[i+'_win']=h[i+'_win']}return o});
const slimItems=d=>Object.fromEntries(Object.entries(d).map(([k,v])=>[k,{dname:v.dname,img:v.img,qual:v.qual,cost:v.cost,comp:v.components||undefined}]));
// Las imágenes de Dota son de Valve. Si se apagan en Ajustes, cada cosa lleva una ficha propia con sus iniciales
const arte=S.get('arte',true),TONOS=['#2F6B5C','#6E5526','#4A4580','#74404A','#2F5A80','#5C5A30'];
function ficha(n){
  n=String(n||'?').replace(/_/g,' ').trim();const p=n.split(/[\s-]+/),t=(p.length>1?p.map(w=>w[0]).join('').slice(0,3):n.slice(0,3)).toUpperCase().replace(/[<>&]/g,'');
  const c=TONOS[[...n].reduce((a,x)=>(a*31+x.charCodeAt(0))%997,7)%TONOS.length];
  return 'data:image/svg+xml,'+encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 72"><path fill="${c}" d="M0 0h128v72H0z"/><path fill="#0A0D13" opacity=".28" d="M128 0v72H76L102 0z"/><text x="64" y="50" text-anchor="middle" font-family="Arial Narrow,Arial,sans-serif" font-weight="700" font-size="40" fill="#F5F6FA">${t}</text></svg>`);
}
const pic=(r,n)=>!arte?ficha(n):r?CDN+r:'';
const picD=(r,n)=>pic('/apps/dota2/images/dota_react/'+r+'.png',n||r.split('/').pop());
$('arte').checked=arte;$('arte').addEventListener('change',e=>{S.set('arte',e.target.checked);location.reload()});
// Retratos propios (web/assets/draftor). El programa de escritorio dice cuáles trae; sin ellos, como en el servidor, se usan los
// de Dota. El lector de pantalla no pasa por aquí: compara siempre con los de Valve.
const RET=window.RETRATOS&&RETRATOS.length?new Set(RETRATOS):null,ESCENAS=new Set(window.ESCENAS_ID||[]);
const img=(h,formato)=>{
  if(!h)return '';
  if(!arte||RET&&!RET.has(h.id))return ficha(h.localized_name);
  return RET?`assets/draftor/${['avatars','covers'].includes(formato)?formato:'heroes'}/${h.id}.webp`:h.img?CDN+h.img:'';
};
const escena=h=>arte&&RET&&ESCENAS.has(h.id)?`assets/draftor/escenas/${h.id}.webp`:img(h,'covers');
const wr=h=>{const p=h[br+'_pick'],w=h[br+'_win'];return p?w/p:.5};
const dec=x=>x.toFixed(1).replace('.',',');
const pct=x=>(x>=0?'+':'-')+dec(Math.abs(x*100));

async function loadMU(id){
  if(mu[id])return;
  const d=await cached('mu'+id,`${API}/heroes/${id}/matchups`,864e5);
  const m={};for(const r of d)m[r.hero_id]={g:r.games_played,w:r.wins};mu[id]=m;
}
async function ensure(){
  if(M)return;
  const ids=[...st.a,...st.e].filter(id=>!mu[id]);
  if(!ids.length)return;
  msg('Descargando matchups…');
  try{for(const id of ids)await loadMU(id);msg(status())}
  catch(e){msg('Error: '+e.message)}
  render();
}
const status=()=>`${H.length} héroes · rango ${$('br').selectedOptions[0].textContent} · ${M?'modelo entrenado':oldModel?'modelo viejo descartado (mezclaba eventos y Turbo): se usan winrates mientras se reentrena':'sin modelo todavía: se usan winrates de OpenDota'}`;

const sig=x=>1/(1+Math.exp(-x));
const hw=id=>M&&M.hero[id]||0;
function pw(x,y){if(!M||x===y)return 0;return x<y?(M.pair[x+'_'+y]||0):-(M.pair[y+'_'+x]||0)}
const aw=(x,y)=>M&&M.ally&&x!==y?M.ally[Math.min(x,y)+'_'+Math.max(x,y)]||0:0; // cuánto suman dos héroes en el mismo equipo
const juntos=t=>t.reduce((s,x,i)=>s+t.slice(i+1).reduce((r,y)=>r+aw(x,y),0),0);
function logit(a,e){let L=(+side)*(M?M.intercept:0);for(const x of a)L+=hw(x);for(const z of e)L-=hw(z);for(const x of a)for(const z of e)L+=pw(x,z);return L+juntos(a)-juntos(e)}
// Tu rendimiento con un héroe: con pocas partidas casi no pesa (cuenta como si sumaras 100 parejas)
// Si OpenDota ve tu perfil privado, sirve el historial propio
const myGames=()=>Object.keys(mine).length?mine:hist2mine;
function me(id){const r=myGames()[id];if(!r||!r.g)return 0;const p=(r.w+50)/(r.g+100);return Math.log(p/(1-p))}
async function loadMe(){
  mine={};apodo='';cuentaOk=null;$('me').textContent='';
  if(!acc){cuentaOk='sin';return render()}
  try{
    const [p,hs]=await Promise.all([cached('p'+acc,`${API}/players/${acc}`,216e5),cached('ph'+acc,`${API}/players/${acc}/heroes?date=365`,216e5)]);
    for(const r of hs)if(r.games)mine[+r.hero_id]={g:r.games,w:r.win};
    const n=p.profile&&p.profile.personaname;apodo=n||'';
    cuentaOk=Object.keys(mine).length?'ok':'privada';
    if(!n&&!hs.length){$('me').textContent='No hay datos de esa cuenta. Activa “Expose Public Match Data” en Dota 2 y espera a jugar unas partidas.';return render()}
    if(!Object.keys(mine).length)try{localStorage.removeItem('ph'+acc);localStorage.removeItem('p'+acc)}catch(e){} // perfil privado: se vuelve a mirar en la próxima visita
    const tot=Object.values(mine).reduce((s,r)=>s+r.g,0);
    $('me').textContent=`Jugando como ${n||acc}${p.rank_tier?' · medalla '+$('br').options[Math.min(8,Math.floor(p.rank_tier/10))-1].textContent:''} · ${tot} partidas en el último año con ${Object.keys(mine).length} héroes`;
    if(p.rank_tier&&S.get('br',null)===null){br=String(Math.min(8,Math.floor(p.rank_tier/10)));$('br').value=br;msg(status())}
  }catch(e){cuentaOk='error';$('me').textContent='No se pudieron leer tus partidas: '+e.message}
  render();
}
async function loadModel(){
  try{const r=await fetch('model.json',{cache:'no-cache'});if(r.ok){const m=await r.json();oldModel=m.v!==2;M=oldModel?null:m}}catch(e){M=null}
}

// Ventaja de c contra e, por encima de lo esperado según sus winrates base. Suaviza muestras pequeñas.
function adv(c,e){
  let g,w;
  if(mu[e]&&mu[e][c]){g=mu[e][c].g;w=g-mu[e][c].w}
  else if(mu[c]&&mu[c][e]){g=mu[c][e].g;w=mu[c][e].w}
  else return 0;
  const exp=Math.min(.7,Math.max(.3,.5+wr(by[c])-wr(by[e])));
  const k=40;
  return (w+k*exp)/(g+k)-exp;
}
function missing(team){
  const have=new Set(team.flatMap(id=>by[id].roles));
  return KEY.filter(r=>!have.has(r));
}
// Posiciones: 'mis' son offlane, support y hard support; las demás, un toque
const POS={mis:['Mis 3 posiciones',[3,4,5]],3:['Offlane',[3]],4:['Support',[4]],5:['Hard support',[5]],1:['Carry',[1]],2:['Mid',[2]],all:['Todas',null]};
const plays=(id,w=(POS[pos]||POS.mis)[1])=>{return !w||!PO[id]||PO[id].some(p=>w.includes(p))};
// Qué banear: héroes que salen seguido en tu rango y bajan más tu probabilidad con los héroes que juegas
function banList(){
  const g=myGames();
  let mios=(pool.size?[...pool]:Object.entries(g).filter(([,r])=>r.g>=3).map(([id])=>+id)).filter(id=>by[id]);
  const enPos=mios.filter(id=>plays(id));if(enPos.length>=3)mios=enPos;
  if(mios.length<3)return {l:[],n:mios.length};
  const used=new Set([...st.a,...st.e,...st.b]),tot=H.reduce((t,h)=>t+(h[br+'_pick']||0),0),riv={};
  for(const m of HG||[])if(m.win!==null)for(const id of m.team==='radiant'?m.dire:m.radiant){const x=riv[id]=riv[id]||{g:0,w:0};x.g++;x.w+=m.win}
  const lg=id=>{const p=Math.min(.7,Math.max(.3,wr(by[id])));return Math.log(p/(1-p))};
  const l=H.filter(h=>!used.has(h.id)&&!mios.includes(h.id)&&!pool.has(h.id)).map(h=>{
    const sale=tot?(h[br+'_pick']||0)/tot*10:0; // cuántas partidas de cada una lo tienen
    const baja=mios.reduce((t,p)=>t+(M?sig(hw(h.id)-pw(p,h.id)):sig(lg(h.id))),0)/mios.length-.5;
    return {h,sale,baja,v:sale*baja,r:riv[h.id]};
  }).filter(x=>x.baja>0).sort((x,y)=>y.v-x.v).slice(0,6);
  return {l,n:mios.length};
}
const SIN='onerror="this.onerror=null;this.src=ficha(this.dataset.n)"'; // si falta la imagen, iniciales
const foto=(h,formato)=>`<img src="${esc(img(h,formato))}" alt="" data-n="${esc((h||{}).localized_name||'')}" ${SIN}>`;
const enCien=x=>x>=.095?`Sale en ${Math.round(x*10)} de cada 10 partidas`:'Sale en menos de 1 de cada 10';
let dVer='ban'; // antes del primer pick: mirar bans o picks
$('dSeg').addEventListener('click',e=>{const b=e.target.closest('button');if(b){dVer=b.dataset.dv;render()}});
function renderBans(){
  const box=$('bans'),libre=!st.a.length&&!st.e.length&&H.length>0,{l,n}=libre?banList():{l:[],n:0};
  $('dSeg').hidden=!libre;const ban=libre&&dVer==='ban';document.querySelectorAll('#dSeg button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.dv===dVer));
  document.body.classList.toggle('baneo',ban);
  if(!ban){box.innerHTML='';return}
  box.innerHTML=l.length?`<div class="its">${l.slice(0,5).map(x=>`<button class="it" data-id="${x.h.id}">${foto(x.h)}<span><b>${esc(x.h.localized_name)}</b><small>Te quita ${dec(x.baja*100)} puntos</small><small>${enCien(x.sale)}</small>${x.r&&x.r.g>=5?`<small>Le has ganado ${x.r.w} de ${x.r.g}</small>`:''}</span></button>`).join('')}</div><div class="note">Calculado para ${pool.size?'tu pool':'los héroes que más juegas'} (${n}). Púlsalo cuando quede baneado.</div>`:`<div class="vacia">Marca al menos 3 héroes en tu pool para saber qué te conviene banear. <button data-dpool>Editar mi pool</button></div>`;
}
// Aviso corto abajo; con «Deshacer» si lo que hiciste se puede deshacer
let tosT=0,tosF=null;
function tostada(t,f){const b=$('tostada');clearTimeout(tosT);tosF=f||null;b.firstElementChild.textContent=t;b.lastElementChild.hidden=!f;b.hidden=false;tosT=setTimeout(()=>{b.hidden=true},f?7000:4500)}
$('tostada').lastElementChild.addEventListener('click',()=>{$('tostada').hidden=true;if(tosF)tosF()});
const conDeshacer=t=>{const u=hist[hist.length-1];tostada(t,()=>{if(hist[hist.length-1]===u)undo()})}; // si ya pasó otra cosa, no se toca
// Escribe solo si cambió: así las imágenes no parpadean
const pinta=(el,h)=>{if(el._h!==h){el.innerHTML=h;el._h=h}};
function suggest(todos){
  if(st.a.length>=5)return [];
  const used=new Set([...st.a,...st.e,...st.b]),miss=st.a.length?missing(st.a):[],now=predict();
  // Mientras no tengas héroe, las sugerencias son para ti y cuenta tu historial; después son para tu equipo.
  const mio=st.a.includes(own)?()=>0:me;
  // con tu héroe elegido, lo que falta es de tus compañeros: sus posiciones, si el lector las leyó
  const mia=st.a.includes(own),falta=libres.length?libres:null;
  return H.filter(h=>!used.has(h.id)&&(mia?plays(h.id,falta):plays(h.id))&&(!role||h.roles.includes(role))&&(!onlyPool||pool.has(h.id))).map(h=>{
    const fill=h.roles.filter(r=>miss.includes(r)),a=[...st.a,h.id];
    let s,base,vs,con=[];
    if(M){
      base=sig(hw(h.id))-.5;vs=st.e.map(e=>({e,a:sig(pw(h.id,e))-.5}));con=st.a.map(e=>({e,a:sig(aw(h.id,e))-.5}));
      s=sig(logit(a,st.e)+me(own)*st.a.includes(own)+mio(h.id))-now;
    }else{
      base=wr(h)-.5;vs=st.e.map(e=>({e,a:adv(h.id,e)}));
      s=base+vs.reduce((t,x)=>t+x.a,0)/2+sig(mio(h.id))-.5;
    }
    return {h,s:s+fill.length*.004,base,vs,con,fill};
  }).sort((x,y)=>y.s-x.s).slice(0,todos?999:10);
}
function predict(A=st.a,E=st.e,mi=own){
  const yo=A.includes(mi)?me(mi):0; // tu historial solo cuenta para tu héroe, no para el de tus compañeros
  let L;
  if(M)L=logit(A,E);
  else{
    L=0;const lo=id=>{const p=Math.min(.7,Math.max(.3,wr(by[id])));return Math.log(p/(1-p))};
    for(const a of A)L+=lo(a);for(const e of E)L-=lo(e);
    for(const a of A)for(const e of E)L+=2*adv(a,e);
  }
  return Math.min(.95,Math.max(.05,sig(L+yo)));
}

