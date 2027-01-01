// --- Avisos por voz: solo el reloj de la partida y tu propio oro ---
// id, nombre, detalle, encendido, primera vez, cada cuánto, última, segundos antes, qué dice
const AV=[
  ['agua','Runas de agua','2:00 y 4:00',1,120,120,240,20,'runas de agua'],
  ['poder','Runas de poder','Desde 6:00, cada 2 min, hasta 20:00',1,360,120,1200,20,'runa de poder'],
  ['oro','Runas de oro (bounty)','Cada 4 min, hasta 28:00',1,240,240,1680,20,'runas de oro'],
  ['sab','Sabiduría','Cada 7 min, con 30 segundos de anticipación',1,420,420,2520,30,'sabiduría'],
  ['stack','Stack','Cada minuto, de 1:55 a 14:55',1,115,60,895,15,'stack'],
  ['torm','Tormentor','El primero, a los 15:00, un minuto antes',1,900,900,900,60,'Tormentor'],
  ['loto','Lotos','Cada 3 min, hasta 18:00',0,180,180,1080,20,'lotos'],
  ['neu','Items neutrales','Cuando abre cada nivel: 15:00, 30:00 y 50:00',1,900,900,1800,20,'nuevo nivel de items neutrales'],
  ['neu4','Items neutrales','',1,3000,3000,3000,20,'último nivel de items neutrales'],
  ['cata','Catapulta','Cada 5 min; desde 30:00, cada 2:30',1,300,300,1500,20,'oleada con catapulta'],
  ['cata2','Catapulta','',1,1800,150,36000,20,'oleada con catapulta'],
  ['noche','Noche','Cada 5 minutos: noche a los 5:00, día a los 10:00…',1,300,600,36000,20,'llega la noche'],
  ['dia','Día','',1,600,600,36000,20,'llega el día']];
const DE={dia:'noche',neu4:'neu',cata2:'cata'}; // estos comparten el interruptor de otro
const CERCA={stack:20,cata:45,cata2:45,neu:120,neu4:120}; // en pantalla solo salen cuando ya casi tocan
const RUNA={agua:240,poder:36e3,oro:36e3,sab:36e3}; // sus contadores salen siempre; los límites de arriba son de la voz
// Los mismos símbolos que dibuja overlay.py: [color, dibujo de 128 x 128]
const SIMB={
  agua:['#4FA9E8','<path fill="#4FA9E8" d="M64 6C78 34 102 54 102 80a38 38 0 0 1-76 0C26 54 50 34 64 6z"/><path fill="#2F7FC0" d="M64 118a38 38 0 0 0 38-38c0-8-2-15-6-22 0 34-20 50-54 50 6 6 14 10 22 10z"/><ellipse fill="#CDEBFF" cx="50" cy="78" rx="8" ry="14" transform="rotate(18 50 78)"/>'],
  poder:['#E0684C','<path fill="#D9573F" d="M64 6l46 36-14 70H32L18 42z"/><path fill="#A93A2B" d="M110 42L96 112H64V98l26-36z"/><path fill="#FFD9A0" d="M64 26l26 36-26 36-26-36z"/><path fill="#FFF3DC" d="M64 26v72L38 62z"/>'],
  oro:['#FFC94A','<circle cx="64" cy="64" r="56" fill="#C98A1B"/><circle cx="64" cy="61" r="53" fill="#F0B338"/><circle cx="64" cy="61" r="40" fill="#FFE08A"/><path fill="#B87514" d="M64 34l21 27-21 27-21-27z"/><path fill="#E0A032" d="M64 34v54L43 61z"/>'],
  sab:['#A98BF0','<path fill="#A98BF0" d="M64 4l16 44 44 16-44 16-16 44-16-44L4 64l44-16z"/><path fill="#7F5FD0" d="M64 124l16-44 44-16H64z"/><circle cx="64" cy="64" r="13" fill="#F1EAFF"/>'],
  stack:['#5DB985','<path fill="#3E8F62" d="M64 66l52 26-52 26-52-26z"/><path fill="#5DB985" d="M64 38l52 26-52 26-52-26z"/><path fill="#A5E8BF" d="M64 10l52 26-52 26-52-26z"/>'],
  torm:['#58C7C9','<path fill="#BDF3F0" d="M64 8l48 26-48 26-48-26z"/><path fill="#2F9AA0" d="M16 34l48 26v60L16 92z"/><path fill="#58C7C9" d="M112 34L64 60v60l48-28z"/>'],
  loto:['#EE8DB6','<g transform="translate(64 108)"><g fill="#D9659A"><ellipse rx="17" ry="42" cy="-42" transform="rotate(-68)"/><ellipse rx="17" ry="42" cy="-42" transform="rotate(68)"/></g><g fill="#EE8DB6"><ellipse rx="17" ry="44" cy="-44" transform="rotate(-35)"/><ellipse rx="17" ry="44" cy="-44" transform="rotate(35)"/></g><ellipse rx="17" ry="46" cy="-46" fill="#FFC4DA"/></g>'],
  noche:['#8F9EE8','<path fill="#B9C4F5" d="M74 14a52 52 0 1 0 38 74A46 46 0 0 1 74 14z"/><path fill="#E8ECFF" d="M98 22l4 11 11 4-11 4-4 11-4-11-11-4 11-4z"/>'],
  dia:['#FFC857','<path stroke="#FFC857" stroke-width="11" stroke-linecap="round" d="M64 10v108M10 64h108M26 26l76 76M102 26l-76 76"/><circle cx="64" cy="64" r="34" fill="#FFDF8E" stroke="#251F2E" stroke-width="5"/>'],
  rec:['#7ED6A2','<path fill="none" stroke="#7ED6A2" stroke-width="17" d="M88 32a42 42 0 1 1-50 2"/><path fill="#7ED6A2" d="M64 2l46 24-42 36z"/>']};
