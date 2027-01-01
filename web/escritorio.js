// Solo en el programa de escritorio: la guía para empezar, y avisar cuando se cierra la ventana.
(()=>{
// La cuenta la guarda el programa; se pone antes de que arranque la página
if(CUENTA!==null)try{localStorage.setItem('acc',JSON.stringify(CUENTA))}catch(e){}
const $=id=>document.getElementById(id),esc=s=>String(s).replace(/[&<>"']/g,c=>`&#${c.charCodeAt()};`);
const manda=async(que,d)=>{const r=await fetch('app/'+que,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(d)});const j=await r.json();if(!r.ok)throw new Error(j.error);return j};
let E=null,modelo,error='',dibujado='';
addEventListener('pagehide',()=>navigator.sendBeacon('app/cierra'));

const CSS=`#guia ol{list-style:none;margin:12px 0 0;padding:0;display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,420px),1fr));gap:20px 40px}
#guia li{display:grid;grid-template-columns:26px minmax(0,1fr);gap:12px}
#guia li>i{font-style:normal;font-weight:700;width:26px;height:26px;border-radius:4px;display:grid;place-items:center;background:var(--line);font-size:14px}
#guia li.ok>i{background:var(--al);color:var(--osc)}
#guia .ctl{margin-top:8px}#guia .mal{color:var(--en)}#faltan{border-color:var(--acc)}body:not([data-v=inicio]) #faltan{display:none}#guia code{overflow-wrap:anywhere}`;

function pasos(){
  const n=(E.cuentas.find(c=>c.id===E.cuenta)||{}).nombre,otras=E.cuentas.filter(c=>c.id!==E.cuenta);
  const cuenta=[E.cuenta!==null,'Tu cuenta',
    (E.cuenta?`${n?`<b>${esc(n)}</b>, `:''}ID ${esc(E.cuenta)}.`:E.cuenta===''?'Sin cuenta: se usan partidas de todas las medallas y no hay historial.':'Sirve para usar partidas de tu rango y ver tu historial. No pide tu contraseña de Steam.')+
    `<div class="ctl">${otras.map(c=>`<button data-cuenta="${esc(c.id)}">Usar ${esc(c.nombre)}</button>`).join('')}<input id="gId" class="campo" placeholder="ID o enlace de tu perfil" aria-label="ID de cuenta de Dota" style="width:230px"><button data-id>Guardar ID</button>${E.cuenta===null?'<button data-cuenta="">Seguir sin cuenta</button>':''}</div>`];
  const dota=[E.cfg,'Conectar Dota 2',E.cfg?`El archivo de conexión está en <code>${esc(E.dota)}</code>. Dota lo lee al abrirse: si ya estaba abierto, ciérralo y ábrelo otra vez. Está conectado de verdad cuando arriba dice <b>Dota: conectado</b>.`:
    E.dota?`Agrega un archivo de configuración a la carpeta de Dota, <code>${esc(E.dota)}</code>. Es la función oficial Game State Integration.<div class="ctl"><button class="pri" data-dota>Conectar</button></div>`:
    'No encontré Dota 2 en este PC. Si lo tienes, <a href="gamestate_integration_draft.cfg" download>descarga este archivo</a> y ponlo en <code>dota 2 beta/game/dota/cfg/gamestate_integration/</code>.'];
  const op=[E.opcion,'Opción de lanzamiento',E.opcion?'Lista.':'En Steam: clic derecho en Dota 2, Propiedades, Opciones de lanzamiento. Pega esto y reinicia Dota. Steam puede tardar en guardarlo, así que este paso puede seguir pendiente un rato.<div class="ctl"><code>-gamestateintegration</code><button data-copia>Copiar</button></div>'];
  const mod=[E.modelo!==null,'Modelo de tu rango',E.modelo!==null?'Listo. Se renueva una vez al día.':E.cuenta===null?'Empieza cuando elijas tu cuenta.':
    E.tarea==='entrenar'?'Descargando partidas de tu rango y entrenando. Puede tardar unos 20 minutos; mientras tanto se usan los winrates de OpenDota.':'Se entrena solo mientras el programa esté abierto y no estés en partida.'];
  return [cuenta,dota,op,mod];
}
function dibuja(){
  const g=$('guia');if(!g||!E)return;
  const l=pasos(),falta=l.some(p=>!p[0]),k=JSON.stringify([E,error]);
  window.PROGRAMA=E;dispatchEvent(new Event('programa'));
  if(k===dibujado)return;dibujado=k;
  const escrito=$('gId')?$('gId').value:'';
  g.innerHTML=`<ol>${l.map((p,i)=>`<li class="${p[0]?'ok':''}"><i aria-label="${p[0]?'listo':'pendiente'}">${p[0]?'✓':i+1}</i><div><b>${p[1]}</b><div>${p[2]}</div></div></li>`).join('')}</ol>
  ${error?`<p class="mal" role="alert">${esc(error)}</p>`:''}
  <div class="note">Pon Dota en ventana sin bordes y en inglés para que el lector reconozca a los héroes.${E.lector?'':' El lector no funciona con Wayland: entra a tu sesión con X11 o escribe los héroes a mano.'}${E.overlay?'':' El overlay solo existe en Windows.'} Tus datos quedan en <code>${esc(E.datos)}</code>. Versión ${esc(E.version)}.</div>`;
  if(escrito)$('gId').value=escrito;
  const n=l.slice(0,3).filter(p=>!p[0]);$('faltan').hidden=!n.length||!E.guia;
  $('faltan').firstElementChild.innerHTML=`<b>${n.length===1?'Falta un paso':`Faltan ${n.length} pasos`} para empezar:</b> ${n.map(p=>p[1]).join(', ')}.`;
}
async function mira(){
  try{
    const r=await fetch('app/estado',{cache:'no-store'});E=await r.json();
    if(modelo===undefined)modelo=E.modelo;
    else if(E.modelo!==modelo&&!E.partida){location.reload();return} // modelo nuevo: se usa desde ya
    dibuja();
  }catch(e){}
}
async function hace(f){error='';try{E=await f()}catch(e){error=e.message}dibuja()}
const cambia=id=>hace(async()=>{const e=await manda('cuenta',{id});localStorage.setItem('acc',JSON.stringify(e.cuenta));localStorage.removeItem('br');location.reload();return e});

mira();setInterval(mira,5000);
document.addEventListener('DOMContentLoaded',()=>{
  const s=document.createElement('style');s.textContent=CSS;document.head.append(s);
  // Las instrucciones del servidor (descargar .cfg, .py y .bat) aquí sobran
  const h=$('gsiHelp'),flecha=$('avF').closest('.op'),g=document.createElement('section');
  g.id='guia';
  [...h.children].slice(1).forEach(x=>x.remove());
  h.append(g);h.insertAdjacentHTML('beforeend','<h3>Overlay: lo importante encima del juego</h3><div class="note">Se abre solo en Windows. <b>Ctrl+Alt+I</b> oculta o muestra qué comprar, <b>Ctrl+Alt+O</b> lo oculta y <b>Ctrl+Alt+P</b> sirve para moverlo. <b>Ctrl+Alt+R</b> avisa que murió Roshan. Deja esta ventana abierta y sin minimizar, porque es la que calcula las sugerencias.</div>');
  h.append(flecha);
  const av=document.createElement('div');av.id='faltan';av.className='ph fila';av.hidden=true;
  av.innerHTML='<span></span><div class="ctl"><button class="pri" data-ir>Ver los pasos</button><button data-oculta>Ocultar</button></div>';
  document.querySelector('main>.cab').before(av);
  av.addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if('oculta' in b.dataset)hace(()=>manda('guia',{ver:false}));else document.querySelector('.tabs [data-v=estado]').click()});
  g.addEventListener('click',e=>{
    const b=e.target.closest('button');if(!b)return;
    if('cuenta' in b.dataset)cambia(b.dataset.cuenta);
    else if('id' in b.dataset)$('gId').value.trim()?cambia($('gId').value):$('gId').focus();
    else if('dota' in b.dataset)hace(()=>manda('dota',{}));
    else if('copia' in b.dataset)navigator.clipboard.writeText('-gamestateintegration').then(()=>{b.textContent='Copiado'});
  });
  g.addEventListener('keydown',e=>{if(e.key==='Enter'&&e.target.id==='gId'&&e.target.value.trim())cambia(e.target.value)});
  // El campo de Ajustes también cambia la cuenta del programa
  document.addEventListener('change',e=>{if(e.target.id==='acc'){e.stopPropagation();cambia(e.target.value.trim())}},true);
  dibuja();
});
})();
