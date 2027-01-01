// Cambiar de pantalla, teclas, clic derecho y botones que llevan a otro sitio
const MAIN=document.querySelector('main'),PANT=[['inicio','vInicio'],['draft','vDraft'],['avisos','vAvisos'],['historial','vHist'],['items','vItems'],['estado','vEstado'],['ajustes','vAjustes']];
let antesAj='inicio';
function setView(v,id){
  if(view==='items'&&!ih)gy=MAIN.scrollTop; // la galería vuelve a donde la dejaste
  if(v==='ajustes'&&view!=='ajustes')antesAj=view;
  const otra=v!==view;view=v;document.body.dataset.v=v;
  document.querySelectorAll('#nav button[data-v]').forEach(b=>b.dataset.v===v?b.setAttribute('aria-current','page'):b.removeAttribute('aria-current'));
  for(const [k,i] of PANT)$(i).hidden=k!==v;
  if(v!=='items'||id)MAIN.scrollTop=0;
  if(v==='historial')loadHist();
  if(v==='inicio'){renderInicio();loadHist()}
  if(v==='draft'&&H.length)render();
  if(v==='estado')renderEstado();
  if(v==='ajustes')renderAjustes();
  if(v==='avisos'){renderAv();renderVs()}
  if(v==='items'&&H.length){if(id)showItems(id);else{ih=null;verTiers();MAIN.scrollTop=gy}}
  if(otra&&mueveOk()){const e=$(PANT.find(p=>p[0]===v)[1]);e.animate([{opacity:0,transform:'translateY(8px)'},{opacity:1,transform:'none'}],{duration:200,easing:'ease-out'})}
  brasas();$('pieT').textContent=PIE[v]||'';titular();
  try{history.replaceState(null,'','#'+v)}catch(e){}
}
document.querySelectorAll('#nav button[data-v]').forEach((b,i)=>{
  b.title=`${b.textContent.trim()} (tecla ${b.dataset.v==='ajustes'?0:i+1})`;b.setAttribute('aria-label',b.textContent.trim());
  b.addEventListener('click',()=>{if(b.dataset.v==='items')pila=[];setView(b.dataset.v)});
});
$('gsi').addEventListener('click',()=>setView('estado'));
// Botones que llevan a otro sitio, estén en la pantalla que estén
const IR={bans:()=>{dVer='ban';setView('draft');render()},tiers:()=>{pila=[];$('gOrd').value='tier';$('gPos').value=tpos=pos;gy=0;setView('items')},ruta:()=>{const h=delPlan();if(h)abreFicha(h.id)},corregir:()=>{setView('draft');$('dQ').focus()}};
document.addEventListener('click',e=>{
  const b=e.target.closest('[data-ir],[data-he],[data-dpool],[data-ovp],[data-ajv],[data-voz]');if(!b||b.closest('#menu'))return;
  const d=b.dataset;
  if(d.he)abreFicha(+d.he);else if(d.ir)(IR[d.ir]||(()=>setView(d.ir)))();
  else if('dpool' in d)abrePool();else if('ovp' in d)pruebaOv();else if('ajv' in d)irAjustes('ajVoz');else if('voz' in d)ponVoz();
});
const PIE={inicio:'1 a 6 cambian de pantalla · Ctrl K busca un héroe',draft:'/ escribe un héroe · ↑ ↓ recorren la lista · Ctrl Z deshace · clic derecho: más opciones',avisos:'Ctrl Alt R: murió Roshan · Ctrl Alt O: mostrar u ocultar el overlay',historial:'↑ ↓ recorren las partidas · clic derecho: más opciones',items:'Las flechas recorren los héroes · Enter abre la ficha · S lo marca en tu pool',ajustes:'0 vuelve a donde estabas',estado:'6 abre esta pantalla'};
$('pieT').textContent=PIE.inicio;
const buscarH=()=>{pila=[];if(view!=='items'||ih)setView('items');$('hq').focus();$('hq').select()};
$('buscar').addEventListener('click',buscarH);

