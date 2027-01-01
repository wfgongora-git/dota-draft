// --- Plan: qué comprar y qué pasa en el mapa en los primeros 30 minutos, con el héroe que elijas ---
const ELENCO=['dragon_knight','lina','bounty_hunter','sniper','spirit_breaker']; // si todavía no hay historial
const corto=h=>h.name.replace('npc_dota_hero_','');
const MAPA=[['Runas de río',['agua','poder']],['Runas de oro',['oro']],['Sabiduría',['sab']],['Tormentor',['torm']],['Neutrales',['neu']],['Catapulta',['cata','cata2']]];
let planH=0,planK='';
// Los que más juegas
function elenco(){
  const l=Object.entries(myGames()).filter(([i])=>by[i]).sort((a,b)=>b[1].g-a[1].g).map(([i])=>by[i]);
  for(const n of ELENCO){if(l.length>=5)break;const h=H.find(h=>corto(h)===n);if(h&&!l.includes(h))l.push(h)}
  return l.slice(0,5);
}
const delPlan=()=>by[planH]||by[st.a.includes(own)?own:0]||elenco()[0];
// Un solo interruptor de voz, aunque salga en varias pantallas
function barraVoz(){document.querySelectorAll('[data-voz]').forEach(b=>b.setAttribute('aria-checked',av.on));$('ajV').textContent=av.on?'Encendidos':'Apagados';pinta($('voz'),I(av.on?'voz':'muda'));$('voz').title=av.on?'Avisos por voz encendidos':'Avisos por voz apagados';$('avV').value=av.vol;$('avVn').textContent=av.vol+'%'}
function tira(h,r){
  const X=t=>(Math.min(1800,t)/18).toFixed(2);
  const compras=r===null?'<div class="fl"><span></span><div><em style="left:8px">Cargando la ruta…</em></div></div>':r.length?r.map(x=>{
    const a=+X(x.lo),b=Math.max(a+1,+X(x.hi)),m=(+X(x.mid)-a)/(b-a)*100,izq=b>82;
    return `<div class="fl"><span>${esc(x.it.dname||x.key)}</span><div><span class="co" style="left:${a}%;width:${(b-a).toFixed(2)}%"><i style="left:${m.toFixed(1)}%"></i></span><em class="${izq?'izq':''}" style="left:calc(${izq?a:b}% ${izq?'-':'+'} 10px)">${cuando(x)}</em></div></div>`}).join('')
    :'<div class="fl"><span></span><div><em style="left:8px">OpenDota no tiene tiempos de compra para este héroe todavía.</em></div></div>';
  const mapa=MAPA.map(([n,ks])=>{const m=[];
    for(const k of ks){const x=AV.find(a=>a[0]===k);for(let t=x[4];t<=Math.min(1800,x[6]);t+=x[5])m.push([t,k])}
    return `<div class="fl"><span>${n}</span><div role="img" aria-label="${esc(m.map(([t])=>mmss(t)).join(', '))}">${m.map(([t,k])=>`<span title="${mmss(t)}" style="position:absolute;top:0;bottom:0;left:${t>=1800?'calc(100% - 10px)':X(t)+'%'}">${simb(k)}</span>`).join('')}</div></div>`}).join('');
  return `<div class="noches" aria-hidden="true">${[5,15,25].map(m=>`<i style="left:${m/.3}%"></i>`).join('')}</div>
    <div class="fl min"><span>Minuto</span><div>${[0,5,10,15,20,25,30].map(m=>`<b style="left:${m/.3}%">${m}</b>`).join('')}</div></div>
    <div class="fl tit"><h3>Qué comprar</h3><button class="lnk" data-ir="ruta">Todo sobre ${esc(h.localized_name)}</button></div>${compras}
    <div class="fl tit"><h3>En el mapa</h3></div>${mapa}<div style="height:22px"></div>`;
}
function renderPlan(){ // los primeros 30 minutos, mientras esperas la partida
  const h=delPlan();if(!h)return;
  const l=elenco(),op=x=>`<option value="${x.id}">${esc(x.localized_name)}</option>`;
  pinta($('inH'),`<option value="${h.id}" hidden selected>${esc(h.localized_name)}</option><optgroup label="Los que más juegas">${l.filter(x=>x!==h).map(op).join('')}</optgroup><optgroup label="Todos">${H.filter(x=>x!==h).map(op).join('')}</optgroup>`);$('inH').value=h.id;
  $('avPt').textContent=`Tus primeros 30 minutos con ${h.localized_name}`;
  const k=()=>h.id+'|'+!!(tiempos[h.id]&&Object.keys(IT).length),dibuja=()=>{planK=k();$('inL').innerHTML=tira(h,tiempos[h.id]&&Object.keys(IT).length?ruta(h.id):null)};
  if(planK!==k()){dibuja();cargaRuta(h).then(()=>{if(delPlan()===h)dibuja()})}
}
const cargaRuta=h=>tiempos[h.id]&&Object.keys(IT).length?Promise.resolve():Promise.all([loadItemsMeta(),tiempos[h.id]||loadTiempos(h.id)]).catch(()=>{});
const yaJugado=g=>!!g&&g.win!==null&&!!lastMatch&&String(g.id)===String(lastMatch); // el draft guardado es de la partida que ya terminó
// --- Plan: a quién jugar, qué banear, cómo vas y qué está fuerte ---
// Aviso de arriba: solo sale si hay algo que hacer ya
function renderAhora(){
  const P=window.PROGRAMA,s=gsiUlt||{},g=HG&&HG[0],n=yaJugado(g)?0:st.a.length+st.e.length,on=!!s.connected,falta=P&&(P.cuenta===null||!P.cfg||!P.opcion)&&!on;
  const x=falta?['Termina de conectar Dota','Son cuatro pasos cortos y solo se hace una vez.','Continuar','estado','acc']
    :reloj?['Estás en partida','Tus tiempos, tu oro y qué comprar.','Ver la partida','avisos','al']
    :n&&n<10?[`Draft en curso: ${n} de 10`,'Mira a quién elegir con lo que ya salió.','Seguir el draft','draft','al']
    :g&&g.win!==null&&by[g.own]&&Date.now()/1000-g.t<7200?[`${g.win?'Ganaste':'Perdiste'} con ${esc(by[g.own].localized_name)}`,'Mira tu nota y qué mejorar para la próxima.','Ver mi nota','historial','al']:null;
  $('inS').hidden=!x;if(!x)return;
  $('inS').style.setProperty('--t',`var(--${x[4]})`);pinta($('inS'),`<i class="pt"></i><b>${x[0]}</b><span>${x[1]}</span><div class="aire"></div><button data-ir="${x[3]}">${x[2]}${I('sigue')}</button>`);
}
for(const e of ['programa','dota'])addEventListener(e,()=>{if(view==='inicio')renderAhora()});
// Tres héroes para la posición elegida: de los tuyos si hay tres o más; si no, los más fuertes de la medalla
const MINIMO=200; // partidas en la medalla para mostrar un porcentaje de victorias
function recomendados(){
  const w=(POS[pos]||POS.mis)[1],c=H.filter(h=>(!w||(PO[h.id]||[]).some(p=>w.includes(p)))&&!st.b.includes(h.id)).map(h=>({h,...valor(h.id)}));
  const mios=c.filter(x=>pool.has(x.h.id)||x.r&&x.r.g>=5),propio=mios.length>=3;
  return {propio,l:(propio?mios:c.filter(x=>(x.h[br+'_pick']||0)>=MINIMO)).sort(propio?(a,b)=>b.s-a.s:(a,b)=>b.base-a.base).slice(0,3)};
}
const contraDe=(id,s)=>M?H.filter(x=>x.id!==id).map(x=>({h:x,a:sig(pw(id,x.id))-.5})).filter(x=>x.a*s>.005).sort((a,b)=>(b.a-a.a)*s).slice(0,3):[];
const suma=l=>junta(l.map(x=>x.localized_name||x.h.localized_name));
let cual=0,banK='',fallo='';
function renderBanner(){
  const B=$('inBan'),{l,propio}=recomendados();
  if(!l.length){pinta(B,`<div class="btx"><small>Plan</small><h1 class="nom">Draftor</h1><p>${H.length?'Ningún héroe tiene datos suficientes en esta medalla y posición. Prueba con otra.':fallo?'No se pudieron cargar los héroes: OpenDota no respondió y no hay una copia guardada.':'Cargando los héroes…'}</p>${H.length?selPlan():fallo?'<button class="pri" data-otra>Probar otra vez</button>':''}</div>`);banK='';ponSel();return}
  cual=Math.min(cual,l.length-1);
  const x=l[cual],h=x.h,g=h[br+'_pick']||0,f=contraDe(h.id,1),d=contraDe(h.id,-1);
  const por=[x.r?`Ganaste ${x.r.w} de ${x.r.g} con este héroe.`:'',f.length?`Fuerte contra ${suma(f.slice(0,2))}.`:'',d.length?`Cuidado con ${suma(d.slice(0,1))}.`:''].filter(Boolean).join(' ')||'Es de los que más puntos suma en tu medalla.';
  if(!B.querySelector('.btx.ok'))B.innerHTML='<div class="escs" aria-hidden="true"></div><div class="brs" aria-hidden="true"></div><div class="btx ok"></div><div class="cambia"></div>',B._h='';
  const T=B.querySelector('.btx'),nuevo=banK&&banK!==String(h.id);
  pintaFoco(T,`<small>${propio?`De los tuyos en ${esc(med())}`:`Datos globales de ${esc(med())}`}</small><h1 class="nom">${esc(h.localized_name)}</h1>${selPlan()}<p>${esc(por)}</p><p class="cifra">${g>=MINIMO?`<b class="${wr(h)>=.5?'w':'x'}">${dec(wr(h)*100)}% de victorias</b> en ${num(g)} partidas de ${esc(med())}`:`OpenDota no tiene partidas suficientes de ${esc(med())} para dar un porcentaje.`}</p><div class="ctl"><button class="pri" data-abre="${h.id}">Abrir draft${I('sigue')}</button><button class="fant" data-he="${h.id}">Ver ficha</button></div>`);ponSel();
  pintaFoco(B.querySelector('.cambia'),`<span aria-live="polite"><b>0${cual+1}</b> / 0${l.length}</span><button class="fant" data-pasa="-1" aria-label="Héroe anterior">${I('antes')}</button><button class="fant" data-pasa="1" aria-label="Héroe siguiente">${I('despues')}</button>`);
  if(banK===String(h.id))return;banK=String(h.id);
  const E=B.querySelector('.escs'),viejas=[...E.children];
  if(arte){const im=new Image();im.alt='';im.className=ESCENAS.has(h.id)&&RET?'esc':'esc cov';im.onerror=()=>im.remove();im.src=escena(h);E.append(im);if(nuevo&&mueveOk())im.animate([{opacity:0},{opacity:1}],{duration:320,easing:'ease-out'})}
  if(nuevo&&mueveOk()){T.querySelector('h1').animate([{opacity:0,transform:'translateX(-10px)'},{opacity:1,transform:'none'}],{duration:220,easing:'ease-out'});setTimeout(()=>viejas.forEach(v=>v.remove()),330)}else viejas.forEach(v=>v.remove());
}
const selPlan=()=>`<div class="ctl"><select data-pp aria-label="Posición">${opcionesPos()}</select><select data-pb aria-label="Medalla">${$('br').innerHTML}</select></div>`;
function ponSel(){const a=$('inBan').querySelector('[data-pp]'),b=$('inBan').querySelector('[data-pb]');if(a){a.value=String(pos);b.value=br}}
$('inBan').addEventListener('change',e=>{cual=0;if('pp' in e.target.dataset)ponPos(e.target.value);else ponBr(e.target.value)});
$('inBan').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if('otra' in b.dataset)return init();if(b.dataset.pasa){const n=recomendados().l.length;cual=(cual+ +b.dataset.pasa+n)%n;renderBanner()}else if(b.dataset.abre)verEnDraft(+b.dataset.abre)});
// Profundidad del fondo y brasas: solo con el Plan a la vista y el movimiento encendido
let pxT=0;
$('inBan').addEventListener('pointermove',e=>{if(pxT||!mueveOk())return;pxT=requestAnimationFrame(()=>{pxT=0;const r=$('inBan').getBoundingClientRect(),f=(v,a,b)=>((v-a)/b*-14+7).toFixed(1)+'px';$('inBan').style.setProperty('--mx',f(e.clientX,r.left,r.width));$('inBan').style.setProperty('--my',f(e.clientY,r.top,r.height))})});
function brasas(){
  const c=$('inBan').querySelector('.brs');if(!c)return;
  if(view!=='inicio'||!mueveOk()){c.textContent='';return}
  if(!c.firstChild)c.innerHTML=Array.from({length:22},(_,i)=>`<i style="left:${(30+(i*37)%69)}%;top:${45+(i*23)%55}%;animation-delay:${-(i*.7%6).toFixed(1)}s;animation-duration:${5+i%4}s"></i>`).join('');
}
document.addEventListener('visibilitychange',brasas);
const fila=(h,v,c,t='')=>`<button class="fil" data-he="${h.id}">${foto(h)}<span>${esc(h.localized_name)}${t?`<small>${t}</small>`:''}</span><b class="${c}">${v}</b></button>`;
function renderInicio(){
  renderAhora();renderBanner();brasas();if(!H.length)return;
  const B=banList(),re=recomendados().l[cual],dif=re?contraDe(re.h.id,-1):[];
  pinta($('inB'),B.l.length?`<p class="note">Los que más bajan tus probabilidades con ${pool.size?'tu pool':'los héroes que más juegas'} (${B.n})</p>${B.l.slice(0,3).map(x=>fila(x.h,`−${dec(x.baja*100)}`,'x',enCien(x.sale))).join('')}<p class="note">Puntos de probabilidad, según ${M?'el modelo de':'los winrates de'} ${esc(med())}.</p>`
    :dif.length?`<p class="note">Rivales difíciles para ${esc(re.h.localized_name)}</p>${dif.map(x=>fila(x.h,`−${dec(-x.a*100)}`,'x')).join('')}<p class="note">Con 3 héroes en tu pool se calcula para ti. <button class="lnk" data-dpool>Editar mi pool</button></p>`
    :'<div class="vacia"><p>Marca 3 héroes tuyos para saber a quién banear.</p><button data-dpool>Editar mi pool</button></div>');
  const w=(POS[pos]||POS.mis)[1],F=H.filter(h=>(!w||(PO[h.id]||[]).some(p=>w.includes(p)))&&(h[br+'_pick']||0)>=MINIMO).sort((a,b)=>wr(b)-wr(a)).slice(0,3);
  pinta($('inF'),F.length?`<p class="note">Más victorias en ${esc(med())} · ${NUMP[pos]||NUMP.all}</p>${F.map(h=>fila(h,dec(wr(h)*100)+'%','w',num(h[br+'_pick'])+' partidas')).join('')}<p class="note">Fuente: OpenDota.</p>`:'<div class="vacia"><p>OpenDota no tiene partidas suficientes en esta medalla.</p></div>');
  rendimiento();
}
// Tus últimas notas. Para no agotar las consultas de OpenDota, aquí solo se piden unas pocas; el resto sale de Progreso
let rendK='';
async function rendimiento(){
  const done=(HG||[]).filter(g=>g.win!==null),v=done.slice(0,20),gan=v.filter(g=>g.win).length,box=$('inR');
  const l=(HG||[]).filter(conNota).slice(0,20),k=[br,done.length,v.map(g=>g.id+g.win).join(),l.map(g=>rolDe(g)).join(),H.length].join('|');
  if(k===rendK)return;rendK=k;
  const ult=done.length?`<p class="note">Ganaste ${gan} de tus últimas ${v.length} partidas.</p>`:'';
  if(!done.length)return pinta(box,`<div class="vacia"><p>${HG===null?'No se pudo leer tu historial.':'Tus partidas salen aquí después de jugar con Dota conectado.'}</p><button data-ir="estado">Ver la conexión</button></div>`);
  if(!l.length)return pinta(box,ult+'<p class="note">Ninguna tiene los datos que hacen falta para darle nota.</p>');
  pinta(box,ult+'<p class="note">Calculando tu nota…</p>');
  const ll=new Set(),pide=[];for(const g of l){const q=`bm${g.own}_${br}_${rolDe(g)}`;if(S.get(q)||ll.has(q)||ll.size<8){if(!S.get(q))ll.add(q);pide.push(g)}}
  const r=await cadaNota(pide,()=>{});if(rendK!==k)return;
  if(!r.l.length){rendK='';return pinta(box,ult+'<p class="note">OpenDota no respondió con los datos para comparar. Se intenta otra vez al volver aquí.</p>')}
  const ns=r.l.map(x=>x.n),m=Math.round(media(ns)),u=r.l[0];
  pinta(box,`<p class="note">Nota media de ${ns.length} ${ns.length===1?'partida':'partidas'} · 50 es lo normal en ${esc(med())}</p><div class="cifras"><strong>${m}</strong><span>de 100</span><div class="aire"></div><span>Última: <b>${u.n}</b></span></div>${ns.length>=3?grafNotas(r.l,'Nota de tus últimas partidas',110):''}${ult}`);
}
$('inH').addEventListener('change',e=>{planH=+e.target.value;renderPlan()});
