// --- Casillas de los equipos ---
function slot(id,side,i,tu){
  const h=by[id];
  if(!h)return `<button class="slot ${tu?'tu':'vacio'}" data-side="${side}" ${tu?'data-yo':''} aria-label="${tu?'Poner tu héroe':side==='a'?'Añadir a mi equipo':'Añadir enemigo'}">${tu?'Tu pick':I('mas')}</button>`;
  const mio=h.id===own&&side==='a',de=auto[id]?['Detectado','lo leyó el lector']:mio&&gsiUlt&&gsiUlt.hero_id===id?['Dota','lo dijo Dota']:['Manual','lo pusiste tú'];
  return `<button class="slot ${mio?'own':''}" data-side="${side}" data-id="${h.id}" title="${esc(h.localized_name)}: ${de[1]}. Púlsalo para cambiarlo o quitarlo" aria-label="${esc(h.localized_name)}, ${de[1]}. Cambiar o quitar">${foto(h)}<i class="de ${auto[id]?'':'m'}">${mio?'Tú · ':''}${de[0]}</i><span>${esc(h.localized_name)}</span></button>`;
}
let vistos=new Set([...st.a,...st.e]);
function ilumina(){ // un pick nuevo ilumina su casilla una sola vez
  const ya=new Set([...st.a,...st.e]);
  for(const id of ya)if(!vistos.has(id)){const b=document.querySelector(`#vDraft .slot[data-id="${id}"]`);if(b)b.classList.add('nuevo')}
  vistos=ya;
}
function render(){
  S.set('draft',st);S.set('own',own);S.set('auto',auto);S.set('ign',[...ign]);
  const yaElegi=st.a.includes(own),lado=side==='1'?'Radiant':side==='-1'?'Dire':'',otro=side==='1'?'Dire':side==='-1'?'Radiant':'';
  pinta($('aS'),[0,1,2,3,4].map(i=>slot(st.a[i],'a',i,!yaElegi&&i===st.a.length)).join(''));
  pinta($('eS'),[0,1,2,3,4].map(i=>slot(st.e[i],'e',i)).join(''));
  ilumina();pinta($('aT'),`Tu equipo${lado?' · '+lado:''}<small>${st.a.length} / 5</small>`);pinta($('eT'),`Enemigos${otro?' · '+otro:''}<small>${st.e.length} / 5</small>`);
  pinta($('bS'),'<span>Bans</span>'+st.b.map(id=>`<button data-side="b" data-id="${id}" title="Quitar el ban de ${esc(by[id].localized_name)}" aria-label="Quitar el ban de ${esc(by[id].localized_name)}">${foto(by[id],'avatars')}<span>${esc(by[id].localized_name)}</span>${I('cierra')}</button>`).join('')+(st.b.length?'':'<em>Ninguno</em>'));
  $('undo').disabled=!hist.length;
  const m=st.a.length>=3?missing(st.a):[];
  $('warn').textContent=m.length&&st.a.length<5?'Le falta a tu equipo: '+m.map(r=>ROLES[r]).join(', ')+'.':'';

  const p=predict(),n=st.a.length+st.e.length;
  $('pct').textContent=Math.round(p*100)+'%';
  $('pctR').textContent=100-Math.round(p*100)+'%';$('pb').style.width=Math.round(p*1000)/10+'%';
  $('pfase').textContent=!n?'':n<10?`Estimación con ${n} de 10 héroes`:'Estimación con el draft completo';

  $('how').textContent=(M
    ?`Modelo entrenado con ${M.matches.toLocaleString('es')} partidas All Pick de tu rango${M.patch?' del parche '+M.patch:''} (${M.trained_at.slice(0,10)}). Acierta ${dec(M.test_accuracy*100)}% en partidas que no había visto; sin mirar el draft se acierta ${dec(M.test_baseline*100)}%.${M.useful?'':' Por ahora el draft casi no ayuda a predecir: úsalo solo como guía.'}`
    :'Todavía no hay modelo: el puntaje usa los winrates de tu rango y los enfrentamientos de OpenDota.')
    +(M&&M.ally?Object.keys(M.ally).length?' También cuenta qué héroes ganan más juntos.':' Los héroes que ganan juntos no se cuentan: con tus partidas no mejoraban la predicción.':'')
    +' El puntaje de cada héroe ordena la lista; no es un porcentaje de victoria.';
  $('roles').hidden=st.a.length>=5;$('sugVs').hidden=st.a.length<5;
  $('sugT').textContent=st.a.length>=5?'Qué comprar contra ellos':st.a.includes(own)?'Para tu equipo':'Mejores picks';
  $('sugC').hidden=st.a.length>=5;
  renderVs();
  $('posc').hidden=st.a.length>=5||st.a.includes(own);
  pinta($('posc'),opcionesPos());$('posc').value=String(pos);
  renderBans();
  pintaFoco($('roles'),`<select id="rolsel" aria-label="Tipo de héroe"><option value="">Cualquier tipo</option>${Object.entries(ROLES).map(([k,v])=>`<option value="${k}" ${role===k?'selected':''}>${v}</option>`).join('')}</select>`+
    `<button data-pool aria-pressed="${onlyPool}">★ Solo mi pool</button>`);

  const todos=H.length?suggest(true):[],sg=todos.slice(0,$('sug').classList.contains('todo')?999:10),mg=myGames(),mira=todos.some(x=>x.h.id===insp)?insp:sg.length?sg[0].h.id:0;
  mueve($('sug'),()=>pintaFoco($('sug'),sg.length?sg.map(x=>{
    const r=mg[x.h.id];
    return `<li data-id="${x.h.id}" tabindex="0" ${x.h.id===mira?'aria-current="true"':''}>${foto(x.h)}<div><b>${esc(x.h.localized_name)}${pool.has(x.h.id)?' <span class="estrella" title="En tu pool">★</span>':''}</b><small>${r?`Ganaste ${r.w} de ${r.g}`:Object.keys(mg).length?'No lo juegas':''}</small></div><span class="sc ${x.s<0?'n':''}">${pct(x.s)}</span></li>`;
  }).join(''):st.a.length>=5?'':`<li class="nada">${onlyPool&&!pool.size?'Tu pool está vacío. <button data-dpool>Editar mi pool</button>':'Ningún héroe cumple estos filtros. Prueba con otra posición o quita “Solo mi pool”.'}</li>`));
  $('mas').hidden=todos.length<=10;
  detalle(todos);
  const gana=lado?`Probabilidad de que gane ${lado}`:'Probabilidad de ganar';
  $('pnote').textContent=!n?'Se mueve cuando salgan héroes':sg.length?`${Math.round(conEl(sg[0].h.id)*100)}% ${yaElegi?'con':'si eliges'} ${sg[0].h.localized_name}`:gana;
  titular();
  if(view==='inicio')renderInicio();
  dispatchEvent(new Event('draft'));
}
function celda(h,us){return `<button class="h ${us?'used':''} ${pool.has(h.id)?'star':''}" data-id="${h.id}" title="${esc(h.localized_name)}">${foto(h)}<span>${esc(h.localized_name)}</span></button>`}

