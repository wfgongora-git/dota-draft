// Solo en el celular que entró con el código QR: la misma página, para mirar. El draft, tu cuenta y tu pool son los de la ventana del PC.
(()=>{
document.documentElement.classList.add('celular');
if(CUENTA!==null)try{localStorage.setItem('acc',JSON.stringify(CUENTA))}catch(e){}
let ultimo='',version='';
window.CELULAR={copia(s){
  if(version&&version!==s.version||(s.cuenta||'')!==(CUENTA||''))return location.reload(); // se actualizó el programa o cambió la cuenta
  version=s.version;
  const m=s.espejo,k=JSON.stringify(m);if(!m||k===ultimo)return;
  ultimo=k;const otra=m.br!==br;
  st=Object.fromEntries(['a','e','b'].map(x=>[x,(m.st[x]||[]).filter(id=>by[id])]));
  own=m.own;auto=m.auto;side=m.side;pos=m.pos;libres=m.libres;br=m.br;pool=new Set(m.pool);
  $('side').value=side;$('br').value=br;S.set('pool',m.pool);S.set('br',br);
  render();ensure();if(view==='avisos')renderAv();
  if(otra){msg(status());if(view==='items'&&!ih)verTiers()}
}};
const CSS=`.celular :is(#ovb,#cel,.dbusca,.dbar .ctl,#nav [data-v=estado],.ajn,#ajOv,#ajCu,#ajHe,#roM,#roD,[data-ovp],[data-dpool],[data-del],[data-w],[data-pl],[data-mas],#fDraft,#fPool,[data-star],#bans .note,[data-ir=corregir],[data-ir=estado],#ajVoz>.note:last-child){display:none!important}
.celular .slot.vacio,.celular .slot.tu,.celular :is(#bS,#bans) button{pointer-events:none}.celular .slot.vacio .ic,.celular #bS .ic{display:none}.celular #gsi{pointer-events:none;max-width:60vw}
.celular :is(input,select,.campo){font-size:16px}`; // con letra más pequeña, el iPhone acerca la pantalla al tocar un campo
document.addEventListener('DOMContentLoaded',()=>{
  const e=document.createElement('style');e.textContent=CSS;document.head.append(e);
  // Aquí no se cambia nada: tocar un héroe abre su ficha
  for(const f of ['add','remove','undo','estrella','abrePool','pruebaOv','roshan'])window[f]=()=>{};
  window.abreSlot=(k,id)=>{if(id)abreFicha(id)};
  window.destino=()=>setView('draft');
});
})();