// --- Clic derecho: qué se puede hacer con lo que tocaste ---
const M0=$('menu');let antesM=null;
const cierraM=()=>{if(!M0.hidden){M0.hidden=true;if(antesM&&antesM.isConnected)antesM.focus({preventScroll:true})}};
function opciones(t){
  const g=t.closest('#lista .g');
  if(g){const p=HG.find(x=>x.id===g.dataset.m);return [[esc((by[p.own]||{}).localized_name||'Partida')],['Ver nota',()=>verNota(p)],...(by[p.own]?[['Ver ficha del héroe',()=>abreFicha(p.own)]]:[]),0,['Borrar partida',()=>confirmaB(p.id)]]}
  const e=t.closest('[data-id],[data-he]'),id=e&&+(e.dataset.id||e.dataset.he),h=by[id];if(!h)return null;
  const k=donde(id),llevo=st.a.includes(own);
  return [[esc(h.localized_name)],...(k?[['Cambiar por otro',()=>{setView('draft');abreSlot(k,id)}],['Quitar del draft',()=>remove(k,id)]]:[...(!llevo&&st.a.length<5?[['Elegirlo para mí',()=>{own=id;insp=0;add(id,'a')}]]:[]),...(st.a.length<5?[['Poner en mi equipo',()=>add(id,'a')]]:[]),...(st.e.length<5?[['Poner con los enemigos',()=>add(id,'e')]]:[]),['Marcar como baneado',()=>add(id,'b')]]),0,
    ...(view==='items'&&ih===id?[]:[['Ver ficha',()=>abreFicha(id)]]),[pool.has(id)?'Quitar de mi pool':'Agregar a mi pool',()=>{estrella(id);tostada(pool.has(id)?`${h.localized_name}, en tu pool`:`${h.localized_name} ya no está en tu pool`)}]];
}
function confirmaB(id){const b=[...document.querySelectorAll('#lista .g')].find(x=>x.dataset.m===id);if(!b)return;b.querySelector('[data-del]').click();tostada('Pulsa otra vez “Borrar” en la partida para confirmar.')}
function abreM(t,x,y){
  const l=opciones(t);if(!l)return false;
  antesM=document.activeElement;M0.innerHTML=l.map((o,i)=>!o?'<hr>':o[1]?`<button role="menuitem" data-i="${i}">${o[0]}</button>`:`<b>${o[0]}</b>`).join('');M0.hidden=false;
  M0.style.left=Math.max(4,Math.min(x,innerWidth-M0.offsetWidth-6))+'px';M0.style.top=Math.max(4,Math.min(y,innerHeight-M0.offsetHeight-6))+'px';
  M0.onclick=e=>{const b=e.target.closest('button');if(b){cierraM();l[b.dataset.i][1]()}};M0.querySelector('button').focus();return true;
}
document.addEventListener('contextmenu',e=>{
  if(!matchMedia('(hover:hover)').matches||e.target.closest('input,code,a')||String(getSelection()))return;
  e.preventDefault();cierraM();if(document.querySelector('dialog[open]'))return;
  const r=e.target.getBoundingClientRect();abreM(e.target,e.clientX||r.left+20,e.clientY||r.top+20);
});
addEventListener('pointerdown',e=>{if(!M0.contains(e.target))cierraM()},true);addEventListener('blur',cierraM);addEventListener('resize',cierraM);
M0.addEventListener('keydown',e=>{const l=[...M0.querySelectorAll('button')],i=l.indexOf(document.activeElement);if(e.key==='Escape')cierraM();else if(e.key==='ArrowDown')l[(i+1)%l.length].focus();else if(e.key==='ArrowUp')l[(i+l.length-1)%l.length].focus();else return;e.preventDefault();e.stopPropagation()});

// --- Teclas ---
const escribiendo=()=>/^(INPUT|SELECT|TEXTAREA)$/.test(document.activeElement.tagName);
document.addEventListener('keydown',e=>{
  const dlg=document.querySelector('dialog[open]'),ctrl=e.ctrlKey||e.metaKey,k=e.key.toLowerCase();
  if(dlg||!M0.hidden)return;
  if(ctrl&&k==='k'){e.preventDefault();return buscarH()}
  if(ctrl&&k==='z'&&view==='draft'&&(!escribiendo()||document.activeElement===$('dQ')&&!$('dQ').value)){e.preventDefault();return undo()}
  if(ctrl||e.altKey||escribiendo())return;
  const nav=document.querySelectorAll('#nav button[data-v]')[+k-1];
  if(/^[1-6]$/.test(k)&&nav)return nav.click();
  if(k==='0')return setView(view==='ajustes'?antesAj:'ajustes');
  if(k==='/'){e.preventDefault();return view==='items'?buscarH():destino(dk)}
  if(view==='items')return flechasH(e);
  if(e.key==='Escape')return;
  const [caja,it]=view==='draft'?['sug','li[data-id]']:view==='historial'&&subH==='part'?['lista','.g']:[];if(!caja)return;
  const act=document.activeElement;if(act!==document.body&&!$(caja).contains(act))return; // en otro control, sus teclas son suyas
  const l=[...$(caja).querySelectorAll(it)];if(!l.length)return;const i=l.findIndex(x=>x.hasAttribute('aria-current'));
  if(e.key==='ArrowDown'||e.key==='ArrowUp'){e.preventDefault();const n=Math.max(0,Math.min(l.length-1,i+(e.key==='ArrowDown'?1:-1)));l[n].click();const x=$(caja).querySelectorAll(it)[n];if(x){x.scrollIntoView({block:'nearest'});x.focus({preventScroll:true})}}
  else if(e.key==='Enter'&&i>=0&&(act===document.body||act.matches(it))){e.preventDefault();e.stopImmediatePropagation();const en=act.matches(it)?l.indexOf(act):i;if(en!==i)return l[en].click();if(view==='draft'){const b=$('pickDetail').querySelector('[data-mas]');if(b)b.click()}}
},true);
$('sug').addEventListener('dblclick',e=>{const b=e.target.closest('li[data-id]')&&$('pickDetail').querySelector('[data-mas]');if(b)b.click()});