Object.assign(SIMB,{
  neu:['#5DB985','<path fill="#2F7D4F" d="M64 6l50 29v58l-50 29-50-29V35z"/><path fill="#9BE28A" d="M64 22c26 18 34 36 34 46 0 20-16 32-34 38-18-6-34-18-34-38 0-10 8-28 34-46z"/><path stroke="#2F7D4F" stroke-width="6" stroke-linecap="round" fill="none" d="M64 38v64M64 64l16-14M64 82l18-14M64 72L48 58"/>'],
  cata:['#D8A25E','<path stroke="#D8A25E" stroke-width="13" stroke-linecap="round" d="M26 90l72-58"/><circle cx="102" cy="28" r="16" fill="#C9D3DA"/><path fill="#9A6A34" d="M14 82h100l-8 18H22z"/><g fill="#E6BC80"><circle cx="36" cy="104" r="17"/><circle cx="92" cy="104" r="17"/></g><g fill="#6B4720"><circle cx="36" cy="104" r="7"/><circle cx="92" cy="104" r="7"/></g>'],
  rosh:['#E0684C','<path fill="#E8D9B5" d="M8 8c6 22 16 34 38 34L30 64C12 52 4 30 8 8zM120 8c-6 22-16 34-38 34l16 22c18-12 26-34 22-56z"/><path fill="#C4573B" d="M36 34h56l12 38-24 46H48L24 72z"/><path fill="#93382A" d="M64 34h28l12 38-24 46H64z"/><path fill="#FFE08A" d="M34 62l24 10-18 8zM94 62L70 72l18 8z"/><path fill="#4A1A12" d="M48 94h32l-16 16z"/>'],
  alijo:['#D8A25E','<path fill="#9A6A34" d="M14 56h100v52H14z"/><path fill="#C48A48" d="M14 56c0-24 12-36 50-36s50 12 50 36z"/><path fill="#FFD98A" d="M54 48h20v26H54z"/><path fill="#6B4720" d="M60 58h8v9h-8zM14 54h40v5H14zM74 54h40v5H74z"/>']});
