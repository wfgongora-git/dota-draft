// Solo en el programa de escritorio: la guía para empezar, de a un paso, y avisar cuando se cierra la ventana.
(()=>{
// La cuenta la guarda el programa; se pone antes de que arranque la página
if(CUENTA!==null)try{localStorage.setItem('acc',JSON.stringify(CUENTA))}catch(e){}
const $=id=>document.getElementById(id),esc=s=>String(s).replace(/[&<>"']/g,c=>`&#${c.charCodeAt()};`);
const manda=async(que,d)=>{const r=await fetch('app/'+que,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(d)});const j=await r.json();if(!r.ok)throw new Error(j.error);return j};
let E=null,modelo,error='',dibujado='',verCuenta=false,version='',sigue=false;
addEventListener('pagehide',()=>navigator.sendBeacon('app/cierra'));

const CSS=`#guia ol{list-style:none;margin:12px 0 0;padding:0;display:grid;gap:4px}
#guia li{padding:9px 0;color:var(--mut)}#guia li.ahora{color:var(--ink);background:var(--hondo);border:1px solid #FFCE7040;border-radius:8px;padding:14px;margin:4px 0}#guia li.ahora b:first-child{font-size:16px}#guia li.ahora>i{background:var(--acc);color:var(--osc)}#guia li.ok{color:var(--ink)}#guia li .lnk{min-height:0}
#guia li{display:grid;grid-template-columns:26px minmax(0,1fr);gap:12px}
#guia li>i{font-style:normal;font-weight:700;width:26px;height:26px;border-radius:4px;display:grid;place-items:center;background:var(--line);font-size:14px}
#guia li.ok>i{background:var(--al);color:var(--osc)}
#dCel{width:min(620px,94vw)}#celB{display:grid;gap:12px;overflow:auto}#celB .mal{color:var(--en)}#cel[aria-pressed=true]{color:var(--al);background:none;border-color:transparent}#cel{color:var(--mut)}
.celF{display:grid;grid-template-columns:240px minmax(0,1fr);gap:20px;align-items:start}.celF>div{display:grid;gap:10px}.celQ{width:100%;border-radius:10px;background:#fff}.celE{display:flex;align-items:center;gap:8px}#celNo ol{padding-left:18px;margin:8px 0 0;display:grid;gap:6px;color:var(--mut)}#celNo summary{cursor:pointer}
@media(max-width:1180px){#cel span{display:none}}@media(max-width:600px){.celF{grid-template-columns:minmax(0,1fr)}}
#guia .ctl{margin-top:8px}#guia .mal{color:var(--en)}#guia code{overflow-wrap:anywhere}`;

function pasos(){
  const n=(E.cuentas.find(c=>c.id===E.cuenta)||{}).nombre,otras=E.cuentas.filter(c=>c.id!==E.cuenta);
  const cuenta=[E.cuenta!==null,'Tu cuenta',
    (E.cuenta&&!verCuenta?`${n?`<b>${esc(n)}</b>, `:''}ID ${esc(E.cuenta)}. <button class="lnk" data-otra>Cambiar</button>`:E.cuenta?'Elige otra cuenta de este PC, o escribe su ID.':E.cuenta===''?'Sin cuenta: se usan partidas de todas las medallas y no hay historial.':'Sirve para usar partidas de tu rango y ver tu historial. No pide tu contraseña de Steam.')+
    (E.cuenta!==null&&!verCuenta?E.cuenta===''?' <button class="lnk" data-otra>Poner mi cuenta</button>':'':`<div class="ctl">${otras.map(c=>`<button data-cuenta="${esc(c.id)}">Usar ${esc(c.nombre)}</button>`).join('')}<input id="gId" class="campo" placeholder="ID o enlace de tu perfil" aria-label="ID de cuenta de Dota" style="width:230px"><button data-id>Guardar ID</button>${E.cuenta===null?'<button data-cuenta="">Seguir sin cuenta</button>':''}</div>`)];
  const dota=[E.cfg,'Conectar Dota 2',E.cfg?`El archivo de conexión está en <code>${esc(E.dota)}</code>.`:
    E.dota?`Agrega un archivo de configuración a la carpeta de Dota, <code>${esc(E.dota)}</code>. Es la función oficial Game State Integration.<div class="ctl"><button class="pri" data-dota>Conectar</button></div>`:
    'No encontré Dota 2 en este PC. Si lo tienes, <a href="gamestate_integration_draft.cfg" download>descarga este archivo</a> y ponlo en <code>dota 2 beta/game/dota/cfg/gamestate_integration/</code>.'];
  const va=!!window.DOTA_OK,op=[E.opcion||va||sigue,'Opción de lanzamiento',E.opcion||va?'Lista.':sigue?'Marcada por ti. <button class="lnk" data-sigue>Ver otra vez</button>':'En Steam: clic derecho en Dota 2, Propiedades, Opciones de lanzamiento. Pega esto.<div class="ctl"><code>-gamestateintegration</code><button class="pri" data-copia>Copiar</button><button data-sigue>Ya la puse</button></div>'];
  const abre=[va,'Abrir Dota 2',va?'Conectado: Dota está enviando tus datos.':'Abre Dota 2. Si ya estaba abierto, ciérralo y ábrelo otra vez. Este paso se marca solo cuando Dota se conecta.'];
  return [cuenta,dota,op,abre];
}
function dibuja(){
  const g=$('guia');if(!g||!E)return;
  const l=pasos(),ahora=l.findIndex(p=>!p[0]),k=JSON.stringify([E,error,verCuenta,sigue,!!window.DOTA_OK]);
  window.PROGRAMA={...E,opcion:E.opcion||sigue};dispatchEvent(new Event('programa'));
  if(k===dibujado)return;dibujado=k;
  const escrito=$('gId')?$('gId').value:'';
  $('gsiHelp').firstElementChild.textContent=ahora<0?'Todo listo para jugar':`Paso ${ahora+1} de ${l.length}`;
  g.innerHTML=`<ol>${l.map((p,i)=>`<li class="${p[0]?'ok':i===ahora?'ahora':''}"><i aria-label="${p[0]?'listo':'pendiente'}">${p[0]?'✓':i+1}</i><div><b>${p[1]}</b>${p[0]||i===ahora?`<div>${p[2]}</div>`:''}</div></li>`).join('')}</ol>
  ${error?`<p class="mal" role="alert">${esc(error)}</p>`:''}
  <div class="note">Pon Dota en ventana sin bordes y en inglés para que el lector reconozca a los héroes.${E.lector?'':' El lector no funciona con Wayland: entra a tu sesión con X11 o escribe los héroes a mano.'}${E.overlay?'':' El overlay solo existe en Windows.'} Tus datos quedan en <code>${esc(E.datos)}</code>. Versión ${esc(E.version)}.</div>`;
  if(escrito)$('gId').value=escrito;
}
async function mira(){
  try{
    const r=await fetch('app/estado?p=1',{cache:'no-store'});E=await r.json();
    if(!version)version=E.version;else if(version!==E.version){location.reload();return} // se instaló otra versión con esta ventana abierta
    if(modelo===undefined)modelo=E.modelo;
    else if(E.modelo!==modelo&&!E.partida&&!document.querySelector('dialog[open]')&&!/^(INPUT|SELECT)$/.test(document.activeElement.tagName)){location.reload();return} // modelo nuevo: se usa desde ya
    dibuja();
  }catch(e){}
}
async function hace(f){error='';try{E=await f()}catch(e){error=e.message}dibuja()}
const cambia=id=>hace(async()=>{const e=await manda('cuenta',{id});localStorage.setItem('acc',JSON.stringify(e.cuenta));localStorage.removeItem('br');location.reload();return e});

// --- Ver en el celular: el programa abre una copia para mirar, y el código QR lleva la dirección y la clave ---
let espejo='',esperando=null;
const copia=()=>{ // lo que el celular necesita para mostrar lo mismo que esta ventana
  const k=JSON.stringify({st,own,auto,side,pos,libres,br,pool:[...pool]});if(k===espejo)return;
  espejo=k;manda('espejo',JSON.parse(k)).catch(()=>{espejo=''});
};
addEventListener('draft',copia);
let C=null,dirC='',ocupadoC=false,errorC='',dibujoC='';
function pintaC(){
  const d=$('dCel');if(!d||!d.open)return;
  const l=C&&C.direcciones||[],x=l.find(y=>y.ip===dirC)||l[0],dentro=C&&C.visto!==null&&C.visto<10;
  const h=(!C||!C.on?`<p>Míralo todo en tu celular mientras juegas: el draft, tus tiempos y qué comprar. Solo sirve para mirar; los cambios se hacen aquí.</p>
    <p class="note">El celular tiene que estar en el mismo wifi que este PC. Al encenderlo, Windows puede preguntar si permites el acceso: pulsa Permitir.</p>
    <div class="ctl"><button class="pri" data-c="on" ${ocupadoC?'disabled':''}>Encender</button></div>`
  :!x?`<p>Este PC no está conectado a ninguna red. Conéctalo al wifi o al cable y aquí saldrá el código.</p><div class="ctl"><button data-c="off">Apagar</button></div>`
  :`<div class="celF"><svg class="celQ" viewBox="0 0 ${x.qr.lado} ${x.qr.lado}" shape-rendering="crispEdges" role="img" aria-label="Código QR para abrir Draftor en el celular"><path fill="#fff" d="M0 0h${x.qr.lado}v${x.qr.lado}H0z"/><path fill="#000" d="${x.qr.d}"/></svg>
    <div><p class="celE"><i class="pt ${dentro?'ok':''}"></i><b>${dentro?'Tu celular está conectado':'Apunta la cámara del celular al código'}</b></p>
    <p class="note">${dentro?'Puedes cerrar esta ventana. Para que la pantalla no se apague, cambia el bloqueo automático del celular.':'Se abre en el navegador. Después puedes volver a entrar sin escanear.'}</p>
    ${l.length>1?`<label class="note" for="celD">Red</label><select id="celD">${l.map(y=>`<option value="${esc(y.ip)}" ${y===x?'selected':''}>${esc(y.nombre)} · ${esc(y.ip)}</option>`).join('')}</select>`:''}
    <details ${$('celNo')&&$('celNo').open?'open':''} id="celNo"><summary>¿No abre?</summary><ol><li>Revisa que el celular esté en el mismo wifi que este PC, no con datos ni en la red de invitados.</li>${l.length>1?'<li>Prueba con otra red de la lista.</li>':''}${C.windows?'<li>Puede ser el firewall de Windows. <button class="lnk" data-c="firewall">Dar permiso</button><br>Windows te pedirá confirmar. Solo deja entrar a los equipos de tu red.</li>':''}</ol></details></div></div>
    <div class="ctl celP"><button data-c="off">Apagar</button><button class="llano" data-c="clave" title="Los celulares que ya entraron tendrán que escanear otra vez">Cambiar el código</button></div>
    <p class="note">Quien escanee este código puede ver tu draft y tus partidas mientras Draftor esté abierto. No lo muestres en un stream.</p>`)+(errorC?`<p class="mal" role="alert">${esc(errorC)}</p>`:'');
  if(h===dibujoC)return;dibujoC=h;
  const f=document.activeElement&&d.contains(document.activeElement)?document.activeElement.dataset.c||document.activeElement.id:'';
  $('celB').innerHTML=h;
  if(f){const n=$('celB').querySelector(`[data-c="${f}"]`)||$(f)||$('celB').querySelector('button');if(n)n.focus({preventScroll:true})}
}
const botonC=()=>{const b=$('cel');if(b&&E)b.setAttribute('aria-pressed',!!(C?C.on:E.celular))};
async function miraC(){ // mientras la ventana del código está abierta, para saber si el celular ya entró
  clearTimeout(esperando);if(!$('dCel').open)return;
  if(!ocupadoC)try{C=await(await fetch('app/celular',{cache:'no-store'})).json();pintaC();botonC()}catch(e){}
  esperando=setTimeout(miraC,2000);
}
async function pideC(d){
  ocupadoC=true;errorC='';pintaC();
  try{C=await manda('celular',d)}catch(e){errorC=e.message}
  ocupadoC=false;pintaC();botonC();
}

addEventListener('dota',dibuja);
mira();setInterval(mira,5000);
document.addEventListener('DOMContentLoaded',()=>{
  const s=document.createElement('style');s.textContent=CSS;document.head.append(s);
  // Las instrucciones del servidor (descargar .cfg, .py y .bat) aquí sobran
  const h=$('gsiHelp'),g=document.createElement('section');
  g.id='guia';
  [...h.children].slice(1).forEach(x=>x.remove());
  h.append(g);
  g.addEventListener('click',e=>{
    const b=e.target.closest('button');if(!b)return;
    if('otra' in b.dataset){verCuenta=true;dibuja();$('gId').focus()}
    else if('sigue' in b.dataset){sigue=!sigue;dibuja()}
    else if('cuenta' in b.dataset)cambia(b.dataset.cuenta);
    else if('id' in b.dataset)$('gId').value.trim()?cambia($('gId').value):$('gId').focus();
    else if('dota' in b.dataset)hace(()=>manda('dota',{}));
    else if('copia' in b.dataset)navigator.clipboard.writeText('-gamestateintegration').then(()=>{b.textContent='Copiado'});
  });
  g.addEventListener('keydown',e=>{if(e.key==='Enter'&&e.target.id==='gId'&&e.target.value.trim())cambia(e.target.value)});
  const d=document.createElement('dialog');d.id='dCel';d.setAttribute('aria-labelledby','celT');
  d.innerHTML='<div class="dpc"><h2 id="celT">Ver en el celular</h2><button id="celX">Cerrar</button></div><div id="celB"></div>';
  document.body.append(d);$('cel').hidden=false;
  $('cel').addEventListener('click',()=>{errorC=dibujoC='';abreD(d);pintaC();miraC()});
  $('celX').addEventListener('click',()=>d.close());
  d.addEventListener('click',e=>{
    if(e.target===d)return d.close();
    const c=(e.target.closest('[data-c]')||{dataset:{}}).dataset.c;
    if(c)pideC(c==='on'||c==='off'?{on:c==='on'}:{[c]:true});
  });
  d.addEventListener('change',e=>{if(e.target.id==='celD'){dirC=e.target.value;pintaC()}});
  // El campo de Ajustes también cambia la cuenta del programa
  document.addEventListener('change',e=>{if(e.target.id==='acc'){e.stopPropagation();cambia(e.target.value.trim())}},true);
  addEventListener('programa',botonC);dibuja();
});
})();
