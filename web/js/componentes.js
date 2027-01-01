// Piezas que usan todas las pantallas: iconos, listas que no pierden el foco, movimiento y preferencias de interfaz
const TRAZOS={plan:'M3 10 12 3l9 7v11h-6v-7H9v7H3Z',draft:'m3 3 4 1 14 16-2 1L4 7Z M21 3l-4 1-5 6m-2 4-7 6 2 1 7-7m2 4 5-5M5 13l5 5',partida:'M2 12h5l3-9 4 18 3-9h5',progreso:'M3 3v18h18M6 15l5-5 4 3 6-8',heroes:'M12 2 3 6v6q1 7 9 10 8-3 9-10V6Zm0 4v12',
conexion:'M5 13a7 7 0 1 1 14 0M2 14a10 10 0 1 1 20 0M12 11l-4 11 4-3 4 3Z',ajustes:'M4 6h5m4 0h7M4 18h10m4 0h2M4 12h1m4 0h11M9 4v4h4V4ZM5 10v4h4v-4Zm9 6v4h4v-4Z',sigue:'M4 12h16m-6-6 6 6-6 6',volver:'M20 12H4m6-6-6 6 6 6',antes:'M14 5 7 12l7 7',despues:'m9 5 7 7-7 7',
voz:'M3 9h4l5-4v14l-5-4H3ZM16 8q4 4 0 8m3-11q6 7 0 14',muda:'M3 9h4l5-4v14l-5-4H3Zm13 0 6 6m0-6-6 6',cierra:'M5 5l14 14M5 19 19 5',overlay:'M3 4h18v14H3Zm6 17h6',celular:'M7 2h10v20H7Zm4 17h2',listo:'M5 12l5 5L20 6',mas:'M12 4v16M4 12h16',deshacer:'M3 12a9 9 0 1 0 3-7L3 8m0-5v5h5',buscar:'M17 11a6 6 0 1 1-12 0 6 6 0 0 1 12 0ZM16 16l5 5',sube:'M12 20V5m-6 6 6-6 6 6',baja:'M12 4v15m-6-6 6 6 6-6',ojo:'M12 3 2 21h20ZM12 10v5m0 3v.01'};
const I=n=>`<svg class="ic" viewBox="0 0 24 24" aria-hidden="true"><path d="${TRAZOS[n]}"/></svg>`;
document.querySelectorAll('[data-ico]').forEach(b=>b.insertAdjacentHTML('afterbegin',I(b.dataset.ico)));
const ATAJOS=[['Ctrl+Alt+O','Mostrar u ocultar todo'],['Ctrl+Alt+I','Mostrar u ocultar qué comprar'],['Ctrl+Alt+P','Mover con el ratón y cambiar el tamaño con la rueda; otra vez para fijar'],['Ctrl+Alt+R','Registrar que murió Roshan']];
document.querySelectorAll('.atajos').forEach(d=>{d.innerHTML=ATAJOS.map(([k,t])=>`<dt><kbd>${k}</kbd></dt><dd>${t}</dd>`).join('')});
const med=()=>$('br').selectedOptions[0].textContent;
const ORDEN=['mis','1','2','3','4','5','all'],NUMP={1:'Pos. 1 · Carry',2:'Pos. 2 · Mid',3:'Pos. 3 · Offlane',4:'Pos. 4 · Support',5:'Pos. 5 · Hard support',mis:'Pos. 3, 4 y 5',all:'Cualquier posición'};
const opcionesPos=()=>ORDEN.map(k=>`<option value="${k}">${NUMP[k]}</option>`).join('');
function ponPos(v){pos=v;posMano=true;posAuto=false;S.set('pos',pos);render()}
function ponBr(v){br=v;S.set('br',br);$('br').value=br;msg(status());render();if(view==='items')verTiers()}
// Escribe solo si cambió y devuelve el foco y el desplazamiento a donde estaban
function pintaFoco(el,h){
  if(el._h===h)return;
  const f=el.contains(document.activeElement)?document.activeElement:null,id=f&&f.dataset.id,i=f?[...el.querySelectorAll('button,select,li,input')].indexOf(f):-1,y=el.scrollTop;
  pinta(el,h);el.scrollTop=y;
  if(f){const n=id?el.querySelector(`[data-id="${id}"]`):el.querySelectorAll('button,select,li,input')[i];if(n)n.focus({preventScroll:true})}
}
// Movimiento: apagado si lo pide el sistema o Ajustes
const QUIETO=matchMedia('(prefers-reduced-motion:reduce)');
const mueveOk=()=>!QUIETO.matches&&S.get('mov',true)&&!document.hidden;
function mueve(lista,cambia){ // al cambiar el orden, cada fila se desliza desde donde estaba; nada se bloquea mientras tanto
  const y={};if(mueveOk()&&!lista.closest('[hidden]'))for(const l of lista.children)if(l.dataset.id)y[l.dataset.id]=l.offsetTop;
  cambia();
  if(Object.keys(y).length)for(const l of lista.children){const d=y[l.dataset.id]-l.offsetTop;if(d&&Math.abs(d)<600)l.animate([{transform:`translateY(${d}px)`},{transform:'none'}],{duration:220,easing:'ease-out'})}
}
function interfaz(){
  document.body.classList.toggle('quieto',!S.get('mov',true)||QUIETO.matches);document.body.classList.toggle('compacta',S.get('comp',false));
  $('mov').checked=S.get('mov',true);$('comp').checked=S.get('comp',false);
}
QUIETO.addEventListener('change',interfaz);interfaz();
document.addEventListener('visibilitychange',()=>document.body.classList.toggle('detras',document.hidden)); // solo frena lo visual
for(const k of ['mov','comp'])$(k).addEventListener('change',e=>{S.set(k,e.target.checked);interfaz()});
// Los diálogos devuelven el foco a quien los abrió
let quienAbrio=null;
const abreD=d=>{if(!d.open){quienAbrio=document.activeElement;d.showModal()}};
document.querySelectorAll('dialog').forEach(d=>d.addEventListener('close',()=>{const q=quienAbrio;quienAbrio=null;if(!q)return;setTimeout(()=>{const n=q.isConnected?q:q.dataset&&q.dataset.id&&document.querySelector(`main [data-id="${q.dataset.id}"]`)||(view==='draft'?$('dQ'):null);if(n&&document.activeElement===document.body)n.focus({preventScroll:true})})}));