SIMB.neu4=SIMB.neu;SIMB.cata2=SIMB.cata;
const simb=k=>SIMB[k]?`<svg class="sb" viewBox="0 0 128 128" aria-hidden="true">${SIMB[k][1]}</svg>`:/^(items|abilities)\//.test(k)?`<img class="sb" src="${esc(picD(k))}" alt="" onerror="this.onerror=null;this.src=ficha('${esc(k.split('/').pop())}')">`:'';
const BB=1500; // recompra: desde el minuto 25
let av=S.get('avisos',{on:false,vol:80,no:{},si:{}}),reloj=null,avUlt=null,rec={falta:0,listo:true,t:0},compra={k:null,falta:false,ok:0,dichos:{}},avPoll=0,voz=null;
const avVe=x=>{const k=DE[x[0]]||x[0];return av.si[k]||(x[3]&&!av.no[k])};
const mmss=t=>{const s=Math.abs(Math.floor(t));return (t<0?'-':'')+Math.floor(s/60)+':'+String(s%60).padStart(2,'0')};
// El reloj sigue corriendo entre un dato de Dota y el siguiente, salvo en pausa
const hora=()=>reloj?reloj.c+(reloj.p?0:Math.min(15,(performance.now()-reloj.t)/1000)):null;
const tocada=()=>!navigator.userActivation||navigator.userActivation.hasBeenActive; // sin un toque, el navegador no deja sonar
// Primero que suene natural (Edge trae voces "Natural"; Chrome, las de Google) y después el acento
const vNat=v=>/natural|neural|premium|enhanced|mejorada/i.test(v.name)?2:/google/i.test(v.name)?1:0;
const vAcento=v=>{const i=['es-co','es-mx','es-us','es-419'].indexOf((v.lang||'').replace('_','-').toLowerCase());return i<0?9:i};
const vNombre=v=>{const n=(v.name||'Voz').replace(/^Microsoft /,'').replace(/ Online \(Natural\)/,'').replace(/ - .*$/,'');let r='';try{r=new Intl.DisplayNames('es',{type:'region'}).of((v.lang.split(/[-_]/)[1]||'').toUpperCase())}catch(e){}return n+(r&&!/google/i.test(n)?' · '+r:'')+(vNat(v)===2?' (natural)':'')};
let voces=[];
function eligeVoz(){
  voces=(window.speechSynthesis?speechSynthesis.getVoices():[]).filter(v=>/^es/i.test(v.lang)).sort((a,b)=>vNat(b)-vNat(a)||vAcento(a)-vAcento(b));
  voz=voces.find(v=>av.voz&&v.name===av.voz)||voces[0]||null;
  const h=voces.map(v=>`<option value="${esc(v.name||'')}"${v===voz?' selected':''}>${esc(vNombre(v))}</option>`).join('');
  if($('avZ').dataset.k!==h){$('avZ').innerHTML=h;$('avZ').dataset.k=h}
  $('avZl').hidden=!voces.length;$('avZn').hidden=!voces.length||voces.some(v=>vNat(v)===2);
}
if(window.speechSynthesis){eligeVoz();speechSynthesis.addEventListener('voiceschanged',eligeVoz)}
let dicho=null,ac=null;
function pito(){
  try{ac=ac||new AudioContext();ac.resume();const o=ac.createOscillator(),g=ac.createGain();o.frequency.value=880;g.gain.value=av.vol/400;o.connect(g).connect(ac.destination);o.start();o.stop(ac.currentTime+.25)}catch(e){}
}
// La voz natural tarda en arrancar: se mide cada vez y el aviso sale antes, para que el número sea cierto cuando lo oyes
const demora=()=>{const l=S.get('demora',{})[voz&&voz.name];return Math.min(3,typeof l==='number'?l:voz&&!voz.localService?.8:.2)+.4};
let hablo=0,rotas={},cola=[]; // última señal de vida de la voz, y las que se trabaron hace poco
function decir(t,v=voz){
  const s=window.speechSynthesis,local=()=>voces.find(x=>x.localService&&x!==v);
  if(!s||!s.getVoices().length)return pito();
  if(v&&performance.now()<(rotas[v.name]||0)&&local())v=local();
  if((s.speaking||s.pending)&&performance.now()-hablo>12e3)s.cancel(); // quedó trabada con algo de antes
  if(s.paused)s.resume();
  const libre=!s.speaking&&!s.pending,t0=performance.now(),d=dicho=new SpeechSynthesisUtterance(t);d.lang=v?v.lang:'es';if(v)d.voice=v;d.volume=av.vol/100;d.t0=t0;d.rate=v&&vNat(v)?1:1.05;
  if(libre)hablo=t0;
  let fin=false;const yo={t,t0};cola=cola.filter(x=>t0-x.t0<15e3);cola.push(yo);const sale=()=>{cola=cola.filter(x=>x!==yo)};
  const otra=()=>{if(fin)return;fin=true;const l=v&&!v.localService&&local();l?decir(t,l):pito()};
  d.onend=()=>{fin=true;sale();hablo=performance.now()};
  // Las voces naturales necesitan internet: si falla, lo dice una del equipo
  d.onerror=e=>{sale();if(['canceled','interrupted','not-allowed'].includes(e.error))fin=true;else otra()};
  d.onstart=()=>{
    fin=true;sale();hablo=performance.now();const x=(hablo-t0)/1000,m=S.get('demora',{}),y=m[v&&v.name];
    if(v&&libre&&x<6){m[v.name]=typeof y==='number'?y*.6+x*.4:x;S.set('demora',m)}
  };
  s.speak(d);
  // A veces la voz de internet no arranca ni da error, y con ella se callan todas las siguientes
  if(libre)setTimeout(()=>{
    if(fin)return;
    const ya=performance.now(),q=cola;cola=[];fin=true;if(v)rotas[v.name]=ya+3e5;s.cancel();
    const l=v&&!v.localService&&local();if(!l)return pito();
    // se repite lo que quedó sin decir, con los segundos que de verdad faltan
    for(const x of q){const r=Math.round((ya-x.t0)/1000);decir(x.t.replace(/En (\d+) segundos/g,(m,n)=>`En ${Math.max(1,n-r)} segundos`),l)}
  },4000);
}
// Tras recargar, el navegador no deja sonar nada hasta que toques la página
const muda=()=>av.on&&!tocada();
function avisoMuda(){$('muda').hidden=!muda()}
for(const ev of ['pointerup','keyup'])addEventListener(ev,()=>{if(!$('muda').hidden){avisoMuda();if($('muda').hidden)decir('Voz lista')}});
const junta=l=>l.length<2?l.join(''):l.slice(0,-1).join(', ')+' y '+l[l.length-1];
// Lo que hay que decir entre dos momentos del reloj, juntando lo que coincide
function avisosEntre(a,b){
  const m={};
  for(const x of AV)if(avVe(x))for(let t=x[4];t<=x[6];t+=x[5])if(t-x[7]>a&&t-x[7]<=b)(m[t]=m[t]||[]).push(x[8]);
  let dura=0; // lo que tarda en decir las frases de antes; el número va primero, que es lo que corre
  return Object.entries(m).sort((p,q)=>p[0]-q[0]).map(([t,l])=>{const n=Math.max(1,Math.round(t-b-dura)),f=`En ${n>55?'un minuto':n+' segundos'}, ${junta(l)}`;dura+=f.length*.07+.4;return f}).join('. ');
}
const recFalta=()=>reloj&&reloj.bb>0&&!(reloj.cd>0)&&reloj.g!==null?reloj.bb-reloj.g:null;
// Cuando juntas el oro de tu próximo item: una vez por item, y solo si se mantiene unos segundos
function alcanza(c){
  if(av.no.item||c<0)return '';
  const x=proximo(),g=x&&progress(x.key);if(!g||g.have)return '';
  if(compra.k!==x.key){
    if(compra.nueva&&!g.left)compra.dichos[x.key]=1; // al abrir la página ya te alcanzaba: no es novedad
    Object.assign(compra,{k:x.key,ok:0,nueva:false});
  }
  if(g.left){compra.ok=0;return ''}
  if(compra.dichos[x.key]||++compra.ok<3)return '';
  compra.dichos[x.key]=1;
  const resto=live.gold-Math.max(0,(x.it.cost||0)-g.pieces),b=reloj&&reloj.bb>0&&!(reloj.cd>0)&&c>=BB&&live.gold>=reloj.bb&&resto<reloj.bb;
  return `Ya te alcanza para ${x.it.dname||x.key}${b?', pero te quedas sin recompra':''}`;
}
// Tu ulti: solo se anuncia si tuvo una recarga larga; las cortas serían ruido
let ul=null,sinUlti=false;
const ulFalta=()=>ul?Math.max(0,ul.cd-(reloj&&reloj.p?0:(performance.now()-ul.t)/1000)):0;
function ultiDe(s){
  const u=s.ulti;if(!u||!reloj){ul=null;return}
  const otra=!ul||ul.n!==u[0]||ul.id!==s.match_id,cd=u[1]?Math.max(0,u[1]-(s.paused?0:s.age||0)):0;
  ul={n:u[0],id:s.match_id,cd,t:performance.now(),max:otra?cd:Math.max(ul.max,cd)};
}
function ultiLista(){
  if(!ul||ul.max<30||av.no.ulti||ulFalta()>demora())return '';
  ul.max=0;return 'Tu ulti está lista';
}
// Items con recarga larga, TP y wards
const recargaLarga=k=>/blink$/.test(k)?12:40;
let cds={},tpF=null,tpDicho=-999,wd=null;
const quedan=x=>Math.max(0,x.cd-(reloj&&reloj.p?0:(performance.now()-x.t)/1000));
function cosasDe(s){
  if(!reloj){cds={};tpF=wd=null;tpDicho=-999;return}
  const v={},paso=s.paused?0:s.age||0,mide=(x,cd)=>{cd=cd?Math.max(0,cd-paso):0;return {id:s.match_id,cd,t:performance.now(),max:x&&x.id===s.match_id?Math.max(x.max,cd):cd}};
  for(const [k,cd] of s.recargas||[])v[k]=mide(cds[k],cd);
  cds=v;wd=typeof s.wards==='number'?mide(wd,s.wards):null;
  const c=hora();if(s.tp===0&&s.vivo!==false&&c>=120){if(tpF===null||c<tpF)tpF=c}else tpF=null;
  if(c<tpDicho)tpDicho=-999;
}
// Roshan, alijo, recompra y varita
let ros=null,alij={l:[],s:0},vari=0,al={};
const nuevasDe=s=>{ros=reloj?s.roshan||null:null;alij=reloj?{l:s.alijo||[],s:s.alijo_s||0}:{l:[],s:0};vari=reloj?s.varita||0:0};
const olvidado=()=>!av.no.alijo&&alij.l.length>0&&alij.s>=45&&est.vivo!==false;
const conVarita=()=>!av.no.vari&&vari>=8&&est.vivo!==false&&typeof est.vida==='number'&&est.vida<=35;
function roshVoz(a,b){ // lo que cae entre dos momentos del reloj
  if(!ros||av.no.rosh)return '';
  const en=t=>t>a&&t<=b;
  return [[ros.vence&&ros.vence-60,'Al Aegis le queda un minuto'],[ros.desde-30,'En 30 segundos puede aparecer Roshan'],[ros.hasta,'Roshan ya está vivo']].filter(([t])=>t&&en(t)).map(x=>x[1]).join('. ');
}
function nuevas(c,f){
  const t=[];
  if(conVarita()&&c-(al.vari??-99)>=45){al.vari=c;t.push('Usa la varita')}
  if(reloj.cd>0)al.cd=1;else if(al.cd&&f!==null&&f<=0){al.cd=0;if(!av.no.recl)t.push('Recompra lista')}
  if(olvidado()&&c-(al.alijo??-999)>=180){al.alijo=c;t.push('Tienes items en el alijo')}
  return t.join('. ');
}
let rosMal=0; // hasta cuándo se muestra que el botón no funcionó
// Calla lo que se está diciendo y lo devuelve, con los segundos al día, para repetirlo después de la varita
function corta(){
  const s=window.speechSynthesis;if(!s||!(s.speaking||s.pending)||!dicho)return '';
  const x=dicho,p=Math.round((performance.now()-x.t0)/1000);s.cancel();
  return p>5?'':x.text.replace(/En (\d+) segundos/g,(_,n)=>`En ${Math.max(1,n-p)} segundos`);
}
async function roshan(que){
  let ok=false;try{ok=(await post('gsi/roshan',{que,match_id:gsiUlt&&gsiUlt.match_id||''})).ok}catch(e){}
  rosMal=ok?0:Date.now()+4000;if(ok)await pollGsi();renderAv();
}
const conWards=()=>!av.no.wards&&(!!av.si.wards||+pos>=4);
const recargando=()=>Object.entries(cds).filter(([k,x])=>x.max>=recargaLarga(k)&&quedan(x)>0).map(([k])=>k);
function cosas(c){
  const o=[];
  for(const [k,x] of Object.entries(cds))if(x.max>=recargaLarga(k)&&quedan(x)<=demora()){x.max=0;if(!av.no.cds)o.push((IT[k]||{}).dname||k.replace(/_/g,' '))}
  const t=o.length?[junta(o)+(o.length>1?' disponibles':' disponible')]:[];
  if(tpF!==null&&!av.no.tp&&c-tpF>=20&&c-tpDicho>=240){tpDicho=c;t.push('No llevas TP')}
  if(wd&&wd.max>0&&quedan(wd)<=0){wd.max=0;if(conWards())t.push('Ya hay wards en la tienda')}
  return t.join('. ');
}
// --- Consejos: uno a la vez, con lo que Dota dice de ti y los héroes del draft. De los rivales no se sabe nada en
// vivo: sus items son un promedio de cuándo se compran.
const PICO={blink:'No te quedes adelante',black_king_bar:'Tus hechizos pueden fallarle',invis_sword:'Lleva dust o centinelas',silver_edge:'Lleva dust o centinelas',radiance:'Evita peleas largas',orchid:'Te puede silenciar',bloodthorn:'Te puede silenciar',sheepstick:'Te puede dejar sin responder',desolator:'Cuida tus torres'};
const PELEA=['blink','overwhelming_blink','swift_blink','arcane_blink','black_king_bar'];
const DEF=['black_king_bar','pipe','eternal_shroud','glimmer_cape','sphere','lotus_orb','manta','cyclone','ghost','heavens_halberd','shivas_guard','crimson_guard','blade_mail'];
let est={},tip=null,tips={},tipCarga=false;
const tipNuevo=()=>{tip=null;tips={ult:-999,k:{},riesgo:null,listo:null}};tipNuevo();
async function cargaConsejos(){ // de a uno, para no saturar OpenDota
  if(tipCarga||!own||(Object.keys(IT).length&&pop[own]&&st.e.every(e=>tiempos[e])))return;
  tipCarga=true;
  try{await loadItemsMeta();if(!pop[own])await loadPop(own);for(const e of [...st.e])if(!tiempos[e]){await loadTiempos(e);await new Promise(r=>setTimeout(r,1200))}}catch(e){}
  setTimeout(()=>{tipCarga=false},2e4);
}
const CORTO={blink:'Blink',black_king_bar:'BKB',monkey_king_bar:'MKB',heavens_halberd:'Halberd',shivas_guard:'Shiva',silver_edge:'Silver Edge',cyclone:'Eul',sheepstick:'Hex',sphere:'Linken',radiance:'Radiance',eye_of_skadi:'Skadi',skadi:'Skadi'};
const nomIt=k=>CORTO[k]||(IT[k]||{}).dname||k.replace(/_/g,' '),icoIt=k=>ico((IT[k]||{}).img);
function candidato(c){
  const hace=(k,s)=>c-(tips.k[k]??-9999)>=s,vivo=est.vivo!==false,x=proximo(),px=x&&progress(x.key);
  // 1. Oro que se puede perder, sin recompra y sin estar por completar un item
  const oro=est.inseguro??(reloj.g||0),sin=reloj.bb>0&&(reloj.cd>0||reloj.g<reloj.bb);
  if(vivo&&c>=900&&sin&&oro>=1500&&!(px&&px.left>0&&px.left<=600)){
    if(tips.riesgo===null)tips.riesgo=c;
    if(c-tips.riesgo>=8&&hace('riesgo',300)){const n=num(Math.floor(oro/100)*100);return {k:'riesgo',t:`${n} de oro sin gastar`,d:px&&!px.left?`Compra ${nomIt(x.key)} antes de pelear`:'Sin recompra: compra algo ya',i:px&&!px.left?icoIt(x.key):'',voz:`Tienes ${n} de oro sin gastar y no tienes recompra. Compra antes de pelear`}}
  }else tips.riesgo=null;
  // 2. Un rival llega al minuto en que la mitad de los que compran ese item ya lo tiene
  let p=null;
  if(c>=360)for(const e of st.e){
    const r=ruta(e),top=Math.max(1,...r.map(y=>y.g));
    for(const y of r)if(PICO[y.key]&&y.g>=top*.45&&c>=y.mid&&c<y.mid+150&&!tips.k[`p${e}${y.key}`]&&(!p||y.g/top>p.v))p={v:y.g/top,e,y};
  }
  if(p){const h=by[p.e].localized_name,n=nomIt(p.y.key);return {k:`p${p.e}${p.y.key}`,t:`${h}: ¿ya tiene ${n}?`,d:PICO[p.y.key],i:icoIt(p.y.key),voz:`${h} ya suele tener ${n}. ${PICO[p.y.key]}`}}
  // 3. Al caer la noche, según quién la aprovecha
  const n=Math.floor(c/600);
  if(vivo&&c%600>=300&&c%600<345&&n<4&&!tips.k['n'+n]){
    const inv=n<2&&st.e.find(e=>(TH[e]||[]).some(z=>z[0]==='inv'&&z[1]>=2)),e=st.e.includes(60)?60:inv;
    if(e){const h=by[e].localized_name;return {k:'n'+n,t:`De noche, ojo con ${h}`,d:e===60?'No vayas solo':'No vayas solo y lleva dust',i:ico(by[e].img),voz:`De noche, ojo con ${h}. No vayas solo`}}
  }
  // 4. Ulti, item de pelea, vida y maná listos a la vez
  const its=PELEA.filter(k=>cds[k]&&quedan(cds[k])<=0),listo=vivo&&c>=360&&ul&&ulFalta()<=0&&est.ok!==false&&(est.mana??100)>=60&&(est.vida??100)>=70;
  if(!listo)tips.listo=null;else if(tips.listo===null)tips.listo=c;
  if(listo&&c-tips.listo>=3&&c-tips.listo<60&&hace('listo',360)&&(its.length||ul.max>=60))return {k:'listo',t:'Listo para pelear',d:`Tienes ${junta(['ulti',...its.slice(0,2).map(nomIt),...(its.length>1?[]:['maná'])])}`,i:'abilities/'+ul.n,voz:''};
  // 5. Un item contra ellos, antes que el que sigue en tu ruta
  if(c>=600&&x&&px&&!px.have&&px.pieces<(x.it.cost||1)*.3&&hace('compra',420)){
    const muere=est.muertes>=4&&est.muertes/(c/60)>=.28,l=counters(own).filter(y=>y.u>=.08&&y.s>=3&&!tiene(y.key)&&!tips.k['c'+y.key]);
    const y=muere?l.find(y=>DEF.includes(y.key)):l[0]&&!l.some(z=>z.key===x.key)?l[0]:null;
    if(y&&(muere||y.key!==x.key))return {k:'c'+y.key,g:'compra',t:muere?`Mueres mucho: ${nomIt(y.key)}`:`${nomIt(y.key)} antes que ${nomIt(x.key)}`,d:`Sirve contra ${NEED[y.tag][0]}`,i:icoIt(y.key),voz:''};
  }
  return null;
}
// Lo que hay que decir, o '' . Nunca encima de un aviso de reloj y con dos minutos
// entre uno y otro; solo uno importante (con voz) puede salir antes, si el último fue de los menores
function consejo(c,z,ocupada){
  if(av.no.tips){tip=null;return ''}
  if(tip&&c-tip.c>25)tip=null;
  if(c<0||reloj.p||!own)return '';
  cargaConsejos();
  if(!Object.keys(IT).length)return '';
  const y=candidato(c);
  if(!y||c-tips.ult<(y.voz&&!tips.voz?30:120)||ocupada||avisosEntre(z,z+7)||(window.speechSynthesis&&speechSynthesis.speaking))return '';
  tips.ult=tips.k[y.k]=c;tips.voz=!!y.voz;if(y.g)tips.k[y.g]=c;tip={...y,c};
  return y.voz;
}
function avisar(todo=true){
  const c=hora();
  if(c===null){avUlt=null;tip=null;return}
  const z=c+(reloj.p?0:demora());
  if(avUlt===null||z<avUlt-5||z>avUlt+30){avUlt=z;rec={falta:0,listo:true,t:-999};compra={k:null,falta:false,ok:0,dichos:{},nueva:true};al={};tipNuevo();return} // partida nueva o página recién abierta
  const f=recFalta(),de=Math.max(avUlt,z-6);let t=[avisosEntre(de,z),roshVoz(de,z)].filter(Boolean).join('. ');avUlt=Math.max(avUlt,z);
  const nu=av.on&&todo?nuevas(c,f):'';if(nu)t=[nu,nu.startsWith('Usa')?corta():'',t].filter(Boolean).join('. '); // la varita no espera
  if(todo&&c>=BB&&f!==null&&!av.no.rec){
    if(f<=0){rec.falta=0;rec.listo=true}
    else if(!rec.falta)rec.falta=c;
    else if(rec.listo&&c-rec.falta>=4&&c-rec.t>=180){rec.listo=false;rec.t=c;t+=(t?'. ':'')+`Sin oro para recompra. Te faltan ${Math.ceil(f/10)*10}`}
  }
  const uu=av.on&&todo?ultiLista():'';if(uu)t+=(t?'. ':'')+uu;
  const co=av.on&&todo?cosas(c):'';if(co)t+=(t?'. ':'')+co;
  const y=av.on&&todo?alcanza(c):'';if(y)t+=(t?'. ':'')+y;
  const co2=todo?consejo(c,z,!!t):'';if(co2)t=co2;
  if(t&&av.on){decir(t);$('avT').dataset.u=t}
}
function enEspera(){ // antes de la partida: si todo está listo, y cómo arreglar lo que no
  const s=gsiUlt||{},P=window.PROGRAMA,f=(ok,n,d,b)=>`<div><i class="pt ${ok?'ok':''}"></i><span><b>${n}</b><small>${d}</small></span>${b}</div>`;
  return `<h2>Esperando tu partida</h2><p>Esta pantalla se abre sola cuando empieza.</p><div class="espera">${f(s.connected,s.connected?'Dota está conectado':'Dota no está conectado',s.connected?'Listo para empezar.':'Abre Dota 2, o revisa qué falta.',s.connected?'':'<button data-ir="estado">Revisar</button>')}${f(av.on,av.on?'Avisos por voz encendidos':'Avisos por voz apagados','Runas, objetivos y recompra, en voz alta.',av.on?'<button data-pvoz>Probar</button>':'<button class="pri" data-voz>Encender</button>')}${P&&!P.overlay?'':f(s.overlay,s.overlay?'Overlay listo':'Overlay apagado','Lo próximo, encima del juego.',s.overlay?'<button data-ovp>Ver ejemplo</button>':'')}</div>`;
}
$('avEsp').addEventListener('click',e=>{if(e.target.closest('[data-pvoz]'))$('avP').click()});
const icoH=(src,n)=>`<img src="${esc(src)}" alt="" data-n="${esc(n)}" ${SIN}>`;
function renderAv(){
  const c=hora(),tk=tocada(),h=by[own],gs=(gsiUlt||{}).connected?gsiUlt.game_state:'',pre=gs==='DOTA_GAMERULES_STATE_PRE_GAME',con=c!==null||pre&&!!h;
  $('vAvisos').classList.toggle('sin',!con);
  $('avF0').textContent=c!==null?(reloj.p?'En pausa':'En partida'):GS[gs]?GS[gs]:'Sin partida';$('avF0').className='chip'+(c!==null&&!reloj.p?' on':'');
  $('avC').textContent=c===null?'--:--':mmss(c);
  $('avOn').textContent=av.on?'Silenciar avisos':'Activar avisos';$('avOn').setAttribute('aria-pressed',av.on);
  $('avT').textContent=av.on&&!tk?'Pulsa cualquier parte de la ventana para que pueda sonar.':c===null?(av.on?'Los avisos empiezan solos con la partida.':''):av.on?($('avT').dataset.u?'Último aviso: '+$('avT').dataset.u:'Avisos activados.'):'Los avisos por voz están apagados.';
  // Tu héroe, tu oro y tu recompra
  const f=c===null?null:recFalta(),oro=reloj&&reloj.g!==null&&reloj.g!==undefined?reloj.g:live&&live.gold;
  const re=c===null?['','']:reloj.cd>0?['','Recompra en '+mmss(reloj.cd)]:f===null?['','Dota todavía no manda el costo de la recompra.']:f>0?['falta',`Para la recompra te faltan ${num(f)}`]:['w',`Recompra lista. Te sobran ${num(-f)}`];
  pinta($('avH'),!con?'':`<div class="heroe">${h?foto(h):''}<div><small>${[nivel?'Nivel '+nivel:'',side==='1'?'Radiant':side==='-1'?'Dire':'',POS[pos]&&POS[pos][1]&&POS[pos][1].length===1?POS[pos][0]:''].filter(Boolean).join(' · ')}</small><h2 class="nom">${h?esc(h.localized_name):'Tu partida'}</h2>${re[1]?`<span class="${re[0]}">${simb('rec')}${re[1]}</span>`:''}</div><div class="dato"><b>${typeof oro==='number'?num(oro):'–'}</b><small>Oro</small></div></div>`);
  const l=[];
  if(c!==null)for(const x of AV)if(avVe(x)||RUNA[x[0]]){const fin=RUNA[x[0]]||x[6];let t=x[4];while(t<Math.floor(c)&&t<=fin)t+=x[5];if(t<=fin&&(!CERCA[x[0]]||t-c<=CERCA[x[0]])&&!(x[0]==='noche'&&c>300&&Math.floor(c/300)%2)&&!(x[0]==='dia'&&Math.floor(c/300)%2===0))l.push([t,x[1],x[0]])}
  l.sort((a,b)=>a[0]-b[0]);
  const g=l.shift(),jun=g?l.filter(x=>x[0]===g[0]):[];for(const x of jun)l.splice(l.indexOf(x),1); // lo que cae a la vez, junto
  $('avG').className=g&&g[0]-Math.floor(c)<=30?'urge':'';
  pinta($('avEsp'),con?'':enEspera());
  pinta($('avG'),c===null?'<p>El reloj empieza con la partida.</p>':g?`<strong>${mmss(g[0]-Math.floor(c))}</strong><div class="junta">${[g,...jun].map(x=>`<span>${simb(x[2])}${esc(x[1])}</span>`).join('')}</div>`:'<p>Ya no quedan avisos de reloj. Cuida tu recompra.</p>');
  pinta($('avN'),l.map(([t,n,k])=>`<div class="${t-c<=30?'y':''}">${simb(k)}<span>${esc(n)}</span><b>${mmss(t-Math.floor(c))}</b></div>`).join(''));
  const uf=Math.ceil(ulFalta());$('avU').hidden=!con||!ul&&!sinUlti;
  pinta($('avU'),ul?`<div class="sig">${icoH(picD('abilities/'+ul.n,ul.n.split('_').slice(1).join(' ')),ul.n)}<div>${uf?`Tu ulti vuelve en <b>${mmss(uf)}</b>`:'<b class="w">Tu ulti está lista</b>'}</div></div>`:sinUlti?'<p>Para ver tu ulti, conecta otra vez Dota en Conexión y reinicia el juego.</p>':'');
  const X=c===null?[]:[...(conVarita()?[['Usa la varita',vari+' cargas',1,'items/magic_wand']]:[]),...(olvidado()?[['En el alijo',alij.l.length===1?'1 item':alij.l.length+' items',1,'alijo']]:[]),...(ros&&!av.no.rosh&&ros.vence&&c<ros.vence?[['Aegis',mmss(ros.vence-Math.floor(c)),ros.vence-c<=60,'items/aegis']]:[]),...recargando().map(k=>[(IT[k]||{}).dname||k.replace(/_/g,' '),mmss(Math.ceil(quedan(cds[k]))),0,'items/'+k]),...(tpF!==null&&!av.no.tp?[['TP','No llevas',1,'items/tpscroll']]:[]),...(wd&&conWards()?[['Wards',quedan(wd)>0?mmss(Math.ceil(quedan(wd))):'Hay',0,'items/ward_observer']]:[])];
  pinta($('avX'),X.map(([n,v,y,k])=>`<div class="${y?'y':''}">${simb(k)}<span>${esc(n)}</span><b>${v}</b></div>`).join(''));
  $('avRo').hidden=c===null||!!av.no.rosh;
  if(c!==null){$('roT').textContent=Date.now()<rosMal?'No se guardó. Prueba otra vez.':!ros?'Regístralo cuando muera':c<ros.desde?`Puede volver en ${mmss(ros.desde-Math.floor(c))}`:c<ros.hasta?`Quizá ya volvió. Seguro en ${mmss(ros.hasta-Math.floor(c))}`:'Vivo';$('roD').hidden=!ros}
  pinta($('avK'),tip&&c!==null?`<div class="sig">${tip.i?icoH(/^heroes\//.test(tip.i)?img(H.find(x=>x.name==='npc_dota_hero_'+tip.i.slice(7))):picD(tip.i),tip.t):''}<div><small>Consejo</small><b>${esc(tip.t)}</b><p>${esc(tip.d)}</p></div></div>`:'');
  const x=con?proximo():null,px=x&&progress(x.key);
  pinta($('avI'),!con?'':x?`<div class="sig grande">${icoH(pic(x.it.img,x.it.dname||x.key),x.it.dname||x.key)}<div><small>Siguiente compra</small><b>${esc(x.it.dname||x.key)}</b><p>${px.left?`Te faltan ${num(px.left)} de oro`:'<span class="w">Te alcanza ya</span>'}${x.lo?`. Lo normal: ${cuando(x)}`:''}</p></div></div>${bolsa(x)}`:`<small>Siguiente compra</small><p>${!live||!live.items?'Dota no está enviando tus items. Conéctalo otra vez en Conexión y reinicia el juego.':Object.keys(IT).length?'No hay una compra pendiente en tu ruta.':'Cargando los items…'}</p>`);
  const s=con&&own?toca(own):null;
  pinta($('avS'),s?`<div class="sig">${s.img?icoH(pic(s.img,s.nom),s.nom):''}<div><small>${s.ya?s.hechos?'Tienes un punto sin usar':`Nivel ${s.n}`:`En el nivel ${s.n}`}</small><b>Sube ${esc(s.nom)}</b>${s.sig?`<p>Después: ${esc(s.sig)}</p>`:''}</div></div>`:'');
  $('avS').classList.toggle('urge',!!s&&s.nuevo);
  const LL=con&&own?habHtml(own,s?s.i:-1,s&&s.hechos):'';pinta($('avL'),LL?`<h2>Habilidades y talentos</h2>${LL}`:'');
  const R=con&&own&&pop[own]&&Object.keys(IT).length?rutaHtml(own,x&&x.key):'';pinta($('avR'),R?`<h2>Tu ruta de compra</h2>${R}<div class="note">Cuándo lo compra la mitad de la gente, en todas las medallas. Fuente: OpenDota.</div>`:'');
  $('avPl').hidden=con||!H.length;if(!con&&view==='avisos')renderPlan();
}
const UNI=Object.fromEntries([['ulti','<path d="M13 2L5 14h6l-1 8 9-13h-6z"/>'],['item','<path d="M4 8h16l-1 12H5zM8 8a4 4 0 0 1 8 0"/>'],['tips','<path d="M9 18h6M10 21h4M12 3a6 6 0 0 0-4 10c1 1 1 2 1 3h6c0-1 0-2 1-3a6 6 0 0 0-4-10z"/>']].map(([k,d])=>[k,`<svg class="sb li" viewBox="0 0 24 24" aria-hidden="true">${d}</svg>`]));
const FILAS=[...AV.filter(x=>!DE[x[0]]).map(x=>[x[0],x[0]==='noche'?'Noche y día':x[1],x[2],avVe(x)]),['rec','Oro para recompra','Desde el minuto 25, si dejas de tener lo que cuesta',!av.no.rec],['recl','Recompra lista','Cuando termina su enfriamiento y tienes el oro',!av.no.recl],['rosh','Roshan y Aegis','Cuando vence el Aegis y cuándo puede volver Roshan',!av.no.rosh],['alijo','Alijo','Si dejas items en la base 45 segundos o más',!av.no.alijo],['vari','Varita','Con poca vida y 8 cargas o más',!av.no.vari],['ulti','Tu ulti','Cuando vuelve a estar lista, si tarda 30 segundos o más',!av.no.ulti],['cds','Tus items','Cuando vuelven Blink, BKB y otros de recarga larga',!av.no.cds],['tp','TP','Si pasas 20 segundos sin llevar uno',!av.no.tp],['wards','Wards','Cuando vuelve a haber en la tienda, si juegas de support',!av.no.wards],['item','Tu próximo item','Cuando ya tienes el oro para comprarlo',!av.no.item],['tips','Consejos','Pocos y cortos: oro en riesgo, items de los rivales, noche, pelea y compras',!av.no.tips]];
const GRUPOS=[['En el mapa',['agua','poder','oro','sab','stack','loto','torm','rosh','neu','cata','noche']],['Tu héroe',['ulti','cds','vari','tp','alijo','wards']],['Tu oro y consejos',['item','rec','recl','tips']]];
const avOn=k=>AV.some(x=>x[0]===k)?!!avVe(AV.find(x=>x[0]===k)):!av.no[k],ESEN=['poder','sab','torm','rosh','vari','tp','rec'];
const PRE=[['esen','Solo lo esencial','Runas de poder, sabiduría, Tormentor, Roshan, varita, TP y oro para recompra'],['reco','Recomendado','Casi todo, menos los lotos'],['todo','Todo','También lotos y wards en cualquier posición']];
function preDe(){const on=FILAS.map(f=>f[0]).filter(avOn);return on.length===FILAS.length?'todo':on.length===FILAS.length-1&&!on.includes('loto')?'reco':String([...on].sort())===String([...ESEN].sort())?'esen':''}
function pintaPre(){const y=preDe();pinta($('avPre'),PRE.map(([k,n,d])=>`<button data-pre="${k}" aria-pressed="${y===k}">${n}<small>${d}</small></button>`).join(''))}
$('avPre').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;const k=b.dataset.pre,ks=FILAS.map(f=>f[0]),de=l=>Object.fromEntries(l.map(x=>[x,1]));
  av.no=k==='esen'?de(ks.filter(x=>!ESEN.includes(x))):{};av.si=k==='esen'?de(ESEN):k==='todo'?de(ks):{};
  S.set('avisos',av);pintaAvisos();document.querySelector(`#avPre [data-pre=${k}]`).focus()});
