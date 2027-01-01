// --- Galería: los 128 héroes con su tier, el estado de tu pool y filtros ---
let tpos='all',pila=[],gy=0; // pila: de dónde vienes, para volver al mismo punto
const NIVELES=[['S',.03],['A',.015],['B',0],['C',-.015],['D',-1]],tierDe=v=>NIVELES.find(([,m])=>v>=m)[0];
$('gPos').innerHTML='<option value="all">Cualquier posición</option>'+ORDEN.filter(k=>k!=='all').map(k=>`<option value="${k}">${NUMP[k]}</option>`).join('');
$('gRol').innerHTML='<option value="">Cualquier tipo</option>'+Object.entries(ROLES).map(([k,v])=>`<option value="${k}">${v}</option>`).join('');
$('gTier').innerHTML='<option value="">Todos los tiers</option>'+NIVELES.map(([n])=>`<option>${n}</option>`).join('');
let soloPool=false;
function verTiers(){
  if(!H.length)return;
  const ver=view==='items'&&!!ih;$('gal').hidden=ver;$('ficha').hidden=!ver;
  const w=(POS[tpos]||POS.all)[1],rl=$('gRol').value,tr=$('gTier').value,q=$('hq').value.trim();
  const enD=[...st.a,...st.e].filter(id=>by[id]);
  pinta($('iQuick'),enD.length?'<span class="note">En tu draft:</span>'+enD.map(id=>`<button class="llano" data-he="${id}" style="--c:var(--${st.a.includes(id)?'al':'en'})"><i class="pt"></i>${esc(by[id].localized_name)}</button>`).join(''):'');
  pinta($('gPool'),`★ Mi pool · ${pool.size}`);$('gPool').setAttribute('aria-pressed',soloPool);
  let l=H.map(h=>{const v=Math.round(valor(h.id).base*1000)/1000;return {h,v,t:tierDe(v),q:q?score(h,q):1}}).filter(x=>x.q>0&&(!w||(PO[x.h.id]||[]).some(p=>w.includes(p)))&&(!rl||x.h.roles.includes(rl))&&(!tr||x.t===tr)&&(!soloPool||pool.has(x.h.id)));
  const tarj=({h,v,t})=>`<div class="tarj"><button class="ab" data-id="${h.id}" aria-label="${esc(h.localized_name)}, tier ${t}, ${pct(v)} puntos">${foto(h)}<span>${esc(h.localized_name)}</span><small><b>${t}</b> ${pct(v)}</small></button><button class="str" data-star="${h.id}" aria-pressed="${pool.has(h.id)}" title="${pool.has(h.id)?'Quitar de':'Agregar a'} mi pool" aria-label="${esc(h.localized_name)} en mi pool">${pool.has(h.id)?'★':'☆'}</button></div>`,reja=x=>`<div class="reja">${x.map(tarj).join('')}</div>`;
  let cuerpo;
  if(!l.length)cuerpo=`<div class="vacia">${soloPool&&!pool.size?'<h2>Tu pool está vacío</h2><p>Marca con la estrella los héroes que juegas.</p>':'<h2>Ningún héroe cumple eso</h2><p>Quita algún filtro o prueba con otro nombre.</p>'}<button data-limpia>Quitar filtros</button></div>`;
  else if(q)cuerpo=reja(l.sort((a,b)=>b.q-a.q||b.v-a.v));
  else if($('gOrd').value==='az')cuerpo=reja(l);
  else{l.sort((a,b)=>b.v-a.v);cuerpo=NIVELES.map(([n])=>{const x=l.filter(y=>y.t===n);return x.length?`<h2 class="tn"><b>${n}</b>${x.length} ${x.length===1?'héroe':'héroes'}</h2>${reja(x)}`:''}).join('')}
  pintaFoco($('tiers'),cuerpo+`<div class="note">${l.length} de ${H.length} héroes. El número son los puntos que suma cada uno a la probabilidad de ganar en ${esc(med())}${M?`, según el modelo entrenado con ${num(M.matches)} partidas${M.patch?' del parche '+esc(M.patch):''}`:', según los winrates de OpenDota'}. Es su fuerza en general, no solo en esa posición.</div>`);
}
function estrella(id){ // favorito en un clic, sin moverte de sitio
  const y=MAIN.scrollTop;pool.has(id)?pool.delete(id):pool.add(id);S.set('pool',[...pool]);render();
  if(view==='items'){verTiers();MAIN.scrollTop=y}
  const b=$('fPool');if(b&&ih===id){b.setAttribute('aria-pressed',pool.has(id));b.textContent=pool.has(id)?'★ En tu pool':'☆ Agregar a mi pool'}
}
$('tiers').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if(b.dataset.star)return estrella(+b.dataset.star);if(b.dataset.id)return abreFicha(+b.dataset.id);if('limpia' in b.dataset){$('hq').value='';$('gPos').value=tpos='all';$('gRol').value=$('gTier').value='';soloPool=false;verTiers()}});
$('gPos').addEventListener('change',e=>{tpos=e.target.value;verTiers()});
for(const i of ['gRol','gTier','gOrd'])$(i).addEventListener('change',verTiers);
$('gPool').addEventListener('click',()=>{soloPool=!soloPool;verTiers()});
$('hq').addEventListener('input',verTiers);
$('hq').addEventListener('keydown',e=>{const b=e.key==='Enter'&&$('hq').value.trim()&&$('tiers').querySelector('.ab');if(b)abreFicha(+b.dataset.id);else if(e.key==='Escape'){$('hq').value?($('hq').value='',verTiers()):$('hq').blur()}else if(e.key==='ArrowDown'){e.preventDefault();const c=$('tiers').querySelector('.ab');if(c)c.focus()}});
function flechasH(e){
  if(ih){if(e.key==='Escape'||e.key==='Backspace')vuelve();return}
  const l=[...$('tiers').querySelectorAll('.ab')],i=l.indexOf(document.activeElement);
  if(e.key.toLowerCase()==='s'&&i>=0)return estrella(+l[i].dataset.id);
  const d={ArrowRight:1,ArrowLeft:-1,ArrowDown:0,ArrowUp:0}[e.key];if(d===undefined||!l.length)return;
  if(i<0&&document.activeElement!==document.body)return;
  e.preventDefault();let n=Math.max(0,i+d);
  if(i>=0&&!d){ // arriba o abajo: la tarjeta más cercana de la fila que sigue
    const a=l[i].getBoundingClientRect(),s=e.key==='ArrowDown'?1:-1,c=l.map((x,j)=>[x.getBoundingClientRect(),j]).filter(([r])=>(r.top-a.top)*s>10);
    if(!c.length)return;const y=Math.min(...c.map(([r])=>(r.top-a.top)*s));n=c.filter(([r])=>(r.top-a.top)*s<y+10).sort((p,q)=>Math.abs(p[0].left-a.left)-Math.abs(q[0].left-a.left))[0][1];
  }
  const t=l[Math.min(l.length-1,n)];t.focus({preventScroll:true});t.scrollIntoView({block:'nearest'});
}
// --- Ficha: se abre desde cualquier parte y recuerda el camino de vuelta ---
function abreFicha(id){
  if(!by[id]||view==='items'&&ih===id)return;
  if(document.querySelector('dialog[open]'))document.querySelector('dialog[open]').close();
  pila.push({v:view,ih:view==='items'?ih:null,y:MAIN.scrollTop,f:document.activeElement&&document.activeElement.dataset.id});if(pila.length>30)pila.shift();
  setView('items',id);$('fVolver').focus({preventScroll:true});
}
function vuelve(){
  const p=pila.pop()||{v:'items',ih:null,y:gy};
  if(p.v==='items'&&!p.ih)gy=p.y;
  setView(p.v,p.ih||undefined);MAIN.scrollTop=p.y;requestAnimationFrame(()=>{MAIN.scrollTop=p.y});
  const f=p.f&&!p.ih&&MAIN.querySelector(`[id^=v]:not([hidden]) [data-id="${p.f}"]`);if(f)f.focus({preventScroll:true});
}
$('fVolver').addEventListener('click',vuelve);
$('fDraft').addEventListener('click',()=>verEnDraft(ih));
function verEnDraft(id){ // lo deja seleccionado en la lista, sin registrar el pick
  if(!donde(id)&&st.a.length<5){insp=id;if(!suggest(true).some(x=>x.h.id===id)){role=null;onlyPool=false;if(!suggest(true).some(x=>x.h.id===id)){pos='all';posMano=true;S.set('pos',pos)}}
    if(suggest(true).findIndex(x=>x.h.id===id)>=10)$('sug').classList.add('todo'),$('mas').textContent='Ver menos';dVer='pick'}
  setView('draft');const l=$('sug').querySelector(`[data-id="${id}"]`);if(l)l.scrollIntoView({block:'nearest'});
}
// Con quién y contra quién le va mejor, según tu modelo
function relaciones(id){
  if(!M)return '';
  const f=(w,s)=>H.filter(h=>h.id!==id).map(h=>({e:h.id,a:sig(w(id,h.id))-.5})).filter(x=>x.a*s>.003).sort((a,b)=>(b.a-a.a)*s).slice(0,5),g=(t,l)=>l.length?`<div><h4>${t}</h4>${l.map(v=>fichita(v.e,v.a)).join('')}</div>`:'';
  const h=g('Fuerte contra',f(pw,1))+g('Cuidado con',f(pw,-1))+g('Combina con',f(aw,1));
  return h?`<section class="panel"><h2>Enfrentamientos y aliados</h2><div class="cx">${h}</div><div class="note">Puntos que le suma o le quita cada uno, según el modelo de ${esc(med())} (${num(M.matches)} partidas). Con pocos datos de una pareja, el modelo la deja cerca de cero.</div></section>`:'';
}
// Victorias en cada medalla: dato de OpenDota, con sus partidas
function porMedalla(h){
  const o=[...$('br').options].map((x,i)=>({n:x.textContent,g:h[i+1+'_pick']||0,w:h[i+1+'_win']||0,yo:x.value===br})).filter(x=>x.g);if(!o.length)return '';
  return `<section class="panel"><h2>Victorias por medalla</h2><table class="tb"><thead><tr><th>Medalla</th><th>Victorias</th><th>Partidas</th></tr></thead><tbody>${o.map(x=>`<tr ${x.yo?'class="yo"':''}><th scope="row">${x.n}${x.yo?' <small>la tuya</small>':''}</th><td class="${x.w/x.g>=.5?'w':'x'}">${dec(x.w/x.g*100)}%</td><td>${num(x.g)}</td></tr>`).join('')}</tbody></table><div class="note">Fuente: OpenDota, partidas públicas recientes de cada medalla.</div></section>`;
}
const icoI=x=>`<img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" data-n="${esc(x.it.dname||x.key)}" ${SIN}>`;
// Items que responden a una amenaza y que de verdad se compran con este héroe
function situacionales(id,d){
  const n=k=>Math.max(0,...PH.slice(1).map(([p])=>+Object.entries(d[p]||{}).reduce((t,[i,c])=>IID[i]===k?c:t,0)));
  const l=Object.entries(RULES).filter(([k])=>IT[k]&&!CHEAP.includes(k)&&(usual(id,k)||0)>=.05).map(([key,[cov,why]])=>({key,it:IT[key],why,tag:Object.entries(cov).sort((a,b)=>b[1]-a[1])[0][0],n:n(key)})).sort((a,b)=>b.n-a.n).slice(0,8);
  return l.length?`<section class="panel"><h2>Situacionales</h2><div class="its">${l.map(x=>`<div class="it">${icoI(x)}<div><b>${esc(x.it.dname||x.key)}</b><small>Contra ${NEED[x.tag][0]}</small><small><em>${esc(x.why)}.</em></small><small>${num(x.n)} compras</small></div></div>`).join('')}</div><div class="note">Responden a una amenaza concreta y además se compran con este héroe, según OpenDota.</div></section>`:'';
}
async function showItems(id){
  const h=by[id];if(!h)return;
  const otra=ih!==id;ih=id;$('gal').hidden=true;$('ficha').hidden=false;
  if(otra)MAIN.scrollTop=0;
  const p=pila[pila.length-1];$('fVolver').lastElementChild.textContent=p&&p.ih?by[p.ih].localized_name:p&&p.v!=='items'?TIT[p.v]:'Todos los héroes';
  const v=valor(id),b=Math.round(v.base*1000)/1000,r=myGames()[id],g=h[br+'_pick'];
  $('iHead').innerHTML=`${foto(h,'covers')}<div class="ht"><h2 class="nom">${esc(h.localized_name)}</h2><p>${[esc(puestos(id)),h.roles.map(x=>ROLES[x]).join(', ')].filter(Boolean).join(' · ')}</p>
    <div class="ctl"><span class="chip">Tier ${tierDe(b)} · ${pct(b)}</span>${g?`<span class="chip">${dec(wr(h)*100)}% en ${esc(med())}</span>`:''}<span class="chip">${r?`Ganaste ${r.w} de ${r.g}`:'No lo juegas'}</span><button id="fPool" aria-pressed="${pool.has(id)}">${pool.has(id)?'★ En tu pool':'☆ Agregar a mi pool'}</button></div></div>`;
  $('fPool').onclick=()=>estrella(id);
  $('fDraft').hidden=!!donde(id)||st.a.length>=5;
  renderVs();
  const base=`<div class="dos">${relaciones(id)}${porMedalla(h)}</div>`;
  $('iBody').innerHTML=base+'<section class="panel note">Cargando compras…</section>';
  try{
    await loadItemsMeta();
    const d=await loadPop(id);
    if(ih!==id)return;
    const rt=rutaHtml(id),y=MAIN.scrollTop,f=document.activeElement;
    $('iBody').innerHTML=base+(rt?`<section class="panel"><h2>Ruta de compra</h2>${rt}<div class="note">Los items grandes que más se compran con él y cuándo lo hace la mitad de la gente, en todas las medallas y posiciones. OpenDota mide hasta el minuto 30.</div></section>`:'')+(habHtml(id)?`<section class="panel"><h2>Habilidades y talentos</h2>${habHtml(id)}</section>`:'')+situacionales(id,d)+'<div class="dos">'+(PH.map(([k,t],pi)=>{
      const list=Object.entries(d[k]||{}).map(([iid,n])=>{const key=IID[iid],it=key&&IT[key];return it?{key,it,n}:null})
        .filter(x=>x&&!x.key.startsWith('recipe_')&&(pi===0||x.it.qual!=='consumable'))
        .sort((a,b)=>b.n-a.n).slice(0,pi===0?10:8);
      if(!list.length)return '';
      const max=list[0].n;
      return `<section class="panel"><h2>${t}</h2><div class="its una">${list.map(x=>`<div class="it">${icoI(x)}<div><b>${esc(x.it.dname||x.key)}</b><small>${x.it.cost?num(x.it.cost)+' de oro · ':''}${num(x.n)} compras</small><div class="bar"><i style="width:${Math.round(x.n/max*100)}%"></i></div></div></div>`).join('')}</div></section>`;
    }).join('')||'<section class="panel note">OpenDota no tiene datos de items para este héroe todavía.</section>')+'</div>';
    MAIN.scrollTop=y;if(f&&f.dataset.he&&!f.isConnected){const n=$('iBody').querySelector(`[data-he="${f.dataset.he}"]`);if(n)n.focus({preventScroll:true})}
  }catch(e){if(ih===id)$('iBody').innerHTML=base+`<section class="panel"><p>No se pudieron cargar los items: ${esc(e.message)}</p><button id="fOtra">Probar otra vez</button></section>`;const b=$('fOtra');if(b)b.onclick=()=>showItems(id)}
}