// Lo que cambia tu estimación si entra ese héroe: el mismo cálculo de arriba, sin el extra por roles
const conEl=id=>predict([...st.a,id],st.e,st.a.includes(own)?own:id);
// --- Detalle del héroe que estás mirando. Mirarlo no cambia el draft ---
let insp=0,porqueAb=true;
$('pickDetail').addEventListener('toggle',e=>{porqueAb=e.target.open},true);
const puestos=id=>(PO[id]||[]).map(p=>POS[p][0]).join(' o ');
const fichita=(id,v)=>`<button class="mini" data-he="${id}">${foto(by[id])}<span>${esc(by[id].localized_name)}</span><b class="${v>=0?'w':'x'}">${pct(v)}</b></button>`;
function detalle(todos){
  const box=$('pickDetail');box.hidden=!todos.length;if(!todos.length){pinta(box,'');return}
  const x=todos.find(t=>t.h.id===insp)||todos[0],h=x.h,mg=myGames(),r=mg[h.id],yo=st.a.includes(own),tot=l=>l.reduce((t,v)=>t+v.a,0);
  const fac=[['Fuerza en tu rango',x.base],...(x.vs.length?[['Contra ellos',tot(x.vs)]]:[]),...(x.con.length&&M&&M.ally&&Object.keys(M.ally).length?[['Con tu equipo',tot(x.con)]]:[])],mx=Math.max(.05,...fac.map(f=>Math.abs(f[1])));
  const ord=l=>[...l].sort((a,b)=>b.a-a.a),bien=ord(x.vs).filter(v=>v.a>.003).slice(0,2),mal=ord(x.vs).reverse().filter(v=>v.a<-.003).slice(0,2),con=ord(x.con).filter(v=>v.a>.003).slice(0,2);
  const conf=yo?null:todos.find(t=>t!==x&&(pool.has(t.h.id)||(mg[t.h.id]||{g:0}).g>=5)),grupo=(t,l)=>l.length?`<div><h4>${t}</h4>${l.map(v=>fichita(v.e,v.a)).join('')}</div>`:'';
  pinta(box,`<div class="dtop"><div class="cara">${foto(h,'covers')}</div>
    <div class="dsob"><div class="dcab"><div><h3>${esc(h.localized_name)}</h3><span>${[puestos(h.id),r?`ganaste ${r.w} de ${r.g}`:Object.keys(mg).length?'no lo juegas':''].filter(Boolean).join(', ')}</span></div><div class="pts"><b class="${x.s<0?'x':''}">${pct(x.s)}</b><small>puntaje</small></div></div>
    <p id="porque">${esc(porque(x))}</p></div></div>
    <div class="dcu"><div class="acc"><button class="pri" data-mas="${h.id}">${yo?'Poner en mi equipo':`Elegir a ${esc(h.localized_name)}`}</button><button data-fic="${h.id}">Ver ficha</button>${conf?`<button data-ver="${conf.h.id}"><span class="estrella">★</span> De los tuyos: ${esc(conf.h.localized_name)} ${pct(conf.s)}</button>`:''}</div>
    <details ${porqueAb?'open':''}><summary>Ver por qué</summary><div class="fx">${fac.map(([n,v])=>{const a=Math.min(50,Math.abs(v)/mx*50);return `<span>${n}</span><div class="div"><i style="--b:var(--${v>=0?'al':'en'});width:${a.toFixed(1)}%;left:${(v>=0?50:50-a).toFixed(1)}%"></i></div><b class="${v>=0?'w':'x'}">${pct(v)}</b>`}).join('')}</div>
    <div class="cx">${grupo('Fuerte contra',bien)}${grupo('Cuidado con',mal)}${grupo('Combina con',con)}</div>
    ${M?`<p style="margin:14px 0 0">Tu estimación pasaría de ${Math.round(predict()*100)}% a <b>${Math.round(conEl(h.id)*100)}%</b>.</p>`:''}
    <div class="note">El puntaje ordena la lista: junta esto, tu historial y los roles que faltan.</div></details></div>`);
}
function mira(id){insp=id;render();if(matchMedia('(max-width:900px)').matches)$('pickDetail').scrollIntoView({block:'start',behavior:'smooth'})}
$('pickDetail').addEventListener('click',e=>{const b=e.target.closest('button');if(!b||b.dataset.he)return;if(b.dataset.ver)return mira(+b.dataset.ver);if(b.dataset.fic)return abreFicha(+b.dataset.fic);const id=+b.dataset.mas;if(!st.a.includes(own))own=id;insp=0;add(id,'a')});
// En una frase, por qué conviene
function porque(x){
  const n=x.h.localized_name,b=x.vs.filter(v=>v.a>.005).sort((a,b)=>b.a-a.a).slice(0,2).map(v=>by[v.e].localized_name),f=x.fill.map(r=>ROLES[r].toLowerCase());
  const c=x.con.filter(v=>v.a>.005).sort((a,b)=>b.a-a.a).slice(0,2).map(v=>by[v.e].localized_name);
  const t=[b.length?`${n} es fuerte contra ${b.join(' y ')}.`:'',c.length?`${b.length?'Combina':n+' combina'} bien con ${c.join(' y ')}.`:'',f.length?`Le aporta ${f.slice(0,2).join(' y ')} a tu equipo.`:''].filter(Boolean);
  return t.length?t.join(' '):`${n} es de los más fuertes de tu rango ahora.`;
}
const drop=id=>{for(const k of ['a','e','b'])st[k]=st[k].filter(x=>x!==id);delete auto[id]};
function clearDraft(){if(pos!=='mis')S.set('pos',pos='mis');posAuto=posMano=false;libres=[];st={a:[],e:[],b:[]};own=0;insp=0;planH=0;dVer='ban';auto={};ign.clear()}
function add(id,k){
  if(k==='p'){pool.has(id)?pool.delete(id):pool.add(id);S.set('pool',[...pool]);return render()}
  if([...st.a,...st.e,...st.b].includes(id))return;
  if(k!=='b'&&st[k].length>=5)return tostada(k==='a'?'Tu equipo ya tiene 5 héroes. Quita uno primero.':'Los rivales ya tienen 5 héroes. Quita uno primero.');
  hist.push({op:'add',id});ign.delete(id);st[k].push(id);if(hist.length>60)hist.shift();
  render();ensure();
  conDeshacer(by[id].localized_name+{a:', a tu equipo',e:', a los rivales',b:', baneado'}[k]);
}
function remove(k,id){hist.push({op:'rm',id,k,own:own===id});drop(id);ign.add(id);if(own===id)own=0;render();conDeshacer(`Quitaste a ${by[id].localized_name}`)}
function undo(){
  const h=hist.pop();if(!h)return;
  if(h.op==='add'){drop(h.id);ign.add(h.id);if(own===h.id)own=0}
  else if(h.op==='rm'){ign.delete(h.id);if(![...st.a,...st.e,...st.b].includes(h.id)&&(h.k==='b'||st[h.k].length<5)){st[h.k].push(h.id);if(h.own)own=h.id}}
  else{st=h.st;own=h.own;auto=h.auto;ign=new Set(h.ign||[])}
  render();ensure();
}