$('avO').innerHTML=GRUPOS.map(([t,l])=>`<h4>${t}</h4><div class="op">${l.map(k=>FILAS.find(f=>f[0]===k)).map(([k,n,d,on])=>`<label><input type="checkbox" data-a="${k}" ${on?'checked':''}>${simb({ulti:'',cds:'items/blink',tp:'items/tpscroll',wards:'items/ward_observer',recl:'rec',vari:'items/magic_wand'}[k]||k)||UNI[k]}<span>${n}<small>${d}</small></span></label>`).join('')}</div>`).join('');
$('avO').addEventListener('change',e=>{const k=e.target.dataset.a;delete av.no[k];delete av.si[k];(e.target.checked?av.si:av.no)[k]=1;S.set('avisos',av);pintaPre()});
$('roI').innerHTML=simb('rosh');$('roM').addEventListener('click',()=>roshan('murio'));$('roD').addEventListener('click',()=>roshan('deshacer'));
$('avV').value=av.vol;$('avV').addEventListener('input',e=>{$('avVn').textContent=e.target.value+'%'});
$('avV').addEventListener('change',e=>{av.vol=+e.target.value;S.set('avisos',av);barraVoz()});
$('avF').checked=!!av.flecha;$('avF').addEventListener('change',e=>{av.flecha=e.target.checked;S.set('avisos',av)});
$('avZ').addEventListener('change',e=>{av.voz=e.target.value;S.set('avisos',av);eligeVoz();if(window.speechSynthesis)speechSynthesis.cancel();decir('En 20 segundos, runas de oro')});
$('avP').addEventListener('click',()=>decir('En 20 segundos, runa de poder y runas de oro'));
$('avOn').addEventListener('click',()=>ponVoz());
function ponVoz(){av.on=!av.on;S.set('avisos',av);if(av.on)decir('Avisos activados');else if(window.speechSynthesis)speechSynthesis.cancel();renderAv();barraVoz();if(view==='estado')renderEstado()}
function pintaAvisos(){$('avO').querySelectorAll('input').forEach(i=>{i.checked=avOn(i.dataset.a)});$('avF').checked=!!av.flecha;eligeVoz();pintaPre();renderAv();barraVoz()}
// Con Dota encima, el navegador frena los temporizadores de la página; los de un worker no
let pulso=0,segundo=null;
function latido(){ // cuatro veces por segundo: el reloj; una vez por segundo: lo demás
  const c=hora(),s=c===null?null:Math.floor(c)+(reloj.p?'p':''),todo=++pulso%4===0;
  avisar(todo);if(view==='avisos'&&(s!==segundo||s===null&&todo))renderAv();
  segundo=s;if(!todo)return;
  if(document.hidden&&++avPoll%(av.on||ovOn?1:8)===0)pollGsi(true);
}
try{const w=new Worker(URL.createObjectURL(new Blob(['setInterval(()=>postMessage(0),250)'])));w.onmessage=latido}catch(e){setInterval(latido,250)}

