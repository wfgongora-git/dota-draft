// Ajustes: secciones, mi pool y restaurar
const secAj=sec=>{document.querySelectorAll('.ajn button').forEach(b=>b.dataset.sec===sec?b.setAttribute('aria-current','true'):b.removeAttribute('aria-current'));$(sec).scrollIntoView({block:'start',behavior:mueveOk()?'smooth':'auto'})};
function irAjustes(sec){setView('ajustes');secAj(sec)}
document.querySelector('.ajn').addEventListener('click',e=>{const b=e.target.closest('button');if(b)secAj(b.dataset.sec)});
// --- Mis héroes: se marcan aquí, desde cualquier pantalla ---
function dibujaPool(){
  const q=$('dpQ').value.trim(),mg=myGames(),g=h=>(mg[h.id]||{g:0}).g;
  $('dpN').textContent=pool.size?`${pool.size} ${pool.size===1?'elegido':'elegidos'}${pool.size<3?'. Con 3 o más sale a quién banear.':''}`:'Marca los que juegas. Con 3 o más sale a quién banear.';
  $('dpF').hidden=!Object.keys(mg).length;$('dpB').hidden=!pool.size;
  $('dpG').innerHTML=(q?H.filter(h=>score(h,q)>0).sort((a,b)=>score(b,q)-score(a,q)):[...H].sort((a,b)=>g(b)-g(a))).map(h=>celda(h).replace('<button ',`<button aria-pressed="${pool.has(h.id)}" `)).join('')||'<div class="note">Ningún héroe con ese nombre.</div>';
}
function abrePool(){$('dpQ').value='';$('dpD').hidden=true;dibujaPool();abreD($('dPool'));$('dpG').scrollTop=0;$('dpQ').focus()}
const guardaPool=()=>{S.set('pool',[...pool]);dibujaPool()};
$('dpG').addEventListener('click',e=>{const b=e.target.closest('.h');if(!b)return;const id=+b.dataset.id,y=$('dpG').scrollTop;pool.has(id)?pool.delete(id):pool.add(id);guardaPool();$('dpG').scrollTop=y;const n=$('dpG').querySelector(`[data-id="${id}"]`);if(n)n.focus({preventScroll:true})});
$('dpQ').addEventListener('input',dibujaPool);
$('dpQ').addEventListener('keydown',e=>{if(e.key!=='Enter')return;e.preventDefault();const b=$('dpQ').value.trim()&&$('dpG').querySelector('.h');if(!b)return;const id=+b.dataset.id;pool.has(id)?pool.delete(id):pool.add(id);$('dpQ').value='';guardaPool()});
$('dpF').addEventListener('click',()=>{const l=Object.entries(myGames()).filter(([id,r])=>by[id]&&r.g>=3).sort((x,y)=>y[1].g-x[1].g).slice(0,20);if(!l.length){$('dpN').textContent='Todavía no tienes héroes con 3 partidas o más.';return}l.forEach(([id])=>pool.add(+id));guardaPool()});
$('dpB').addEventListener('click',()=>{const antes=[...pool],solo=onlyPool;pool.clear();onlyPool=false;guardaPool();$('dpD').hidden=false;$('dpD').onclick=()=>{pool=new Set([...antes,...pool]);onlyPool=solo;$('dpD').hidden=true;guardaPool();$('dpQ').focus()};$('dpD').focus()});
$('dpX').addEventListener('click',()=>$('dPool').close());
$('dPool').addEventListener('click',e=>{if(e.target===$('dPool'))$('dPool').close()});
$('dPool').addEventListener('close',()=>{render();if(view==='ajustes')renderAjustes();if(view==='items')verTiers()});
function renderAjustes(){
  $('ajP').innerHTML=[...pool].filter(id=>by[id]).map(id=>`<span>${esc(by[id].localized_name)}</span>`).join('')||'<span class="note" style="margin:0">Todavía no elegiste ninguno.</span>';
  $('ajD').textContent=(window.PROGRAMA?`Draftor ${PROGRAMA.version} · `:'')+(H.length?status():'');barraVoz();pintaPre();vistaOv();
}
// Muestra el overlay unos segundos, para saber dónde sale sin esperar una partida
async function pruebaOv(){
  const s=gsiUlt||{},P=window.PROGRAMA;
  if(P&&!P.overlay)return tostada('El overlay solo existe en Windows.');
  if(!s.overlay)return tostada(P?'El overlay todavía no arrancó. Espera unos segundos y prueba otra vez.':'Abre iniciar-lector.bat en tu PC y prueba otra vez.');
  try{if(!(await post('gsi/vista',{prueba:true})).ok)throw 0;tostada('Míralo en la pantalla: sale unos segundos.')}catch(e){tostada('No se pudo mostrar. Prueba otra vez.')}
}
// Vista previa: los mismos renglones que dibuja el overlay, pedidos al programa
async function vistaOv(){
  const box=$('ovPrev');let l=null;
  try{const r=await fetch('app/overlay',{cache:'no-store'});if(r.ok)l=await r.json()}catch(e){}
  const P=window.PROGRAMA,op=(l&&l.opacidad)||85;
  $('ovOpL').hidden=$('ovOpT').hidden=!l||!P||!P.overlay;if(l){$('ovOp').value=op;$('ovOpN').textContent=op+'%'}
  const f=l?l.filas:[['Ejemplo de Draftor',null,'#9CAABC',''],['Runa de poder','0:18','#FFCE70','poder'],['Sabiduría','2:18','#F5F6FA','sab'],['Recompra','Lista','#62E4C0','rec']];
  pinta(box,`<div class="hud" style="background:rgba(10,13,19,${op/100})">${f.map(([t,v,c,i])=>{const h=/^heroes\//.test(i)&&H.find(x=>x.name==='npc_dota_hero_'+i.slice(7));return v===null?`<h4 style="color:${c}">${esc(t)}</h4>`:`<div>${h?`<img class="sb" src="${esc(img(h))}" alt="">`:simb(i)}<span>${esc(t)}</span><b style="color:${c}">${esc(v)}</b></div>`}).join('')}</div>`);
}
const alProg=(que,d)=>fetch('app/'+que,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(d)}).then(r=>{if(!r.ok)throw 0;return r.json()});
$('ovOp').addEventListener('input',e=>{$('ovOpN').textContent=e.target.value+'%';const h=$('ovPrev').querySelector('.hud');if(h)h.style.background=`rgba(10,13,19,${e.target.value/100})`});
$('ovOp').addEventListener('change',e=>alProg('overlay',{opacidad:+e.target.value}).then(()=>tostada('Listo. El overlay se abre otra vez con ese cambio.')).catch(()=>tostada('No se pudo cambiar. Prueba otra vez.')));
// Restaurar una sección no toca las demás, ni tu historial, ni tu cuenta
const RESTA={
  voz(){const {flecha,voz}=av,antes=av;av={on:false,vol:80,no:{},si:{},flecha};S.set('avisos',av);if(window.speechSynthesis)speechSynthesis.cancel();pintaAvisos();return ()=>{av=antes;S.set('avisos',av);pintaAvisos()}},
  overlay(){const f=av.flecha;av.flecha=false;S.set('avisos',av);$('avF').checked=false;const P=window.PROGRAMA;if(P&&P.overlay)alProg('overlay',{restaurar:true}).then(vistaOv).catch(()=>tostada('No se pudo restaurar el sitio del overlay.'));return P&&P.overlay?null:()=>{av.flecha=f;S.set('avisos',av);$('avF').checked=f}},
  cuenta(){const a=br;try{localStorage.removeItem('br')}catch(e){}br='5';$('br').value=br;loadMe().then(()=>{render();renderAjustes()});return ()=>ponBr(a)},
  interfaz(){const a=S.get('mov',true),b=S.get('comp',false);S.set('mov',true);S.set('comp',false);interfaz();brasas();if(!arte){S.set('arte',true);location.reload()}return ()=>{S.set('mov',a);S.set('comp',b);interfaz();brasas()}}};
document.querySelectorAll('[data-rest]').forEach(b=>b.addEventListener('click',()=>{const d=RESTA[b.dataset.rest]();renderAjustes();tostada('Sección restaurada a los valores de fábrica.',d||undefined)}));
$('mov').addEventListener('change',()=>brasas());
$('refresh').addEventListener('click',async()=>{fresh=true;mu={};IT={};try{await init()}finally{fresh=false}});

