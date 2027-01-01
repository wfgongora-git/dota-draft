// --- Dota (GSI) envía tu héroe, tu lado y la fase; el lector de pantalla, las 10 casillas y los bans ---
const LECTOR=2,LECTOR_NUEVO=3,SEL='DOTA_GAMERULES_STATE_HERO_SELECTION',DRAFT=[SEL,'DOTA_GAMERULES_STATE_STRATEGY_TIME'];
let gsiLast=S.get('gs',''),gsiTimer=0,visto=false;const conHash=location.hash.length>1;
const GS={[SEL]:'selección de héroes',DOTA_GAMERULES_STATE_STRATEGY_TIME:'estrategia',DOTA_GAMERULES_STATE_PRE_GAME:'pre-partida',DOTA_GAMERULES_STATE_GAME_IN_PROGRESS:'en partida',DOTA_GAMERULES_STATE_POST_GAME:'post-partida',DOTA_GAMERULES_STATE_WAIT_FOR_PLAYERS_TO_LOAD:'cargando'};
const pill=(t,on)=>{$('gsi').textContent=t;$('gsi').className='pill'+(on?' on':'')};
function syncReader(pk,team){
  const other=team==='radiant'?'dire':'radiant',want={};
  for(const id of pk.bans||[])want[id]='b';
  for(const id of pk[team]||[])if(id>0)want[id]='a';
  for(const id of pk[other]||[])if(id>0)want[id]='e';
  let ch=false;
  for(const id of Object.keys(auto).map(Number))if(want[id]!==auto[id]){drop(id);ch=true} // el lector se corrigió
  for(const [i,k] of Object.entries(want)){
    const id=+i;if(!by[id]||ign.has(id))continue;
    if(k!=='b'&&auto[id]==='b'){drop(id);ch=true} // un ban puesto a mano manda sobre el lector
    if([...st.a,...st.e,...st.b].includes(id)||(k!=='b'&&st[k].length>=5))continue;
    st[k].push(id);auto[id]=k;ch=true;
  }
  return ch;
}
function applyState(s){
  const gs=s.game_state||'',team=s.team,drafting=DRAFT.includes(gs),copia=!!window.CELULAR; // el celular copia el draft de la ventana del PC
  let ch=false,extra='';
  // partida nueva → draft limpio, aunque la página estuviera cerrada cuando empezó
  if(drafting&&(s.match_id?s.match_id!==lastMatch:gs===SEL&&gsiLast!==SEL)){
    if(!copia){if(st.a.length+st.e.length+st.b.length)hist.push({op:'reset',st,own,auto,ign:[...ign]});clearDraft()}
    ch=true;if(view!=='draft')setView('draft');
  }
  if(drafting&&s.match_id)S.set('match',lastMatch=s.match_id);
  // la pantalla sigue a la partida; si tú cambias de pestaña, se respeta hasta el próximo momento
  const jugando=x=>x==='DOTA_GAMERULES_STATE_PRE_GAME'||x==='DOTA_GAMERULES_STATE_GAME_IN_PROGRESS';
  if(jugando(gs)&&(!jugando(gsiLast)||(!visto&&!conHash))&&view!=='avisos')setView('avisos');
  if(drafting&&!visto&&!conHash&&view==='inicio')setView('draft');
  visto=true;
  if(gs!==gsiLast){S.set('gs',gsiLast=gs);if(gs==='DOTA_GAMERULES_STATE_POST_GAME'){notaId='';setTimeout(()=>setView('historial'),3000);setTimeout(()=>importOD(true).then(ok=>{if(ok)loadHist()}),9e5)}}
  const sd=team==='radiant'?'1':team==='dire'?'-1':'';
  if(!copia&&sd&&sd!==side){side=sd;$('side').value=sd;S.set('side',sd);ch=true}
  const h=copia?null:H.find(h=>(s.hero_name&&h.name===s.hero_name)||(s.hero_id&&h.id===s.hero_id));
  if(h&&drafting&&own!==h.id&&!ign.has(h.id)){
    if(!st.a.includes(h.id)){drop(h.id);if(st.a.length<5)st.a.push(h.id)}
    if(st.a.includes(h.id)){own=h.id;ch=true}
  }
  // Demo Hero, página abierta a mitad de partida o cambio de héroe con un aliado: en partida manda el que dice Dota
  if(h&&jugando(gs)&&own!==h.id&&!ign.has(h.id)){
    if(!st.a.includes(h.id)){
      if(!s.match_id||s.match_id!==lastMatch){clearDraft();if(st.a.length+st.e.length)st={...st,a:[],e:[]}}
      drop(h.id);const i=st.a.indexOf(own);
      if(i>=0)st.a[i]=h.id;else if(st.a.length<5)st.a.push(h.id);
    }
    if(st.a.includes(h.id)){own=h.id;ch=true}
  }
  const pk=copia?null:s.picks;
  if(pk&&drafting){
    if((pk.version||1)<LECTOR)extra=' · lector viejo: descarga lector.py otra vez';
    else if(pk.age>15)extra=' · lector detenido';
    else if(!team)extra=' · esperando a saber tu lado';
    else{
      ch=syncReader(pk,team)||ch;
      const ro=pk.roles||[],mi=ro[s.slot];
      if(mi&&!posMano&&String(pos)!==String(mi)){pos=String(mi);posAuto=true;S.set('pos',pos);ch=true}
      const lb=ro.length===5?ro.filter((r,i)=>r&&i!==s.slot&&!(pk[team]||[])[i]):[];
      if(String(lb)!==String(libres)){libres=lb;ch=true}
      const v=[...(pk.radiant||[]),...(pk.dire||[])],faltan=v.filter(x=>x!==0).length-st.a.length-st.e.length;
      extra=`${faltan>0?` · ${faltan===1?'falta 1 héroe que no reconoció':`faltan ${faltan} héroes que no reconoció`}: agrégalo`:''}${(pk.version||1)<LECTOR_NUEVO?' · hay un lector más nuevo':''}`;
    }
  }else if(drafting&&!copia)extra=' · lector apagado';
  reloj=gs==='DOTA_GAMERULES_STATE_GAME_IN_PROGRESS'&&typeof s.clock==='number'?{c:typeof s.hora==='number'?s.hora:s.clock+(s.paused?0:Math.min(10,s.age||0)),p:!!s.paused,t:performance.now(),g:s.gold,bb:s.buyback,cd:s.buyback_cd}:null;
  const tarde=!!reloj&&s.age>25;document.body.classList.toggle('viejo',tarde);if(tarde)extra+=` · último dato hace ${Math.round(s.age)} s`;
  habs=reloj?s.habs||null:null;tals=s.tals;est={vida:s.vida,mana:s.mana,muertes:s.muertes,inseguro:s.inseguro,ok:s.ulti_ok,vivo:s.vivo};cosasDe(s);nuevasDe(s);ultiDe(s);sinUlti=!!reloj&&s.ulti===false;
  const nv=reloj?s.level||null:null;if(nv!==nivel){if(nivel&&nv===nivel+1)nivelT=Date.now();nivel=nv}
  if(muda())extra+=' · voz en silencio';avisoMuda();
  // en partida: tu oro y tus items
  const lv=gs==='DOTA_GAMERULES_STATE_GAME_IN_PROGRESS'||gs==='DOTA_GAMERULES_STATE_PRE_GAME'?{gold:s.gold,items:s.items}:null;
  if(JSON.stringify(lv)!==JSON.stringify(live)){live=lv;if(!ch)renderVs()}
  if(lv&&!lv.items)extra+=' · para ver tus compras, renueva el .cfg de Dota';
  pill('Dota: conectado'+extra,true);
  if(ch){render();ensure()}
  if(drafting||gs==='DOTA_GAMERULES_STATE_PRE_GAME'||gs==='DOTA_GAMERULES_STATE_GAME_IN_PROGRESS')saveDraft(s);
  return drafting;
}
// Tu próximo item. Primero el que ya empezaste a armar; si no, lo que sigue en la ruta de tu héroe (o el
// que le sigue, si sirve contra ellos y ya es hora de comprarlo); y si no hay ruta, lo mejor contra estos enemigos.
function proximo(){
  if(!Object.keys(IT).length||(own&&!pop[own])||!live||!live.items)return null;
  const c=hora(),falta=x=>!CHEAP.includes(x.key)&&x.key!=='aghanims_shard'&&!tiene(x.key)&&!progress(x.key).have;
  const contra=(st.e.length?counters(own).slice(0,6):[]).filter(falta),r=ruta(own).filter(falta);
  const armando=[...r,...contra].map(x=>({x,p:progress(x.key).pieces/(x.it.cost||1)})).filter(y=>y.p>=.3).sort((a,b)=>b.p-a.p)[0];
  if(armando)return armando.x;
  const sig=r.filter(x=>c===null||c<x.hi+480).slice(0,2); // lo que ya casi nadie compra a esta altura, se salta
  const urge=sig[1]&&c!==null&&c>=sig[1].lo&&contra.some(y=>y.key===sig[1].key)&&!contra.some(y=>y.key===sig[0].key);
  return (urge?sig[1]:sig[0])||contra[0]||null;
}
// --- Overlay: la página calcula y overlay.py solo dibuja ---
let ovOn=false,ovK='',ovT=0,ovCarga=false;
const ico=p=>((p||'').match(/dota_react\/((?:heroes|items|abilities)\/[a-z0-9_]+)\.png/)||[])[1]||''; // imagen que dibuja el overlay
// Panel para la tienda: lo que sigue en tu ruta y qué comprar contra cada amenaza de los rivales
function tienda(buy){
  const f=x=>{const g=progress(x.key);return [x.it.dname||x.key,!g?'':g.left?`Faltan ${num(g.left)}`:'Ya te alcanza',ico(x.it.img)]};
  const r=ruta(own).filter(x=>!tiene(x.key)).slice(0,4),sug=r.map(x=>{const y=f(x);y[1]+=(y[1]?', ':'')+cuando(x);return y}),ya=new Set(r.map(x=>x.key)),g={};
  for(const x of buy)if(!tiene(x.key)&&!ya.has(x.key))(g[x.tag]=g[x.tag]||[]).push(x);
  return {sug,contra:Object.entries(g).slice(0,3).map(([t,l])=>({t:'Contra '+NEED[t][0],h:st.e.map(e=>[e,Math.max(0,...(TH[e]||[]).filter(z=>z[0]===t).map(z=>z[1]))]).filter(z=>z[1]>=2).sort((a,b)=>b[1]-a[1]).slice(0,3).map(z=>ico(by[z[0]].img)),its:l.slice(0,2).map(x=>[x.it.dname||x.key,x.why,ico(x.it.img)])}))};
}
function publicar(s){
  ovOn=!!s.overlay;
  const drafting=DRAFT.includes(s.game_state);
  if(!ovOn||(!drafting&&s.game_state!=='DOTA_GAMERULES_STATE_GAME_IN_PROGRESS'))return;
  if((st.e.length||own)&&!ovCarga&&(!Object.keys(IT).length||(own&&!pop[own]))){ // los items se cargan aunque no se esté viendo esa pestaña
    ovCarga=true;Promise.all([loadItemsMeta(),own?loadPop(own).catch(()=>{pop[own]={}}):0]).catch(()=>{}).then(()=>setTimeout(()=>{ovCarga=false},2e4));
  }
  const n=st.a.length+st.e.length,listos=Object.keys(IT).length&&(!own||pop[own]),buy=st.e.length&&listos?counters(own).slice(0,6):[],d={match_id:s.match_id||'',avisos:[...AV.filter(avVe).map(x=>x[0]),...['tp','rosh','alijo','vari'].filter(k=>!av.no[k]),...(conWards()?['wards']:[])],recarga:av.no.cds?[]:recargando(),pct:n?Math.round(predict()*100):null,title:'',rows:[],icos:[],item:null,voz:muda()?'toca':'',flecha:!!av.flecha,arte};
  if(drafting){
    if(!n){const l=banList().l.slice(0,3);if(l.length){d.title='Qué banear';d.rows=l.map(x=>[x.h.localized_name,'']);d.icos=l.map(x=>ico(x.h.img))}}
    if(!d.rows.length){
      if(st.a.length>=5){d.title='Qué comprar contra ellos';d.rows=buy.slice(0,3).map(x=>[x.it.dname||x.key,'']);d.icos=buy.slice(0,3).map(x=>ico(x.it.img))}
      else{d.title=st.a.includes(own)?'Para tu equipo':'Qué pickear'+(pos==='mis'||pos==='all'?'':', '+POS[pos][0].toLowerCase());const l=suggest().slice(0,3);d.rows=l.map(x=>[x.h.localized_name,pct(x.s)]);d.icos=l.map(x=>ico(x.h.img))}
    }
  }else{
    const x=proximo(),h=own?toca(own):null;
    if(h&&h.nuevo){d.sube=h.nom[0].toUpperCase()+h.nom.slice(1);d.nivel=h.n;d.sube_ico=ico(h.img)}
    if(x){d.item=[x.it.dname||x.key,progress(x.key).left];d.item_ico=ico(x.it.img)}
    if(tip)d.tip=[tip.t,tip.d,tip.i];
    if(listos&&own)d.tienda=tienda(st.e.length?counters(own).slice(0,8):[]);
  }
  const k=JSON.stringify(d);
  if(k===ovK&&Date.now()-ovT<8000)return;
  ovK=k;ovT=Date.now();post('gsi/vista',d).catch(()=>{ovK=''});
}
async function pollGsi(atras){
  clearTimeout(gsiTimer);
  if(document.hidden&&!atras)return; // al volver a la página se consulta de inmediato
  let wait=2500;
  try{
    const r=await fetch('gsi/state',{cache:'no-store'});if(!r.ok)throw 0;
    const s=await r.json();
    if(window.CELULAR&&H.length)CELULAR.copia(s);
    gsiUlt=s;if(window.DOTA_OK!==!!s.connected){window.DOTA_OK=!!s.connected;dispatchEvent(new Event('dota'))}
    if(!s.connected){pill('Dota: sin conectar');reloj=null;if(live){live=null;renderVs()}}
    else if(H.length){if(applyState(s))wait=800;else if(reloj)wait=1000;if(!window.CELULAR)publicar(s)}
    ovOn=!!s.overlay;
  }catch(e){if(e instanceof TypeError||e===0||e instanceof SyntaxError){gsiUlt=false;pill(window.CELULAR?'Sin conexión con tu PC':'Sin conexión con el receptor')}else console.error(e)}
  if(view==='estado')renderEstado();
  if(view==='inicio'&&H.length)renderAhora();
  if(!document.hidden)gsiTimer=setTimeout(pollGsi,wait); // en segundo plano lo llama el worker
}
document.addEventListener('visibilitychange',()=>{if(!document.hidden)pollGsi()});

async function init(){
  msg('Cargando héroes…');fallo='';barraVoz();if(view==='inicio')renderBanner();
  try{
    H=(await cached('hs2',`${API}/heroStats`,864e5,slimHeroes)).sort((a,b)=>a.localized_name.localeCompare(b.localized_name));
    by={};for(const h of H)by[h.id]=h;
    for(const k of ['a','e','b'])st[k]=(st[k]||[]).filter(id=>by[id]);
    if(acc===null){try{acc=(await(await fetch('config.json',{cache:'no-cache'})).json()).account||''}catch(e){acc=''}$('acc').value=acc}
    await Promise.all([loadModel(),loadThreats()]);loadHist().then(()=>{if(H.length)render()});importOD(fresh).then(ok=>{if(ok)loadHist().then(render)});
    if(['#draft','#estado','#items','#historial','#avisos','#ajustes'].includes(location.hash))setView(location.hash.slice(1));else setView('inicio');
    msg(status());render();await loadMe();await ensure();
  }catch(e){msg('No se pudo cargar OpenDota: '+e.message+' — revisa tu conexión a internet.');fallo=e.message;render();if(view==='items')verTiers()}
}
init().then(()=>{pollGsi();});