// --- Poner, cambiar o quitar un héroe: se toca la casilla ---
let sl={k:'e',id:0,yo:false};
function abreSlot(k,id=0,yo=false){sl={k,id,yo};$('dsQ').value='';dibujaSlot();abreD($('dSlot'));$('dsG').scrollTop=0;$('dsQ').focus()}
function dibujaSlot(){
  const q=$('dsQ').value.trim(),{k,id,yo}=sl,usados=new Set([...st.a,...st.e,...st.b]);
  $('dsT').textContent=id?`Cambiar a ${by[id].localized_name}`:yo?'¿Qué héroe eliges tú?':k==='b'?`Bans: ${st.b.length}`:`${k==='a'?'Mi equipo':'Enemigos'}: ${st[k].length} de 5`;
  $('dsD').hidden=!id;$('dsS').hidden=!!id||yo;
  document.querySelectorAll('#dsS button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.k===k));
  const l=q?H.filter(h=>score(h,q)>0).sort((a,b)=>score(b,q)-score(a,q)):H;
  $('dsG').innerHTML=l.map(h=>{const aqui=!id&&!yo&&st[k].includes(h.id);return celda(h,usados.has(h.id)).replace('<button class="h',`<button ${usados.has(h.id)&&!aqui?'disabled':''} class="h ${aqui?'aqui':''}`)}).join('')||'<div class="note">Ningún héroe con ese nombre.</div>';
}
function ponSlot(n){
  const {k,id,yo}=sl;
  if(id){ // cambio: queda en la misma casilla
    hist.push({op:'reset',st:{a:[...st.a],e:[...st.e],b:[...st.b]},own,auto:{...auto},ign:[...ign]});
    const i=st[k].indexOf(id);drop(id);ign.add(id);ign.delete(n);st[k].splice(i<0?st[k].length:i,0,n);if(own===id)own=n;
    $('dSlot').close();render();ensure();return conDeshacer(`${by[n].localized_name} en lugar de ${by[id].localized_name}`);
  }
  if(st[k].includes(n)){remove(k,n);return dibujaSlot()}
  if(k!=='b'&&st[k].length>=5)return;
  if(yo)own=n;
  add(n,k);$('dsQ').value='';
  if(yo||k!=='b'&&st[k].length>=5)$('dSlot').close();else{const y=$('dsG').scrollTop;dibujaSlot();$('dsG').scrollTop=y;$('dsQ').focus()}
}
$('dsG').addEventListener('click',e=>{const b=e.target.closest('.h');if(b)ponSlot(+b.dataset.id)});
$('dsQ').addEventListener('input',dibujaSlot);
$('dsQ').addEventListener('keydown',e=>{if(e.key!=='Enter')return;e.preventDefault();const b=$('dsQ').value.trim()&&$('dsG').querySelector('.h:not(:disabled):not(.aqui)');if(b)ponSlot(+b.dataset.id)});
$('dsS').addEventListener('click',e=>{const b=e.target.closest('button');if(b)abreSlot(b.dataset.k)});
$('dsD').addEventListener('click',()=>{$('dSlot').close();remove(sl.k,sl.id)});
$('dsX').addEventListener('click',()=>$('dSlot').close());
$('dSlot').addEventListener('click',e=>{if(e.target===$('dSlot'))$('dSlot').close()});
const TIT={inicio:'Plan',draft:'Draft',avisos:'Partida',historial:'Progreso',items:'Héroes',estado:'Conexión',ajustes:'Ajustes'};
function titular(){$('titulo').textContent=TIT[view]}
document.querySelector('#vDraft').addEventListener('click',e=>{
  const b=e.target.closest('button[data-side]');if(!b)return;
  const {side,id}=b.dataset;
  if(side==='b'&&id)remove('b',+id);else if(id||'yo' in b.dataset)abreSlot(side,+id||0,'yo' in b.dataset);else destino(side);
});
$('mas').addEventListener('click',()=>{const t=$('sug').classList.toggle('todo');render();$('mas').textContent=t?'Ver menos':'Ver más';$('mas').setAttribute('aria-expanded',t)});
$('sug').addEventListener('click',e=>{const li=e.target.closest('li[data-id]');if(li)mira(+li.dataset.id)});
$('roles').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if('pool' in b.dataset){if(!pool.size&&!onlyPool)return abrePool();onlyPool=!onlyPool;render()}});
$('roles').addEventListener('change',e=>{role=e.target.value||null;render()});
$('posc').addEventListener('change',e=>ponPos(e.target.value));
$('bans').addEventListener('click',e=>{const b=e.target.closest('button[data-id]');if(b)add(+b.dataset.id,'b')});
$('br').addEventListener('change',e=>ponBr(e.target.value));
$('side').addEventListener('change',e=>{side=e.target.value;S.set('side',side);render()});
$('acc').addEventListener('change',e=>{acc=e.target.value.replace(/\D/g,'');S.set('acc',acc);loadMe()});
$('reset').addEventListener('click',()=>{hist.push({op:'reset',st,own,auto,ign:[...ign]});clearDraft();render();conDeshacer('Draft borrado')});
// --- Escribir un héroe: Enter va al destino marcado, Mayús+Enter a tu equipo y Ctrl+Enter a los bans ---
let dk='e',dsel=0;
const NOMK={a:'tu equipo',e:'los enemigos',b:'los bans'};
const hallados=()=>{const q=$('dQ').value.trim();return q?H.filter(h=>score(h,q)>0).sort((a,b)=>score(b,q)-score(a,q)).slice(0,8):[]};
const donde=id=>['a','e','b'].find(k=>st[k].includes(id));
function pintaDestino(){document.querySelectorAll('#dT button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.k===dk))}
function destino(k){dk=k;pintaDestino();if(view!=='draft')setView('draft');$('dQ').focus()}
function buscaD(){
  const q=$('dQ').value.trim(),l=hallados(),caja=$('dR');$('dE').textContent='';dsel=Math.min(dsel,Math.max(0,l.length-1));
  caja.hidden=!q;$('dQ').setAttribute('aria-expanded',!!q);if(q&&l.length)$('dQ').setAttribute('aria-activedescendant','dr'+dsel);else $('dQ').removeAttribute('aria-activedescendant');
  pinta(caja,!q?'':l.length?l.map((h,i)=>{const k=donde(h.id);return `<div role="option" id="dr${i}" data-id="${h.id}" aria-selected="${i===dsel}" ${k?'aria-disabled="true"':''}>${foto(h)}<b>${esc(h.localized_name)}</b><small>${k?'Ya está en '+NOMK[k]:''}</small></div>`}).join(''):'<p>Ningún héroe con ese nombre.</p>');
}
function escribe(k,id){ // lo escrito solo se borra si el héroe entró
  const l=hallados(),h=id?by[id]:l[dsel];if(!$('dQ').value.trim())return;
  const no=!h?'Ningún héroe con ese nombre. Prueba con otra forma de escribirlo.':donde(h.id)?`${h.localized_name} ya está en ${NOMK[donde(h.id)]}.`:k!=='b'&&st[k].length>=5?`${k==='a'?'Tu equipo':'El equipo enemigo'} ya tiene 5 héroes. Quita uno primero.`:'';
  if(no){$('dE').textContent=no;$('dQ').focus();return}
  add(h.id,k);$('dQ').value='';dsel=0;buscaD();$('dQ').focus();
}
$('dT').addEventListener('click',e=>{const b=e.target.closest('button');if(b)destino(b.dataset.k)});
$('dQ').addEventListener('input',()=>{dsel=0;buscaD()});
$('dQ').addEventListener('keydown',e=>{
  const n=hallados().length;
  if(e.key==='Enter'){e.preventDefault();escribe(e.ctrlKey||e.metaKey?'b':e.shiftKey?'a':dk)}
  else if((e.key==='ArrowDown'||e.key==='ArrowUp')&&n){e.preventDefault();dsel=(dsel+(e.key==='ArrowDown'?1:n-1))%n;buscaD();$('dr'+dsel).scrollIntoView({block:'nearest'})}
  else if(e.key==='Escape'){e.preventDefault();if($('dQ').value){$('dQ').value='';dsel=0;buscaD()}else $('dQ').blur()}
});
$('dR').addEventListener('mousedown',e=>e.preventDefault()); // el foco sigue en lo que escribes
$('dR').addEventListener('click',e=>{const o=e.target.closest('[data-id]');if(o)escribe(e.ctrlKey?'b':e.shiftKey?'a':dk,+o.dataset.id)});
$('dQ').addEventListener('blur',()=>{$('dR').hidden=true});$('dQ').addEventListener('focus',buscaD);
$('dTodos').addEventListener('click',()=>abreSlot(dk));
$('undo').addEventListener('click',undo);
pintaDestino();
