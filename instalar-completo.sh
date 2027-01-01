#!/usr/bin/env bash
# Asistente de draft Dota 2 - instalador completo, todo en un archivo.
# Uso, dentro del LXC como root:   bash instalar-completo.sh
# Generado por tools/build_installer.py: no lo edites a mano.
set -euo pipefail
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/web"
cat > "$TMP/web/index.html" <<'__DOTA_ARCHIVO_0__'
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="theme-color" content="#1B1622">
<title>Draftor</title>
<link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Crect width='100' height='100' rx='20' fill='%230A2027'/%3E%3Cg transform='translate(9.4 11) scale(.78)'%3E%3Cpath fill='%235FE3B5' d='M12 8H46C57 8 66.5 10.8 74 15.8L59.5 32.8C55.8 30.4 51.2 29 46 29H33V63.8L12 88.4Z'/%3E%3Cpath fill='%23FFD05B' d='M81.5 22C88.2 29.2 92 38.9 92 50C92 74 74 92 46 92H16.5L34.4 71H46C60.5 71 70 62.5 70 50C70 45.6 68.8 41.7 66.7 38.5Z'/%3E%3C/g%3E%3C/svg%3E">
<style>
/* Letra de títulos y números: Saira Condensed, licencia SIL OFL 1.1 (escritorio/Saira-OFL.txt) */
@font-face{font-family:'Saira Condensed';font-weight:700;font-display:swap;src:url(data:font/woff2;base64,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) format('woff2')}
/* --al y --en: bien y mal, y también tu equipo y los rivales, juegues en el lado que juegues */
:root{color-scheme:dark;--bg:#1B1622;--pan:#251F2E;--hondo:#30283B;--line:#463B54;--ink:#F5F0E6;--mut:#B8ADC4;--al:#5FE3B5;--en:#FF8A80;--acc:#FFD05B;--neu:#B7A6F2;
--mio:var(--al);--suyo:var(--en);--osc:#1B1622;--r:8px;--d:'Saira Condensed','Arial Narrow',system-ui,sans-serif;--f:system-ui,'Segoe UI',Roboto,'Helvetica Neue',Arial,sans-serif}
*{box-sizing:border-box;min-width:0}
body{margin:0;min-height:100vh;background:var(--bg);color:var(--ink);font:400 15px/1.45 var(--f);font-variant-numeric:tabular-nums}
h1,h2,h3,h4{font-weight:650;margin:0;line-height:1.2;letter-spacing:-.01em}
h1,h2,h3{font-family:var(--d);font-weight:700;letter-spacing:0}
h2{font-size:23px}h3{font-size:22px}h4{font-size:15px}
button,select,input{font:inherit;color:inherit}
button,select,.campo{background:var(--hondo);border:1px solid var(--line);border-radius:var(--r);min-height:40px;padding:0 14px;font-weight:550}
button{cursor:pointer}
button:hover{border-color:var(--mut)}
.campo::placeholder{color:var(--mut)}
[hidden]{display:none!important}
a{color:var(--neu)}
code{font-size:.92em}
b,strong{font-weight:650}
button:focus-visible,input:focus-visible,select:focus-visible,li:focus-visible,summary:focus-visible,a:focus-visible{outline:2px solid var(--neu);outline-offset:2px}
main{max-width:1440px;margin:0 auto;padding:0 24px 48px}
header{display:flex;flex-wrap:wrap;gap:8px 12px;align-items:center;padding:10px 0}
.marca{font:700 26px/1 var(--d);margin-right:20px;white-space:nowrap;display:flex;align-items:center;gap:9px}.marca svg{width:26px;height:26px;flex:none}
/* Menú: arriba, en el orden de una partida; en el celular, abajo. El corte en diagonal es el del logo */
.tabs{display:flex;gap:2px;margin-right:auto}
.tabs button{min-height:40px;padding:0 20px;border:0;border-radius:0;background:none;color:var(--mut)}
.tabs button:hover{color:var(--ink)}
.tabs svg{display:none}
.tabs button[aria-selected=true]{background:var(--al);color:var(--osc);font-weight:650;clip-path:polygon(12px 0,100% 0,calc(100% - 12px) 100%,0 100%)}
.tabs button:focus-visible{outline-offset:-3px}
.cab{display:flex;flex-wrap:wrap;gap:4px 20px;align-items:baseline;justify-content:space-between;margin:14px 0 12px}
#titulo{font-size:38px;line-height:1.05}
.estado{display:flex;flex-wrap:wrap;gap:2px 16px;font-size:14px;color:var(--mut)}
.pill{color:var(--ink);background:none;border:0;min-height:32px;padding:0 14px;min-height:40px;border:1px solid var(--line);font-weight:550;text-align:left;max-width:560px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.pill.on{border-color:var(--al)}

.pill:hover,.pill[aria-pressed=true]{border-color:var(--ink)}
#st.listo{display:none}
.pill::before{content:'';display:inline-block;width:8px;height:8px;border-radius:50%;background:var(--mut);margin-right:7px}
.pill.on::before{background:var(--al)}
.pill.tarde::before{background:var(--acc)}
#mano[aria-expanded=true],#cfg[aria-pressed=true]{background:var(--ink);color:var(--osc)}
.ctl,.chips,.mode,.qe,.quick{display:flex;gap:6px;flex-wrap:wrap;align-items:center}
.note{color:var(--mut);font-size:14px;margin-top:8px}
.ph,.sug{background:var(--pan);border:1px solid var(--line);border-radius:var(--r);padding:16px 20px;margin-top:16px}
.ph>h3,.sug h3{margin-bottom:10px}
.sec{margin:24px 0 10px}
.w{color:var(--al)}.x{color:var(--en)}
.bar{height:6px;background:var(--line);border-radius:3px;position:relative}
.bar i{display:block;height:100%;border-radius:3px;background:var(--b,var(--neu))}
.chips button,.mode button,.quick button{padding:0 12px;min-height:40px;font-size:14px}
.chips button[aria-pressed=true],.mode button[aria-pressed=true],.quick button[aria-pressed=true]{background:var(--ink);color:var(--osc);border-color:var(--ink)}
.chips>span{color:var(--mut);font-size:14px}
#muda{display:block;width:100%;margin-top:12px;min-height:52px;background:var(--acc);border-color:var(--acc);color:var(--osc);font-size:17px;font-weight:650}
.pri{background:var(--acc);border-color:var(--acc);color:var(--osc);font-weight:650}
/* Plan: los primeros 30 minutos de tu próxima partida, y debajo cuatro columnas de texto */
.cara3{display:grid;grid-template-columns:148px minmax(0,1fr) auto;gap:16px;align-items:center;width:100%;height:84px;min-height:0;padding:0 16px 0 0;margin-bottom:8px;text-align:left;overflow:hidden;font-weight:400}
.cara3 img{width:148px;height:84px;object-fit:cover;object-position:50% 25%;clip-path:polygon(0 0,100% 0,calc(100% - 20px) 100%,0 100%)}
.cara3 b{display:block;font:700 23px/1.1 var(--d)}.cara3 small{color:var(--mut);font-size:14px}.cara3 strong{font:700 30px/1 var(--d)}
#yoN{display:flex;gap:26px;align-items:center}#yoN b{font:700 150px/.85 var(--d);color:var(--t)}#yoN p,#inR p{margin:0;font-size:19px}#yoN small{display:block;color:var(--mut);font-size:15px}
.tira{position:relative;--n:170px}
.noches,.noches i{position:absolute;top:0;bottom:0}.noches{left:var(--n);right:0}
.noches i{width:16.667%;background:var(--hondo)}
.noches i::after{content:'Noche';position:absolute;left:8px;bottom:4px;font-size:14px;font-style:normal;color:var(--mut)}
.fl{position:relative;display:grid;grid-template-columns:var(--n) minmax(0,1fr);align-items:center;min-height:29px}
.fl>span{padding-right:12px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.fl>div{position:relative;height:100%}
.fl.min{min-height:28px;color:var(--mut);font-size:14px}.fl.min b{position:absolute;transform:translateX(-50%);top:4px;font-weight:550}
.fl.min b:first-child{transform:none}.fl.min b:last-child{transform:translateX(-100%)}
.fl.tit{min-height:40px;align-items:end;padding-bottom:4px}.fl.tit button{justify-self:end}
.co{position:absolute;top:50%;height:14px;margin-top:-7px;background:color-mix(in srgb,var(--al) 42%,transparent)}
.co i{position:absolute;top:-4px;bottom:-4px;width:4px;margin-left:-2px;background:var(--al);transform:skewX(-20deg)}
.fl em{position:absolute;top:50%;transform:translateY(-50%);font-style:normal;font-size:14px;color:var(--mut);white-space:nowrap}
.fl em.izq{transform:translate(-100%,-50%)}
.fl .sb{position:absolute;top:50%;width:20px;height:20px;margin:-10px 0 0 -10px}
.lnk{min-height:32px;padding:0;border:0;background:none;color:var(--al);text-decoration:underline;text-underline-offset:3px;text-decoration-thickness:1px}
.lnk:hover{color:var(--ink)}
.tira .lnk{position:absolute;right:0;bottom:0;z-index:1}
.rch{display:flex;gap:6px;width:100%;height:84px;margin-bottom:12px}
.rch i{flex:1;max-width:34px;height:50%;background:var(--al);transform:skewX(-12deg)}.rch i.p{background:var(--en);align-self:flex-end}
.sw{display:flex;gap:10px;align-items:center;background:none;border-color:transparent;padding:0}
.sw::before{content:'';width:42px;height:24px;border-radius:var(--r);background:linear-gradient(var(--ink),var(--ink)) 4px 50%/16px 16px no-repeat,var(--line)}
.sw[aria-checked=true]::before{background:linear-gradient(var(--osc),var(--osc)) 22px 50%/16px 16px no-repeat,var(--al)}
/* Estado */
/* la señal va de izquierda a derecha: de Dota a tus oídos */
#vEstado .ph{margin:0}
.senal{display:flex;flex-wrap:wrap;gap:8px 20px;align-items:center;border-top:1px solid var(--line);padding:16px 0 20px}
#esR{font-size:26px}#esD{margin:0;color:var(--mut);margin-right:auto}
.pt{display:block;background:var(--c,var(--mut))}.pt.ok{--c:var(--al)}.pt.ojo{--c:var(--acc)}.pt.mal{--c:var(--en)}
#esL{list-style:none;margin:0 0 28px;padding:0;display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:22px 0}
#esL li{position:relative;padding:22px 20px 0 0}
#esL li::before{content:'';position:absolute;left:0;right:0;top:5px;height:3px;background:var(--line)}
#esL li.ok::before{background:var(--al)}
#esL .pt{position:absolute;left:0;top:0;width:16px;height:13px;border-radius:0;transform:skewX(-20deg);box-shadow:0 0 0 4px var(--bg)}
#esL small{color:var(--mut);font-size:14px;display:block}#esL b{display:block;font-size:17px}#esL em{font-style:normal;color:var(--mut);font-size:14px}#esL .ojo+div em{color:var(--acc)}
#gsiHelp code{overflow-wrap:anywhere}
#gsiHelp ol{margin:8px 0;padding-left:24px}#gsiHelp h3:not(:first-child){margin:22px 0 4px}
/* Draft: equipos y estimación */
.teams{display:grid;grid-template-columns:minmax(0,1fr) 250px minmax(0,1fr);gap:20px;align-items:center;background:var(--pan);border:1px solid var(--line);border-radius:var(--r);padding:12px 16px 14px}
.team h2{font-size:18px;color:var(--c);margin-bottom:8px}
.team:last-child h2{text-align:right}
.slots{display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:8px}
.slot{height:100px;min-height:0;padding:0;overflow:hidden;display:flex;flex-direction:column;text-align:center;font-size:14px;border-radius:var(--r);border-bottom:3px solid var(--c)}
.slot img{width:100%;flex:1;min-height:0;object-fit:cover;object-position:50% 25%;display:block}
.slot span{padding:4px 4px 3px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.slot.vacio{border:1px dashed var(--line);background:none}
.slot.tu{border:2px solid var(--acc);background:none;color:var(--acc);justify-content:center;align-items:center;font-size:14px;font-weight:700;line-height:1.15;white-space:normal}
.slot.own{border-color:var(--acc)}.slot.own span{color:var(--acc);font-weight:650}
.sel{outline:2px solid var(--neu);outline-offset:4px;border-radius:var(--r)}
.medio{text-align:center}
.est{display:flex;justify-content:space-between;align-items:baseline;font-weight:650;font-size:18px;color:var(--en)}
#pct{font:700 58px/.95 var(--d);color:var(--ink)}
.prob{display:flex;gap:2px;height:8px;margin:8px 0}
.prob i{background:var(--al);width:50%;border-radius:var(--r) 0 0 4px;transition:width .4s}
.prob::after{content:'';flex:1;background:var(--en);border-radius:0 4px 4px 0}
#pnote{font-weight:600}
#pfase{color:var(--mut);font-size:14px}
#warn:not(:empty){margin-top:10px;color:var(--acc)}
.fila{display:flex;flex-wrap:wrap;gap:8px 16px;align-items:center;justify-content:space-between}
.filtros{margin:12px 0}
.filtros select{min-height:40px;font-size:14px}
.bans{display:flex;gap:4px;flex-wrap:wrap;align-items:center;font-size:14px;color:var(--mut)}
.bans>span{margin-right:4px}
.bans button{padding:0;min-height:0;width:50px;height:30px;overflow:hidden;border-radius:var(--r)}
.bans img{width:100%;height:100%;object-fit:cover;display:block;filter:grayscale(1) brightness(.75)}
/* Draft: lista y detalle */
#sugC{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1.1fr);gap:16px;align-items:start}
.panel{background:var(--pan);border:1px solid var(--line);border-radius:var(--r);padding:14px 16px}
#sugT{margin-bottom:10px}
ol#sug{list-style:none;margin:0;padding:0;display:grid;gap:6px}
ol#sug li{display:grid;grid-template-columns:104px minmax(0,1fr) auto;gap:14px;align-items:center;background:var(--hondo);border:1px solid var(--line);border-radius:var(--r);min-height:58px;padding-right:16px;overflow:hidden;cursor:pointer}
ol#sug li:hover{border-color:var(--mut)}
ol#sug li>img{width:104px;height:58px;object-fit:cover;object-position:50% 25%;display:block}
ol#sug li b{font-size:17px;display:block;line-height:1.2}
ol#sug li small{color:var(--mut);font-size:14px}
ol#sug li .sc{font:700 25px/1 var(--d)}
ol#sug li .sc.n{color:var(--en)}
ol#sug li[aria-current=true]{border-color:var(--al);box-shadow:inset 0 0 0 1px var(--al)}
ol#sug li.nada{display:block;padding:16px;cursor:default}
ol#sug:not(.todo) li:nth-child(n+6){display:none}
.estrella{color:var(--acc)}
.det{padding:0;overflow:hidden}
.cara{position:relative}
.dtop{display:grid;grid-template-columns:minmax(0,1.1fr) minmax(0,1fr)}
.cara img{width:100%;height:100%;min-height:190px;aspect-ratio:16/9;object-fit:cover;object-position:50% 22%;display:block;background:var(--hondo)}
.dcab{display:flex;justify-content:space-between;align-items:flex-start;gap:16px;padding:12px 18px 0}
.dcab h3{font-size:34px;line-height:1.1}
.dcab div>span{color:var(--mut)}
.dcab .pts{flex:none;text-align:right;white-space:nowrap}
.dcab .pts b{display:block;font:700 38px/1 var(--d)}
.dcab .pts small{color:var(--mut);font-size:14px}
.dcu{padding:14px 18px 16px}
#porque{font-size:16px;margin:10px 18px 12px}
.fx{display:grid;grid-template-columns:auto minmax(60px,1fr) auto;gap:6px 14px;align-items:center;font-size:14px}
.fx span{color:var(--mut)}
.fx b{text-align:right}
.div{height:6px;background:var(--line);border-radius:3px;position:relative}
.div::after{content:'';position:absolute;left:50%;top:-3px;bottom:-3px;width:1px;background:var(--mut)}
.div i{position:absolute;top:0;bottom:0;border-radius:3px;background:var(--b)}
.cx{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:10px 16px;margin-top:14px}
.cx h4{font-size:14px;color:var(--mut);font-weight:550;margin-bottom:4px}
.mini{display:flex;align-items:center;gap:8px;padding:2px 0}
.mini img{width:44px;height:25px;object-fit:cover;border-radius:var(--r);flex:none}
.mini span{flex:1;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
.acc{display:flex;flex-wrap:wrap;gap:8px;margin-top:14px}
/* Bans */
#bans .its{display:grid;grid-template-columns:minmax(0,1.5fr) repeat(2,minmax(0,1fr));gap:12px}
#bans .it{display:flex;flex-direction:column;align-items:stretch;gap:0;border:1px solid var(--line);border-radius:var(--r);overflow:hidden;padding:0;text-align:left;min-height:0;background:var(--pan);height:100%;font-weight:400}
#bans .it:hover{border-color:var(--en)}
#bans .it img{width:100%;height:118px;object-fit:cover;object-position:50% 25%;display:block;border-radius:0}
#bans .it>span{display:block;padding:10px 14px 12px}
#bans .it b{display:block;font:700 23px/1.1 var(--d)}
#bans .it small{display:block;font-size:14px;color:var(--mut)}
#bans .it small:first-of-type{font-size:15px;font-weight:600;color:var(--en);margin:2px 0}
#bans .it:first-child{grid-row:span 2}
#bans .it:first-child img{flex:1 1 260px;height:260px;min-height:220px}
#bans .it:first-child>span{padding:16px 20px 18px}
#bans .it:first-child b{font-size:46px}
#bans .it:first-child small{font-size:15px}
#bans .it:first-child small:first-of-type{font-size:20px}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(92px,1fr));gap:6px;margin-top:12px}
.h{padding:0;overflow:hidden;position:relative;aspect-ratio:16/10;min-height:0;border-radius:var(--r)}
.h img{width:100%;height:100%;object-fit:cover;display:block}
.h span{position:absolute;inset:auto 0 0 0;font-size:14px;background:#1B1622D9;padding:1px 5px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;text-align:left}
.h.used{opacity:.25}
.h.star::after{content:'★';position:absolute;top:0;right:5px;color:var(--acc);text-shadow:0 0 3px #000}
.noimg{display:grid;place-items:center;width:100%;height:100%}
/* Héroes e items */
.ih{display:grid;grid-template-columns:minmax(0,340px) minmax(0,1fr);background:var(--pan);border:1px solid var(--line);border-radius:var(--r);overflow:hidden;align-items:center;margin-top:14px}
.ih>img{width:100%;aspect-ratio:16/9;object-fit:cover;display:block}
.ih>div{padding:16px 24px}
.ih h2{font-size:42px}
.ih .chips{margin-top:12px}
.its{display:grid;grid-template-columns:repeat(auto-fill,minmax(180px,1fr));gap:8px}
.it{display:grid;grid-template-columns:48px minmax(0,1fr);gap:12px;align-items:center;background:var(--hondo);border-radius:var(--r);padding:8px 10px}
.it img{width:48px;height:35px;object-fit:cover;border-radius:var(--r)}
.it b{display:block;font-size:15px;line-height:1.25}
.it small{color:var(--mut);font-size:14px;display:block}
.it .bar{height:3px;margin-top:4px}
.vsl .its{grid-template-columns:repeat(auto-fill,minmax(min(100%,340px),1fr))}
.vsl .it{align-items:start;background:var(--pan);border:1px solid var(--line);padding:12px 14px}
.vs .vsl .it,.vs .it{background:var(--hondo)}
.vsl .it b{font-size:17px}
.vsl .it small b{display:inline;font-size:inherit;color:var(--ink)}
.vsl .it em{font-style:normal;color:var(--ink)}
.it.have{opacity:.5}
/* Habilidades */
.hb{display:grid;grid-template-columns:repeat(18,minmax(0,1fr));gap:5px}
.hb>span{background:var(--hondo);border:1px solid var(--line);border-radius:var(--r);overflow:hidden;text-align:center;font-size:14px;font-weight:600;display:block}
.hb img,.hb i{display:grid;place-items:center;width:100%;aspect-ratio:1;object-fit:cover;background:var(--line);font-style:normal;font-weight:650}
.hb .hecho{opacity:.38}
.hb .toca{border-color:var(--al);background:var(--al);color:var(--osc)}
.tls{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:8px;margin-top:12px}
.tls div{background:var(--hondo);border-radius:var(--r);padding:8px 14px;display:grid;grid-template-columns:34px minmax(0,1fr) auto;gap:0 10px;align-items:baseline}
.tls strong{font-size:18px;grid-row:span 2;color:var(--neu)}
.tls .no{color:var(--mut)}
/* Ruta y tier list */
.rt{display:grid;grid-template-columns:repeat(6,minmax(0,1fr));gap:8px}
.rt>div{background:var(--hondo);border:1px solid var(--line);border-radius:var(--r);overflow:hidden;font-size:14px;color:var(--mut)}
.rt img{width:100%;height:72px;object-fit:cover;display:block}
.rt p{margin:0;padding:8px 12px 10px}
.rt b{display:block;font-size:15px;line-height:1.25;color:var(--ink)}
.rt .sig{border-color:var(--al);box-shadow:inset 0 0 0 1px var(--al)}
.rt .ya img{opacity:.4}
.tl{display:grid;gap:8px;margin-top:12px}
.tl>div{display:grid;grid-template-columns:56px minmax(0,1fr);background:var(--pan);border:1px solid var(--line);border-radius:var(--r);overflow:hidden}
.tl strong{display:grid;place-items:center;font:700 36px/1 var(--d);border-right:1px solid var(--line);color:var(--t)}
.tl>div:nth-child(1){--t:var(--al)}.tl>div:nth-child(2){--t:var(--neu)}.tl>div{--t:var(--mut)}
.tl span.hs{display:grid;grid-template-columns:repeat(auto-fill,minmax(118px,1fr));gap:8px;padding:10px}
.tl button{padding:0;min-height:0;overflow:hidden;text-align:left;font-size:14px}
.tl img{width:100%;height:62px;object-fit:cover;object-position:50% 25%;display:block}
.tl button span{display:flex;justify-content:space-between;gap:6px;padding:4px 8px 6px;color:var(--mut)}
.tl button span b{overflow:hidden;text-overflow:ellipsis;white-space:nowrap;color:var(--ink)}
.tl button.star{border-color:var(--acc)}
#tiers{margin-top:10px}
.gr{max-width:980px}
/* Partida */
.rel{display:grid;grid-template-columns:auto minmax(0,1fr) auto auto;gap:20px;align-items:center;background:var(--pan);border:1px solid var(--line);border-radius:var(--r);overflow:hidden;padding-right:24px}
.rel>img{width:176px;height:99px;object-fit:cover;object-position:50% 22%;display:block}
.rel:not(:has(>img)){padding:12px 24px;grid-template-columns:minmax(0,1fr) auto auto}
.rel h2{font-size:32px}
.rel small{display:block;color:var(--mut);font-size:14px}
.rel .dato{text-align:right}
.rel .dato b{display:block;font:700 42px/1 var(--d)}
.jg{display:grid;grid-template-columns:minmax(0,1.1fr) minmax(0,1fr);gap:12px;margin-top:12px;align-items:start}
.jb{display:grid;gap:8px}
.sb{display:block;width:32px;height:32px;object-fit:cover;border-radius:var(--r);flex:none}svg.sb{overflow:visible;border-radius:0}
.sb.li{fill:none;stroke:var(--neu);stroke-width:1.8;stroke-linejoin:round;stroke-linecap:round}
#avG .sb{display:inline-block;vertical-align:middle;width:68px;height:68px;margin:0 16px 0 0;}
#avG{background:var(--pan);border:1px solid var(--line);border-radius:var(--r);text-align:center;padding:18px 20px 22px}
#avG b{display:inline-block;vertical-align:middle;font:700 34px/1.1 var(--d)}
#avG strong{margin-top:6px}
#avG strong{display:block;font:700 156px/.95 var(--d)}
#avG.urge{border-color:var(--acc)}#avG.urge strong{color:var(--acc)}
#avG p{margin:0;font-size:18px}
.nx{display:grid;gap:8px}
.nx div,#avB,#avU,#avS:not(:empty),#avK:not(:empty),#avI:not(:empty){background:var(--pan);border:1px solid var(--line);border-radius:var(--r);overflow:hidden}
.nx div{display:flex;gap:14px;align-items:center;min-height:50px;padding:0 18px;font-size:18px}
.nx b{font:700 32px/1 var(--d);margin-left:auto}
.nx .y{border-color:var(--acc)}.nx .y b{color:var(--acc)}
#avB,#avU{border-left:4px solid var(--b,var(--line));font-size:18px;min-height:56px}
#avU{display:flex;align-items:center}
#avRo:not([hidden]){display:flex;gap:10px;align-items:center;background:var(--pan);border:1px solid var(--line);border-radius:var(--r);padding:10px 16px;min-height:62px}
#avRo>div{flex:1;min-width:0;color:var(--mut)}#avRo b{display:block;font-size:18px;line-height:1.2;color:var(--ink)}
#avB{padding:12px 16px;display:flex;gap:14px;align-items:center}
#avU img{width:56px;height:56px;object-fit:cover;margin-right:16px}
#avU:not(:has(img)){padding:10px 16px;font-size:15px}
#avS:not(:empty),#avK:not(:empty),#avI:not(:empty){display:flex;align-items:center;min-height:76px}
#avS img{width:76px;height:76px;object-fit:cover;flex:none}
#avI img,#avK img{width:100px;height:76px;object-fit:cover;flex:none;align-self:stretch}
#avS div,#avK div,#avI>div{padding:8px 16px;color:var(--mut);flex:1}
#avK:not(:empty){border-left:4px solid var(--acc)}
#avS b,#avK b,#avI>div>b{display:block;font-size:22px;line-height:1.2;color:var(--ink)}
#avS.nuevo{border-color:var(--al);box-shadow:inset 0 0 0 1px var(--al)}#avS.nuevo div{color:var(--al)}
.oro3{display:flex;gap:2px;height:6px;margin:6px 0 4px;background:var(--line);border-radius:3px;overflow:hidden}
.oro3 i{background:var(--neu)}.oro3 i+i{background:var(--acc)}
.ley{display:flex;flex-wrap:wrap;gap:0 14px;font-size:14px}
.ley span::before{content:'';display:inline-block;width:8px;height:8px;border-radius:2px;background:var(--c);margin-right:5px}
#avOn[aria-pressed=false]{background:var(--acc);color:var(--osc);border-color:var(--acc);font-weight:650}
body.viejo .jg,body.viejo .rel{opacity:.55}
.op{display:grid;grid-template-columns:repeat(auto-fill,minmax(min(100%,290px),1fr));gap:4px 14px;margin-top:12px}
.op label{display:grid;grid-template-columns:20px 32px minmax(0,1fr);gap:12px;align-items:center;min-height:48px;cursor:pointer}
.aj .op label:not(:has(.sb)){grid-template-columns:20px minmax(0,1fr)}
.op input{width:20px;height:20px;accent-color:var(--al)}
.op small{display:block;color:var(--mut);font-size:14px}
.vol{display:flex;gap:12px;align-items:center;flex-wrap:wrap;margin-top:12px}
.vol select{flex:1 1 200px;max-width:340px}
.vol input{flex:1 1 140px;max-width:260px;accent-color:var(--al)}
summary{cursor:pointer;font-weight:600;min-height:28px}
/* Ajustes: todo en un solo lugar, con un índice al lado */
.aj{display:grid;grid-template-columns:190px minmax(0,820px);gap:48px;border-top:1px solid var(--line);padding-top:16px;align-items:start}
.ajn{position:sticky;top:12px;display:grid;gap:2px}
.ajn button{min-height:40px;border:0;border-left:3px solid var(--line);border-radius:0;background:none;text-align:left;color:var(--mut)}.ajn button:hover{border-color:var(--al);color:var(--ink)}
.aj section{padding:0 0 28px;margin:0 0 22px;border-bottom:1px solid var(--line);scroll-margin-top:12px}.aj section:last-child{border:0}
.aj h2{font-size:26px;margin-bottom:8px}.aj h3{margin:20px 0 8px}.aj h4{margin:18px 0 0;color:var(--mut);font-weight:550}.aj p{margin:0 0 12px;max-width:62ch}
.aj details{margin-top:14px}
.tres{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:8px}
.tres button{text-align:left;padding:12px 14px;display:block}.tres small{display:block;font-weight:400;font-size:14px;color:var(--mut);margin-top:2px}
.tres button[aria-pressed=true]{border-color:var(--al);box-shadow:inset 0 0 0 1px var(--al)}
.tec{display:grid;grid-template-columns:auto minmax(0,1fr);gap:6px 18px;margin:16px 0}.tec dt{font-weight:650;white-space:nowrap}.tec dd{margin:0;color:var(--mut)}
.dosc{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}.dosc label{font-size:14px;color:var(--mut)}.dosc .campo,.dosc select{display:block;width:100%;margin-top:4px;font-size:15px;color:var(--ink)}
.pila{display:flex;flex-wrap:wrap;gap:4px 12px;margin-bottom:12px}
.busca{display:flex;flex-wrap:wrap;gap:8px}#hq{flex:0 1 300px;background:var(--hondo)}#hr:not([hidden])~*{display:none}
#dPool{width:min(980px,calc(100vw - 28px));height:min(760px,calc(100vh - 28px));padding:18px 20px;background:var(--bg);color:var(--ink);border:1px solid var(--line);border-radius:var(--r)}
#dPool[open]{display:flex;flex-direction:column;gap:12px}#dPool::backdrop{background:#0B0810B3}
.dpc{display:flex;justify-content:space-between;align-items:center;gap:16px}#dpQ{flex:1 1 240px}
#dpG{overflow:auto;align-content:start;flex:1;margin:0;padding:3px}#dpG .h{aspect-ratio:auto;height:62px}#dpG .h:not(.star){opacity:.6}#dpG .h:hover,#dpG .h:focus-visible{opacity:1}#dpG .star{box-shadow:0 0 0 2px var(--acc);border-color:var(--acc)}
#tostada{position:fixed;z-index:9;left:50%;top:60px;transform:translateX(-50%);display:flex;gap:16px;align-items:center;max-width:calc(100vw - 28px);background:var(--ink);color:var(--osc);border-radius:var(--r);padding:8px 8px 8px 18px;min-height:52px;font-weight:550}
#tostada button{background:none;border-color:var(--osc)}#tostada:has(button[hidden]){padding-right:18px}
.espera{display:grid;gap:10px;margin-top:16px;text-align:left}.espera>div{display:grid;grid-template-columns:16px minmax(0,1fr) auto;gap:14px;align-items:center;min-height:44px;border-top:1px solid var(--line);padding-top:10px}
.espera .pt{width:16px;height:13px;transform:skewX(-20deg)}.espera span{color:var(--mut)}#avG .espera b{display:block;font:650 16px/1.3 var(--f);color:var(--ink)}
#vAvisos.sin .jg{grid-template-columns:minmax(0,760px)}#vAvisos.sin .jb+.jb{display:none}#vAvisos.sin .rel:not(:has(>img)){display:none}#vAvisos.sin .rel .dato{display:none}#vAvisos.sin #avG{text-align:left}#vAvisos.sin #avG h2{font-size:28px}#vAvisos.sin #avG p{color:var(--mut);font-size:15px}
/* Progreso */
.two{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,340px),1fr));gap:0 16px}
.nota{display:grid;grid-template-columns:320px minmax(0,1fr);background:var(--pan);border:1px solid var(--line);border-radius:var(--r);overflow:hidden}
.nota .oro{border-right:1px solid var(--line)}
.nota .oro img{width:100%;aspect-ratio:16/9;object-fit:cover;object-position:50% 25%;display:block}
.nota .oro div{padding:14px 20px 18px;color:var(--mut)}
.nota .n{position:relative;display:grid;place-content:center;text-align:center;width:148px;height:148px;margin:-88px auto 12px;border-radius:50%;font:700 66px/.8 var(--d);color:var(--ink);background:radial-gradient(closest-side,var(--osc) 83%,transparent 84%),conic-gradient(var(--b) calc(var(--v)*1%),var(--line) 0);box-shadow:0 0 0 6px var(--pan)}
.nota .n small{display:block;font:500 13px/1 var(--f);color:var(--mut);margin-top:12px}
.nota .oro b{display:block;font-size:18px;color:var(--ink);margin:4px 0 2px}
.nota .der{padding:16px 20px}
.nota p{margin:12px 0 0}
.mt{display:grid;grid-template-columns:auto minmax(0,1fr) auto;gap:8px 16px;align-items:center}
.mt .bar::after{content:'';position:absolute;left:50%;top:-4px;bottom:-4px;width:2px;margin-left:-1px;background:var(--ink)}
.mt span:nth-child(3n){text-align:right}
.mt em{font-style:normal;color:var(--mut)}
.nums{display:grid;grid-template-columns:repeat(auto-fit,minmax(170px,1fr));gap:12px;margin-top:12px}
.nums div{background:var(--pan);border:1px solid var(--line);border-radius:var(--r);padding:12px 18px 14px}
.nums b{display:block;font:700 38px/1.1 var(--d)}
.nums small{color:var(--mut);font-size:14px}
.meta{border-left:4px solid var(--acc)}
.meta p{margin:4px 0 0;font-size:16px}
.hl{display:grid;grid-template-columns:72px minmax(0,1fr) auto;gap:14px;align-items:center;padding:5px 0}
.hl img{width:72px;height:41px;object-fit:cover;display:block;border-radius:var(--r)}
.hl small{display:block;color:var(--mut);font-size:14px}
.pl .hl{grid-template-columns:96px minmax(0,1fr) auto}
.pl .hl img{width:96px;height:54px}
.pl .hl>span{font-size:17px;font-weight:600}
.pl .hl small{font-weight:400}
.pl .hl>b{font-size:18px}
.pl h4{margin:14px 0 4px;color:var(--mut)}
.g{border-top:1px solid var(--line);padding:12px 0;display:grid;grid-template-columns:112px minmax(0,1fr);gap:6px 16px}
.g>img{width:112px;height:63px;object-fit:cover;border-radius:var(--r);grid-row:span 4}
.g>div{grid-column:2}
.g .l{display:flex;flex-wrap:wrap;gap:4px 14px;align-items:center;color:var(--mut)}
.g .l b{font-size:17px}
.g .r{display:flex;flex-wrap:wrap;gap:6px 14px}
.g .r span{display:flex;gap:3px;border-bottom:2px solid var(--c);padding-bottom:3px}
.g .r img{width:42px;height:24px;object-fit:cover;border-radius:3px}
.g .r img.yo{outline:2px solid var(--acc)}
.g button{min-height:32px;font-size:14px;padding:0 10px}
.gr{position:relative;margin:10px 0 8px}
.gr svg{display:block;width:100%;height:auto;overflow:visible}
.gr text{fill:var(--mut);font:500 14px var(--f)}
.gr .hit:focus{outline:none}.gr .hit:focus+circle,.gr .hit:hover+circle{stroke:var(--ink);stroke-width:3}
.gr .tip{position:absolute;transform:translate(-50%,-100%);background:var(--ink);color:var(--osc);border-radius:var(--r);padding:3px 9px;font-size:14px;white-space:nowrap;pointer-events:none}
.hz{display:grid;gap:8px;margin:0;padding:0;list-style:none}
.hz li{background:var(--hondo);border-left:4px solid var(--b);border-radius:var(--r);padding:10px 14px}
.hz small{color:var(--mut);font-size:14px}
body:not([data-v=draft]) .solo-draft{display:none!important}
@media (min-width:1500px) and (min-height:900px){.slot{height:124px}#avG strong{font-size:200px}}
@media (max-width:1080px){
.dcab{display:block}.dcab .pts{text-align:left;margin-top:6px}.dcab .pts small,.dcab .pts b{display:inline}
.filtros>.chips>#posc{flex-wrap:wrap}
#sugC{grid-template-columns:minmax(0,1fr) minmax(0,1fr)}
.teams{grid-template-columns:minmax(0,1fr) 200px minmax(0,1fr);gap:14px;padding:12px}
.slot{height:84px}.slots{gap:5px}
.rt{grid-template-columns:repeat(3,minmax(0,1fr))}
.hb{grid-template-columns:repeat(9,minmax(0,1fr))}
.nota{grid-template-columns:240px minmax(0,1fr)}
}
@media (max-width:1180px){.tabs button{padding:0 14px}.tira{--n:130px}.fase{flex-basis:130px}.fcab b{font-size:25px}.dosf{gap:18px}.cara3{grid-template-columns:100px minmax(0,1fr) auto;gap:10px}.cara3 img{width:100px}}
@media (max-width:760px){
#esL{grid-template-columns:repeat(2,minmax(0,1fr))}#esD{flex-basis:100%}
.tira{--n:96px}.fl>span{font-size:14px}.fl em{display:none}.fl .sb{width:15px;height:15px;margin:-8px 0 0 -8px}.noches i::after{content:''}.frase{font-size:34px;margin:10px 0 14px}.fases{flex-direction:column;min-height:0;gap:8px}.fase,.fase.ab{flex:none}.fcab,.ab .fcab{flex:none;flex-direction:row;align-items:center;gap:14px;min-height:64px;padding:0 16px}.ab .fcab{padding-right:44px}.fcab i,.ab .fcab i{font-size:42px}.fcab b,.ab .fcab b{font-size:27px;margin:0}.fcab span,.ab .fcab span{margin:0 0 0 auto;font-size:14px;text-align:right}.ab .fcu{padding:16px 14px}.dosf{grid-template-columns:minmax(0,1fr)}#yoN b{font-size:96px}.rch{gap:3px;height:60px}.pill{max-width:128px;padding:0 10px;font-size:14px}#cfg{padding:0 10px}.marca{font-size:23px}
main{padding:0 14px 96px}
header{gap:8px}
.marca{margin-right:auto}
.tabs{position:fixed;z-index:5;left:0;right:0;bottom:0;margin:0;background:var(--pan);padding:6px 6px calc(6px + env(safe-area-inset-bottom));border-top:1px solid var(--line)}.tabs button{display:grid;justify-items:center;align-content:center;gap:4px;flex:1 1 0;min-height:50px;font-size:11px;padding:4px 0}.tabs svg{display:block;width:21px;height:21px;fill:none;stroke:currentColor;stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round}
.cab{margin:12px 0 10px}#titulo{font-size:32px}
.aj{grid-template-columns:minmax(0,1fr);gap:16px}.ajn{display:none}.tres,.dosc{grid-template-columns:minmax(0,1fr)}#tostada{top:auto;bottom:84px;width:max-content}
.filtros{flex-wrap:nowrap;overflow-x:auto;justify-content:flex-start;padding-bottom:4px}.filtros>*,.filtros .chips>*,.bans>*{flex:none}.filtros .chips,.bans{flex-wrap:nowrap}
.teams{grid-template-columns:minmax(0,1fr);gap:10px}
.medio{order:-1;text-align:left}
.team h2{margin-bottom:4px}.team:last-child h2{text-align:left}
.slot{height:66px}.slot span{font-size:11px;padding:2px 2px 1px}
#sugC{grid-template-columns:minmax(0,1fr)}
.det{order:-1}.dtop{grid-template-columns:minmax(0,1fr)}.cara img{min-height:0;aspect-ratio:2}
.dcab h3{font-size:24px}.dcab{display:flex}.dcab .pts{margin:0;text-align:right}.dcab .pts b{display:block}
ol#sug li{grid-template-columns:92px minmax(0,1fr) auto;gap:12px;padding-right:12px}ol#sug li>img{width:92px}
#bans .its{grid-template-columns:repeat(2,minmax(0,1fr));gap:8px}
#bans .it:first-child{grid-column:span 2;grid-row:auto}
#bans .it:first-child img{height:180px;min-height:0;flex:none}
#bans .it:first-child b{font-size:28px}
#bans .it img{height:84px}#bans .it b{font-size:16px}
.hb{gap:4px}.tls{grid-template-columns:minmax(0,1fr)}
.rt{grid-template-columns:minmax(0,1fr);gap:6px}
.rt>div{display:grid;grid-template-columns:76px minmax(0,1fr);align-items:center}.rt img{height:56px}.rt p{padding:6px 12px}
.tl>div{grid-template-columns:40px minmax(0,1fr)}.tl strong{font-size:22px}.tl span.hs{grid-template-columns:repeat(3,minmax(0,1fr));padding:6px;gap:6px}.tl button span{display:block}.tl button span b{display:block}
#iQuick,#tiers .chips{flex-wrap:nowrap;overflow-x:auto}#iQuick>*,#tiers .chips>*{flex:none}
.jg,.nota,.ih{grid-template-columns:minmax(0,1fr)}
.rel{grid-template-columns:auto minmax(0,1fr) auto;gap:12px;padding-right:14px}.rel>img{width:104px;height:78px}.rel h2{font-size:23px}.rel .dato b{font-size:26px}.rel .dato.o{display:none}
#avG strong{font-size:132px}
.nota .oro{border:0;border-bottom:1px solid var(--line);display:grid;grid-template-columns:42% minmax(0,1fr)}.nota .oro img{height:100%;aspect-ratio:auto}
.ph{padding:14px}
.nums{grid-template-columns:repeat(2,minmax(0,1fr));gap:8px}.nums div{padding:10px 14px}
.ih>div{padding:12px 16px 16px}
.g{grid-template-columns:76px minmax(0,1fr)}.g>img{width:76px;height:43px}.g .r{grid-column:1/-1}.g .r img{width:36px;height:21px}
}
@media (prefers-reduced-motion:reduce){*,*::before,*::after{animation:none!important;transition:none!important}}
@media (min-width:761px) and (max-width:1530px){.filtros .chips{gap:5px}.filtros .chips button,.filtros select{padding:0 9px;font-size:14px}.filtros .chips>span:not([id]){font-size:14px}.bans button{width:40px;height:24px}}
/* ===== Sistema: tres tamaños de texto, una sola caja, espacios de 8 en 8 ===== */
body{font-size:16px}
button,select,.campo{min-height:44px;border-color:transparent}button:hover,select:hover{border-color:var(--mut)}.campo{border-color:var(--line)}
.lnk{min-height:44px}
main{max-width:1280px;padding:0 32px 64px}
header{padding:14px 0}
h2{font-size:26px}h3{font-size:20px}#titulo{font-size:36px}.cab{margin:18px 0 20px}
body:is([data-v=inicio],[data-v=avisos]) #titulo{display:none}body:is([data-v=inicio],[data-v=avisos]) .cab{margin:6px 0}
.ph,.sug,.panel,.teams,.nums div,.nota,.ih,.tl>div,.rel{border:0;border-radius:12px}
.ph{padding:24px;margin-top:24px}
.sec{margin:32px 0 16px}.pri{min-height:48px;padding:0 24px}
.seg{display:flex;background:var(--hondo);border-radius:var(--r);padding:4px;gap:4px}.seg button{min-height:40px;padding:0 20px;background:none}.seg button[aria-pressed=true]{background:var(--ink);color:var(--osc);font-weight:650}
/* Inicio */
.ahora1{display:grid;grid-template-columns:minmax(0,1fr) 340px;gap:40px;align-items:center;background:var(--pan);border-radius:12px;padding:36px;border-left:8px solid var(--t,var(--al))}
.ahora1 h1{font-size:52px;line-height:1.05}.ahora1 p{margin:10px 0 24px;color:var(--mut);font-size:18px;max-width:46ch}.ahora1 .pri{font-size:18px;min-height:56px;padding:0 32px}
.lis{display:grid;gap:4px;list-style:none;margin:0;padding:0}.lis li{display:flex;justify-content:space-between;align-items:center;gap:12px;min-height:48px;border-bottom:1px solid var(--line)}.lis li:last-child{border:0}.lis b{font-weight:550}.lis span{color:var(--mut)}.lis .w{color:var(--al)}
.dosi{display:grid;grid-template-columns:minmax(0,1.35fr) minmax(0,1fr);gap:24px}.dosi h3{margin:24px 0 12px}.dosi .ph>.fila{min-height:48px}
.cara3{grid-template-columns:120px minmax(0,1fr) auto;height:68px;background:var(--hondo)}.cara3 img{width:120px;height:68px}.cara3 b{font-size:22px}.cara3 strong{font-size:26px}.cara3.it1{grid-template-columns:68px minmax(0,1fr) auto;height:52px;cursor:default}.cara3.it1 img{width:68px;height:52px;clip-path:none}.cara3.it1 b{font:650 16px var(--f)}.cara3.it1 strong{font:550 15px var(--f);color:var(--mut)}
#yoN{margin:20px 0 24px}#yoN b{font-size:112px;color:var(--al)}
/* Draft */
.dbar{margin-bottom:16px}.teams{padding:20px 24px}.slot{height:112px;border:0;border-bottom:4px solid var(--c);background:var(--hondo)}
.slot.vacio{border:2px dashed var(--line);font-size:28px;color:var(--mut);justify-content:center;align-items:center;font-weight:400}.slot.vacio:hover{border-color:var(--ink);color:var(--ink)}
.slot:not(.vacio,.tu):hover{outline:2px solid var(--ink)}
.filtros{margin:20px 0}.filtros .chips button{min-height:44px;padding:0 16px;font-size:16px}.filtros select{min-height:44px;font-size:16px}
.bans button{width:56px;height:36px;min-height:0;font-size:20px;line-height:1}.bans{font-size:16px}
#sugC{gap:24px}.panel{padding:20px 24px}.panel.det{padding:0}ol#sug{gap:8px}ol#sug li{border:2px solid transparent;min-height:68px}ol#sug li>img{height:68px}ol#sug li[aria-current=true]{box-shadow:none}ol#sug li .sc{font-size:28px}
.dtop{grid-template-columns:minmax(0,1fr)}.cara img{height:230px;min-height:0;aspect-ratio:auto}.dcab{padding:20px 24px 0}.dcab h3{font-size:40px}.dcab .pts b{font-size:44px}#porque{font-size:18px;margin:12px 24px 0}.dcu{padding:20px 24px 24px}.dcu .acc{margin:0 0 16px}.fx{font-size:16px;margin-top:12px}.cx h4{font-size:14px}
body.baneo #sugTabla,body.baneo .filtros>.chips{display:none}body.baneo .teams{margin-bottom:24px}#bans .it{border:0}
#bans .it:first-child b{font-size:40px}
/* Partida */
.jg{gap:32px;margin-top:24px}.jb{gap:12px}.jb>h2{margin:0}.jb>*+h2{margin-top:20px}
.hoy{display:grid;gap:12px}.hoy>:empty{display:none}.hoy:not(:has(>*>*))::after{content:'Nada urgente por ahora.';color:var(--mut);padding:8px 0}
.nx div,#avB,#avU,#avS:not(:empty),#avK:not(:empty),#avI:not(:empty),#avRo:not([hidden]){border:0;border-radius:var(--r);min-height:64px;font-size:18px}
#avS:not(:empty),#avK:not(:empty),#avI:not(:empty){border-left:6px solid var(--acc)}#avS b,#avK b,#avI>div>b{font-size:22px}
#avU,#avB{border-left:6px solid var(--b)}#avU img{width:64px;height:64px}
.nx .y{box-shadow:inset 6px 0 var(--acc)}
#avG{border:0;border-radius:12px;padding:28px;text-align:left}#avG.urge{box-shadow:inset 0 0 0 3px var(--acc)}#avG strong{margin:0 0 12px;font-size:148px}#avG .junta{display:flex;flex-wrap:wrap;gap:12px 28px}#avG .junta span{display:flex;align-items:center;gap:12px;font-size:20px;font-weight:600}#avG .junta .sb{width:40px;height:40px;margin:0}
#vAvisos.sin .solo-vivo,#vAvisos:not(.sin) #avPl,#vAvisos.sin #avL{display:none}#vAvisos.sin .jg{grid-template-columns:minmax(0,1fr);margin:0}#vAvisos.sin #avG h2{font-size:36px}#vAvisos.sin #avG p{font-size:18px}
.rel{padding-right:28px}.rel .dato b{font-size:52px}
.vsl .its{grid-template-columns:repeat(auto-fill,minmax(min(100%,300px),1fr));gap:12px}.vsl .it{border:0;padding:16px}.vsl .it small{font-size:15px;margin-top:2px}
/* Progreso */
#vHist>.seg button{flex:none}#vHist>.seg{width:max-content;max-width:100%;overflow-x:auto;margin-bottom:24px}.sub[hidden]{display:none}.sub>.ph:first-child,.sub>div:first-child>.ph:first-child{margin-top:0}
.nota .der{padding:28px}.mt{font-size:16px;gap:14px 20px}.nota p{font-size:17px}
.g{grid-template-columns:96px minmax(0,1.1fr) minmax(0,1.6fr) auto;align-items:center;gap:4px 20px;padding:10px 0}.g>img{width:96px;height:54px;grid-row:span 2}.g>div{grid-column:auto}.g .r+.r{grid-column:3}.g>.l:last-child{grid-column:4;grid-row:1/span 2;flex-wrap:nowrap}.g .r{flex-wrap:nowrap}.g .r span{border-bottom-width:3px}.g button{min-height:40px;font-size:14px;padding:0 14px}.g [data-del]:not([data-ok]){background:none;color:var(--mut)}
/* Héroes */
.tl span.hs{grid-template-columns:repeat(auto-fill,minmax(150px,1fr));gap:12px;padding:16px}.tl img{height:78px}.tl button{border:2px solid transparent}.tl button span{font-size:15px;padding:8px 10px}.tl>div{grid-template-columns:72px minmax(0,1fr)}
.grid{grid-template-columns:repeat(auto-fill,minmax(108px,1fr));gap:8px}.h span{font-size:14px;padding:2px 6px}
dialog.dh,#dPool,#dSlot{border:0;border-radius:12px;padding:24px}
#dSlot{width:min(980px,calc(100vw - 28px));height:min(760px,calc(100vh - 28px));background:var(--bg);color:var(--ink)}#dSlot[open]{display:flex;flex-direction:column;gap:16px}#dSlot::backdrop{background:#0B0810B3}
#dsQ{flex:1 1 240px}#dsG{overflow:auto;align-content:start;flex:1;margin:0;padding:3px}#dsG .h,#dpG .h{aspect-ratio:auto;height:70px}#dsG .h.used{opacity:.25}#dsG .h.aqui{opacity:1;box-shadow:0 0 0 3px var(--al)}
#yoN{flex-wrap:wrap}#yoN>p{flex:1}.mej{flex:1 0 100%;background:var(--hondo);border-left:6px solid var(--acc);border-radius:var(--r);padding:16px 20px}.mej h3{margin:0 0 4px}#yoN .mej p{font-size:17px;margin-bottom:6px}
.cara3 .x{font-weight:600}.cara3.it1{overflow:hidden;border-radius:var(--r)}
.dbar .bans{margin-right:auto}body:has(dialog[open]) #tostada{visibility:hidden}
.g>img,.g>.l:last-child{grid-row:auto}.g .r+.r{grid-row:2}#lista{margin-top:16px}.two{gap:0 24px}.sub .two .ph{margin-top:0}
.tres button{align-content:start}
@media (max-width:1080px){.ahora1{grid-template-columns:minmax(0,1fr)}.g{grid-template-columns:96px minmax(0,1fr) auto}.g .r,.g .r+.r{grid-column:2}.g>.l:last-child{grid-column:3}.slot{height:92px}}
@media (max-width:760px){main{padding:0 16px 96px}#inB .cara3{grid-template-columns:100px minmax(0,1fr);grid-template-rows:1fr 1fr;gap:0 12px;height:76px}#inB .cara3 img{width:100px;height:76px;grid-row:span 2}#inB .cara3 b{align-self:end;font-size:20px}#inB .cara3 .x{align-self:start;font-size:15px}#vHist>.seg button{padding:0 12px}.dosi{grid-template-columns:minmax(0,1fr);gap:0}.ahora1{padding:22px;gap:20px}.ahora1 h1{font-size:36px}.ph{padding:18px}.jg{gap:20px}#avG strong{font-size:110px}.slot{height:76px}.cara img{height:170px}.g{grid-template-columns:76px minmax(0,1fr)}.g>img{width:76px;height:43px}.g .r,.g .r+.r,.g>.l:last-child{grid-column:1/-1;grid-row:auto}.g .r{flex-wrap:wrap}.seg button{padding:0 14px}.tl span.hs{grid-template-columns:repeat(2,minmax(0,1fr))}.tl>div{grid-template-columns:44px minmax(0,1fr)}.nota,.ih{grid-template-columns:minmax(0,1fr)}.fila .ctl select{max-width:100%}}
/* ===== Ventana de escritorio: todo cabe en la ventana y solo se desplazan los paneles ===== */
.solo-app{display:none!important}
@media (min-width:900px) and (min-height:520px){
.solo-app{display:flex!important}svg.solo-app{display:inline-block!important}
:root{--r:5px;--raya:#3A3047;--encima:#372E43}
html,body{height:100%;overflow:hidden}
body{display:flex;flex-direction:column;font-size:14px;line-height:1.4;user-select:none;cursor:default}
input,code{user-select:text}
*{scrollbar-width:thin;scrollbar-color:#5A4C6A transparent}
main{flex:1;min-height:0;max-width:none;width:100%;margin:0;padding:0;display:flex;flex-direction:column}
button,select,.campo{min-height:32px;padding:0 12px;border-radius:var(--r);transition:background .1s,border-color .1s,color .1s}
button:hover,select:hover{background:var(--encima);border-color:transparent}button:active:not(:disabled){transform:translateY(1px);filter:brightness(.9)}
.pri{min-height:36px;padding:0 18px}.pri:hover{background:#FFDD86}
h2{font-size:20px}h3{font-size:17px}.note{font-size:13px}
.lnk:hover{background:none;color:var(--ink)}
/* Barra de arriba: las pantallas y lo de siempre */
header{flex:none;flex-wrap:nowrap;height:52px;padding:0 10px 0 16px;gap:8px;border-bottom:1px solid var(--raya)}
.marca{font-size:0;gap:0;margin:0 12px 0 0}.marca svg{width:28px;height:28px}
.tabs{align-self:stretch;gap:0}
.tabs button{display:flex;align-items:center;gap:9px;height:100%;padding:0 18px;border-radius:0;font-weight:600;position:relative}
.tabs button:hover{background:var(--pan)}.tabs button:active{transform:none}
.tabs svg,#buscar svg,#cfg svg{display:block;width:18px;height:18px;fill:none;stroke:currentColor;stroke-width:1.9;stroke-linecap:round;stroke-linejoin:round}
.tabs button[aria-selected=true]{clip-path:none;background:var(--pan);color:var(--ink)}
.tabs button[aria-selected=true]::after{content:'';position:absolute;left:12px;right:12px;bottom:0;height:3px;background:var(--al);transform:skewX(-24deg)}
.tabs button[aria-selected=true] svg{color:var(--al)}
#buscar,#cfg{align-items:center;gap:8px;color:var(--mut)}#buscar{min-width:230px;background:var(--pan)}#cfg{display:flex;background:none}#cfg:hover{background:var(--pan);color:var(--ink)}
kbd{margin-left:auto;font:600 11px var(--f);color:var(--mut);border:1px solid var(--line);border-radius:4px;padding:1px 6px}
.pill{min-height:32px;border-color:transparent;max-width:340px}.pill:hover{background:var(--pan)}
.cab{display:none}#muda{margin:0;border-radius:0;min-height:36px;font-size:14px}
#pie{flex:none;height:26px;align-items:center;justify-content:space-between;gap:20px;padding:0 14px;border-top:1px solid var(--raya);font-size:12px;color:var(--mut);white-space:nowrap}#pie span{overflow:hidden;text-overflow:ellipsis}#pie #st.listo{display:inline}
/* Cada pantalla: paneles pegados, separados por una línea */
main>div[id^=v]{flex:1;min-height:0;display:grid;gap:1px;background:var(--raya);animation:entra .14s ease-out}
@keyframes entra{from{opacity:0}}
main>div[id^=v]>*{background:var(--bg);overflow:auto;margin:0}
.ph,.panel,.teams,.sug{border-radius:0;margin:0}.ph{padding:16px;background:none}
/* Inicio */
#vInicio{grid-template-columns:300px minmax(0,1fr)}
#vInicio .ahora1{display:flex;flex-direction:column;align-items:stretch;justify-content:flex-start;gap:28px;padding:28px 20px;border:0;border-radius:0;background:var(--pan)}
.ahora1 h1{font-size:34px}.ahora1 h1::before{content:'';display:block;width:44px;height:10px;background:var(--t);transform:skewX(-24deg);margin:0 0 18px 2px}
.ahora1 p{font-size:15px;margin:8px 0 20px}.ahora1 .pri{width:100%;min-height:48px;font-size:16px}
.ahora1 .lis{margin-top:auto}.lis li{min-height:42px}.lis{font-size:14px}
#vInicio .dosi{display:grid;grid-template-columns:minmax(0,1fr) 340px;gap:1px;background:var(--raya);overflow:hidden}
.dosi .ph{background:var(--bg);overflow:auto;padding:16px 20px}.dosi h3{margin:18px 0 8px}.dosi .ph>.fila{min-height:36px}
#inB{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:8px}#inB .cara3{grid-template-columns:84px minmax(0,1fr);grid-template-rows:1fr 1fr;gap:0 10px;height:60px;margin:0;padding-right:8px}#inB .cara3 img{width:84px;height:60px;grid-row:span 2}#inB .cara3 b{align-self:end;font-size:17px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}#inB .cara3 .x{align-self:start;font-size:13px}#inB .note{grid-column:1/-1;margin:0}
.cara3:hover{background:var(--encima)}
#inC .tira{margin-top:4px}.dosi h3:has(+#inC){display:none}#inC{margin-top:16px}.fl h3{margin:0}.fl{min-height:27px}.fl.tit{min-height:36px}
#yoN{margin:12px 0 18px;gap:16px}#yoN b{font-size:84px}#yoN p,#inR p{font-size:15px}#yoN small{font-size:13px}.mej{padding:12px 14px;border-left-width:4px}#yoN .mej p{font-size:14px}.rch{height:56px;gap:3px}
/* Draft */
#vDraft{grid-template:auto auto minmax(0,1fr)/190px minmax(0,1fr) minmax(380px,34%)}
#vDraft>.dbar,#vDraft>.teams{grid-column:1/-1}
.dbar{padding:8px 14px;flex-wrap:nowrap}.seg{padding:3px}.seg button{min-height:28px;padding:0 14px}
.bans button{width:46px;height:28px}
.teams{padding:10px 14px 12px;background:var(--pan)!important;grid-template-columns:minmax(0,1fr) 230px minmax(0,1fr)}.team h2{font-size:15px;margin-bottom:5px}
.slot{height:88px;transition:outline-color .1s}.slot.tu{animation:late 1.6s ease-in-out infinite alternate}@keyframes late{to{background:#FFD05B1F}}
#pct{font-size:44px}
.filtros{display:block;padding:12px 8px}.filtros .chips,.filtros .chips#posc,.filtros #roles{display:flex;flex-direction:column;align-items:stretch;gap:2px;width:100%}.filtros #posc::before,.filtros #roles::before{content:'Tu posición';font-size:12px;color:var(--mut);padding:2px 10px 4px}.filtros #roles::before{content:'Mostrar';margin-top:14px}
.filtros .chips button,.filtros select{min-height:32px;padding:0 10px;font-size:14px;text-align:left;background:none;font-weight:500}.filtros .chips button:hover,.filtros select:hover{background:var(--pan)}.filtros .chips button[aria-pressed=true]{background:var(--hondo);color:var(--ink);font-weight:650;border-color:transparent;box-shadow:inset 3px 0 var(--al)}.filtros select{background:var(--pan);padding:0 6px}.filtros #posc[hidden],.filtros #roles[hidden]{display:none!important}
#sugTabla,#sugC{display:contents!important}
#sugVs:empty{display:none}#sugC .panel{background:var(--bg);overflow:auto;padding:0;position:relative}
#sugT{position:sticky;top:0;z-index:1;margin:0;padding:10px 14px;background:var(--bg);font-size:18px;border-bottom:1px solid var(--raya)}
ol#sug{gap:0}ol#sug li,ol#sug:not(.todo) li:nth-child(n+6){display:grid}
ol#sug li{grid-template-columns:64px minmax(0,1fr) 64px;min-height:42px;height:42px;gap:12px;padding-right:16px;background:none;border:0;border-bottom:1px solid #2A2333;border-radius:0}
ol#sug li>img{width:64px;height:41px}ol#sug li div{display:grid;grid-template-columns:minmax(0,1fr) 130px;align-items:center}ol#sug li b{font-size:15px;font-weight:600}ol#sug li .sc{font-size:20px;text-align:right}
ol#sug li:hover{background:var(--pan)}ol#sug li[aria-current=true]{background:var(--hondo);box-shadow:inset 3px 0 var(--al);border-color:transparent}ol#sug li:focus-visible,.g:focus-visible,#tiers button:focus-visible{outline:2px solid var(--neu);outline-offset:-2px}
#sugC .panel>.fila{margin:0!important;padding:10px 14px}ol#sug li.nada{display:block;height:auto}
#sugC .det{background:var(--pan)}.cara img{height:170px}.dcab{padding:14px 18px 0}.dcab h3{font-size:30px}.dcab .pts b{font-size:32px}#porque{font-size:15px;margin:8px 18px 0}.dcu{padding:14px 18px}.fx{font-size:14px}.cx{grid-template-columns:repeat(2,minmax(0,1fr))}
#vDraft:has(#sugC[hidden]){grid-template-columns:minmax(0,1fr)}#vDraft:has(#sugC[hidden]) #sugC>*,#vDraft:has(#sugC[hidden])>.filtros{display:none}#sugVs{padding:16px}#sugVs,#bans{background:var(--bg);overflow:auto}
#bans:empty{display:none}body.baneo #sugTabla,body.baneo #sugTabla>*,body.baneo .filtros{display:none!important}body.baneo .teams{margin:0}#vDraft>#bans{grid-column:1/-1;padding:14px;display:flex;flex-direction:column}#vDraft>#bans:empty{display:none}
#bans .its{flex:1;min-height:0;grid-template-rows:repeat(2,minmax(0,1fr));gap:8px}#bans .it img,#bans .it:first-child img{flex:1 1 0;height:0;min-height:60px}#bans .it>span{flex:none}#bans .it:hover{outline:2px solid var(--en);outline-offset:-2px}
/* Partida */
#vAvisos{grid-template:auto minmax(0,1fr)/340px 380px minmax(0,1fr)}
#vAvisos>.rel{grid-column:1/-1;padding-right:18px;border-radius:0;background:var(--pan)}.rel>img{width:120px;height:62px}.rel h2{font-size:24px}.rel .dato b{font-size:36px}.rel .dato{min-width:110px}
#vAvisos .jg{display:contents}.jb{background:var(--bg);overflow:auto;padding:14px;align-content:start;gap:8px}.jb>h2,#avDer .sec{font-size:17px;margin:0 0 2px}.jb>*+h2{margin-top:14px}#avDer .sec{margin:18px 0 8px}#avDer>div:first-child .sec{margin-top:0}
#avG{padding:16px 18px;border-radius:var(--r)}#avG strong{font-size:112px}#avG .junta{display:grid;gap:8px}#avG .junta span{font-size:16px;gap:10px}#avG .junta .sb{width:28px;height:28px}
.nx div,#avB,#avU,#avRo:not([hidden]){min-height:46px;font-size:15px}.nx b{font-size:24px}#avU img{width:46px;height:46px}#avRo b{font-size:15px}#avB{padding:8px 14px}
#avS:not(:empty),#avK:not(:empty),#avI:not(:empty){min-height:62px;border-left-width:4px}#avS img{width:62px;height:62px}#avI img,#avK img{width:84px;height:62px}#avS b,#avK b,#avI>div>b{font-size:17px}.hoy{gap:8px}
#avDer{padding:14px 16px}#avDer .rt{grid-template-columns:repeat(3,minmax(0,1fr))}.rt img{height:52px}.vsl .its{grid-template-columns:repeat(auto-fill,minmax(250px,1fr));gap:8px}.vsl .it{padding:10px 12px}.vsl .it b{font-size:15px}.vsl .it small{font-size:13px}
#vAvisos:not(.sin)>#avPl,#vAvisos.sin>#avDer,#vAvisos.sin .jb+.jb,#vAvisos.sin>.rel{display:none}#vAvisos.sin{grid-template:minmax(0,1fr)/380px minmax(0,1fr)}#vAvisos.sin .jb{background:var(--pan)}#vAvisos.sin #avG{padding:10px 6px;background:none;box-shadow:none}#vAvisos.sin #avG h2{font-size:26px}#vAvisos.sin #avG p{font-size:14px}#avPl{padding:16px 20px!important}
/* Progreso: la lista a la izquierda, lo elegido a la derecha */
#vHist{grid-template:auto minmax(0,1fr)/390px minmax(0,1fr)}#vHist>.ph:only-child{grid-column:1/-1;grid-row:1/-1}
#vHist>.seg{grid-column:2;width:auto;border-radius:0;margin:0;padding:6px 14px}#vHist>.seg [data-sub=part]{display:none}
.sub{grid-column:2;grid-row:2;padding:16px 20px}.sub[data-s=part]{grid-column:1;grid-row:1/-1;padding:0}#partidas{padding:0}#partidas>.fila{position:sticky;top:0;z-index:1;background:var(--bg);padding:10px 12px;border-bottom:1px solid var(--raya)}#partidas>.fila h3{display:none}#partidas .ctl{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));width:100%}#partidas select{padding:0 4px;font-size:13px}#partidas>.note{padding:8px 12px}
#lista{margin:0}.g{grid-template-columns:72px minmax(0,1fr) auto;height:50px;padding:0 10px 0 0;gap:0 12px;border:0;border-bottom:1px solid #2A2333;overflow:hidden;box-shadow:inset 3px 0 transparent}.g>img{width:72px;height:49px;border-radius:0}.g .r,.g [data-nota]{display:none}.g .l{flex-wrap:nowrap;white-space:nowrap;gap:10px;font-size:13px}.g .l b{font-size:14px;width:56px}.g .pd{display:none}.g .l>*{flex:none}.g .l:not(:last-child) span:nth-of-type(1){width:96px}.g .l:not(:last-child) .pd+span,.g .l:not(:last-child) span:nth-of-type(2){min-width:52px}.g>.l:last-child{grid-column:3}.g [data-del]{opacity:0;padding:0 8px;min-height:28px;font-size:13px}.g:hover [data-del],.g.borra [data-del],.g [data-del]:focus-visible,.g [data-del][data-ok]{opacity:1}.g:hover{background:var(--pan)}.g[aria-current]{background:var(--hondo);box-shadow:inset 3px 0 var(--al)}
.g>img{box-shadow:none}.nota{grid-template-columns:260px minmax(0,1fr);border-radius:var(--r)}.nota .der{padding:18px 20px}.mt{font-size:14px;gap:10px 16px}.nota p{font-size:15px}
.eq{display:flex;flex-wrap:wrap;gap:8px 20px;margin-bottom:18px}.eq span{display:flex;gap:3px;border-bottom:3px solid var(--c);padding-bottom:4px}.eq img{width:52px;height:30px;object-fit:cover;border-radius:3px}.eq .yo{outline:2px solid var(--acc)}
.sub .ph{background:var(--pan);border-radius:var(--r);margin-top:10px}.nums{gap:10px}.nums div{border-radius:var(--r)}
/* Héroes: lista a la izquierda, ficha a la derecha */
#vItems{grid-template-columns:390px minmax(0,1fr)}
#iIzq{display:flex;flex-direction:column;overflow:hidden!important}#iIzq .busca{flex:none;padding:10px 12px;border-bottom:1px solid var(--raya)}#hq{flex:1 1 100%;background:var(--pan)}#iQuick{flex-wrap:nowrap;overflow-x:auto}#iQuick button{flex:none;min-height:28px;padding:0 8px;font-size:13px}#iQuick [data-tl],#iQuick:not(:has([data-id])){display:none}
#hr{margin:0;padding:10px 12px;overflow:auto;grid-template-columns:repeat(3,minmax(0,1fr))}#hr .h{aspect-ratio:auto;height:64px}
#tiers{margin:0;overflow:auto;flex:1}#tiers[hidden]{display:none}#tiers>.chips{position:sticky;top:0;z-index:1;background:var(--bg);padding:8px 12px;gap:2px;border-bottom:1px solid var(--raya)}#tiers>.chips button{min-height:28px;padding:0 8px;font-size:13px;background:none}#tiers>.chips button[aria-pressed=true]{background:var(--ink)}
.tl{margin:0;gap:0}.tl>div{grid-template-columns:38px minmax(0,1fr);border-radius:0;background:none;border-bottom:1px solid var(--line)}.tl strong{font-size:22px;place-items:start center;padding-top:8px}.tl span.hs{grid-template-columns:minmax(0,1fr);gap:0;padding:0}
.tl button{display:grid;grid-template-columns:60px minmax(0,1fr);gap:10px;align-items:center;height:36px;border:0;border-radius:0;background:none;padding-right:14px}.tl img{width:60px;height:35px}.tl button span{font-size:14px;padding:0}.tl button:hover{background:var(--pan)}.tl button[aria-current]{background:var(--hondo);box-shadow:inset 3px 0 var(--al)}.tl button.star span b::after{content:' ★';color:var(--acc)}#tiers>.note{padding:8px 12px}
.ih{grid-template-columns:230px minmax(0,1fr);border-radius:0;margin:0}.ih>img{height:130px;aspect-ratio:auto}.ih>div{padding:10px 20px}.ih h2{font-size:30px}.ih .chips{margin-top:6px}.ih .note{margin:2px 0}
#iVs>.ph,#iVs>*{padding:14px 18px}#iBody{columns:2;column-gap:10px;padding:10px 18px}#iBody>*{break-inside:avoid;margin:0 0 10px;background:var(--pan);border-radius:var(--r)}#iBody .rt{grid-template-columns:repeat(3,minmax(0,1fr))}#iBody .hb{grid-template-columns:repeat(9,minmax(0,1fr))}#iBody .tls{grid-template-columns:minmax(0,1fr)}#iBody .its{grid-template-columns:repeat(2,minmax(0,1fr))}#iBody .it{background:none;padding:4px 0}
/* Ajustes y Conexión */
#vAjustes>.aj{display:grid;grid-template-columns:230px minmax(0,1fr);gap:1px;background:var(--raya);padding:0;border:0;align-items:stretch;overflow:hidden}.aj>*{background:var(--bg);overflow:auto}.ajn{position:static;display:block;padding:10px 8px}.ajn button{display:block;width:100%;min-height:36px;border:0;border-radius:var(--r);margin-bottom:2px}.ajn button:hover{background:var(--pan)}.ajn button[aria-pressed=true]{background:var(--hondo);color:var(--ink);font-weight:650;box-shadow:inset 3px 0 var(--al)}
.aj>div{padding:22px 28px}.aj section{display:none;max-width:780px;border:0;padding:0;margin:0}.aj section.on{display:block}.aj h2{font-size:24px;margin-bottom:14px}
#vEstado{grid-template:auto minmax(0,1fr)/minmax(0,1fr) 340px}#vEstado .senal{grid-column:1/-1;border:0;padding:14px 20px;background:var(--pan)}#esR{font-size:22px}#vEstado>.sec{display:none}#vEstado>#esL{margin:0}#vEstado .ph{padding:18px 20px}#esL{grid-template-columns:minmax(0,1fr);align-content:start;padding:20px;gap:20px}#esL li{padding:0 0 0 30px}#esL li::before{left:6px;right:auto;top:16px;bottom:-22px;width:3px;height:auto}#esL li:last-child::before{display:none}#esL .pt{top:3px}
/* Encima de todo */
#menu{position:fixed;z-index:20;min-width:210px;padding:5px;background:#3A3047;border:1px solid #57496A;border-radius:7px;box-shadow:0 10px 30px #0008;display:grid;animation:entra .09s}#menu b{padding:5px 10px 7px;font:700 16px var(--d)}#menu button{text-align:left;background:none;border:0;min-height:30px;padding:0 10px;font-weight:500;border-radius:4px}#menu button:hover,#menu button:focus{background:var(--al);color:var(--osc);outline:0}#menu hr{border:0;border-top:1px solid #57496A;margin:5px 4px}
#tostada{top:auto;left:auto;right:16px;bottom:42px;transform:none;min-height:44px;box-shadow:0 8px 24px #0007;animation:sube .16s ease-out}@keyframes sube{from{transform:translateY(12px);opacity:0}}
dialog.dh,#dPool,#dSlot{border:1px solid #57496A;border-radius:8px;padding:16px;box-shadow:0 20px 60px #000A}#dSlot,#dPool{height:min(640px,calc(100vh - 40px))}#dSlot[open],#dPool[open]{animation:entra .12s}.grid{gap:6px}.h:hover{outline:2px solid var(--ink);outline-offset:-2px}.h:hover img{filter:brightness(1.15)}
}
@media (min-width:900px) and (min-height:820px){.fl{min-height:31px}.fl.tit{min-height:44px}#avPl .fl{min-height:36px}}
@media (min-width:900px) and (max-width:1180px){#inB{grid-template-columns:minmax(0,1fr);gap:4px}#inB .cara3{grid-template-columns:64px minmax(0,1fr) auto;grid-template-rows:1fr;height:40px}#inB .cara3 img{width:64px;height:40px;grid-row:auto}#inB .cara3 b,#inB .cara3 .x{align-self:center}.dcab{display:flex}.dcab .pts{margin:0;text-align:right}.dcab .pts b,.dcab .pts small{display:block}.g .l:not(:last-child) span:nth-of-type(1){width:auto}.g .l span:last-child:nth-of-type(n+3){display:none}.ahora1 .lis{font-size:13px}#buscar{min-width:0;font-size:0;gap:0}#buscar kbd{display:none}.tabs button{padding:0 12px}#vInicio .dosi{grid-template-columns:minmax(0,1fr) 290px}#vInicio{grid-template-columns:250px minmax(0,1fr)}#vAvisos{grid-template-columns:290px 320px minmax(0,1fr)}#vHist,#vItems{grid-template-columns:320px minmax(0,1fr)}#iBody{columns:1}#vDraft{grid-template-columns:160px minmax(0,1fr) 340px}.nota{grid-template-columns:200px minmax(0,1fr)}}
@media (max-width:760px){.nota .n{margin:0 auto 12px;width:120px;height:120px;font-size:54px;box-shadow:none}}
@media (min-width:900px) and (min-height:520px){.vacia,#bans:not(:has(.its)):not(:empty){min-height:60vh;display:grid!important;place-content:center;justify-items:center;text-align:center;gap:10px}.vacia h2{font-size:26px}.vacia p{max-width:44ch;margin:0;color:var(--mut)}#bans:not(:has(.its)) .note{font-size:16px;display:grid;justify-items:center;gap:14px}
.g .l b:not(.w,.x){width:auto}.g .l:has(b:not(.w,.x)) span{display:none}.g .l:has([data-w]) [data-del]:not([data-ok]){display:none}.g [data-w]{min-height:28px;padding:0 8px;font-size:13px}.ih>img{height:100%;min-height:130px}}
</style>
</head>
<body data-v="inicio">
<main>
<header>
  <span class="marca"><svg viewBox="8 6 88 88" aria-hidden="true"><path fill="#5FE3B5" d="M12 8H46C57 8 66.5 10.8 74 15.8L59.5 32.8C55.8 30.4 51.2 29 46 29H33V63.8L12 88.4Z"/><path fill="#FFD05B" d="M81.5 22C88.2 29.2 92 38.9 92 50C92 74 74 92 46 92H16.5L34.4 71H46C60.5 71 70 62.5 70 50C70 45.6 68.8 41.7 66.7 38.5Z"/></svg>Draftor</span>
  <div class="tabs" role="tablist">
    <button role="tab" data-v="inicio" aria-selected="true"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 6h9M7 12h12M5 18h8"/></svg>Inicio</button>
    <button role="tab" data-v="draft" aria-selected="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 4l12 12M4 4v4M4 4h4M20 4L8 16M20 4v4M20 4h-4M5 14l5 5M19 14l-5 5M4 20l3-3M20 20l-3-3"/></svg>Draft</button>
    <button role="tab" data-v="avisos" aria-selected="false"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="13" r="8"/><path d="M12 9v4l3 2M9 2h6"/></svg>Partida</button>
    <button role="tab" data-v="historial" aria-selected="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20V4M4 20h16M8 16l4-5 3 3 5-7"/></svg>Progreso</button>
    <button role="tab" data-v="items" aria-selected="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3l8 3v6c0 5-4 8-8 9-4-1-8-4-8-9V6zM12 8v7M9 11h6"/></svg>Héroes</button>
  </div>
  <button id="buscar" class="solo-app"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6"/><path d="M16 16l5 5"/></svg>Buscar héroe<kbd>Ctrl K</kbd></button>
  <button id="gsi" class="pill" title="Ver la conexión">Dota: sin conectar</button>
  <button id="cfg" aria-pressed="false" title="Ajustes (tecla 0)"><svg class="solo-app" viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h9M17 7h3M4 17h3M11 17h9"/><circle cx="15" cy="7" r="2"/><circle cx="9" cy="17" r="2"/></svg>Ajustes</button>
</header>
<button id="muda" hidden>La voz está en silencio. Toca aquí para que pueda sonar.</button>
<div class="cab"><h1 id="titulo">Draftor</h1><div class="estado"><span id="st" aria-live="polite">Cargando héroes…</span></div></div>

<div id="vInicio">
  <section class="ahora1" id="inS"></section>
  <div class="dosi">
    <section class="ph">
      <div class="fila"><h2>Tu próxima partida</h2><div class="ctl"><select id="inH" aria-label="Héroe"></select><select id="inP" aria-label="Posición"></select></div></div>
      <h3>Banea a uno de estos</h3><div id="inB"></div>
      <h3>Primeras compras</h3><div id="inC"></div>
    </section>
    <section class="ph"><div class="fila"><h2>Cómo vienes</h2><button class="lnk" data-ir="historial">Ver mi progreso</button></div><div id="yoN"></div><div id="inR"></div></section>
  </div>
</div>
<div id="vAjustes" hidden>
  <div class="aj">
    <nav class="ajn" aria-label="Secciones de Ajustes"><button data-sec="ajVoz">Avisos por voz</button><button data-sec="ajOv">Overlay</button><button data-sec="ajCu">Cuenta y medalla</button><button data-sec="ajHe">Mis héroes</button><button data-sec="ajIm">Imágenes y datos</button></nav>
    <div>
      <section id="ajVoz"><h2>Avisos por voz</h2>
        <div class="vol"><button class="sw" id="ajV" role="switch" aria-checked="false" aria-label="Avisos por voz"></button><label for="avV">Volumen</label><input id="avV" type="range" min="10" max="100" step="5"><button id="avP">Probar voz</button></div>
        <div class="vol" id="avZl" hidden><label for="avZ">Voz</label><select id="avZ"></select></div>
        <div class="note" id="avZn" hidden>Este navegador solo tiene voces robóticas o básicas. Para una voz natural, abre esta página en Microsoft Edge.</div>
        <h3>Cuánto quieres que te hable</h3>
        <div class="tres" id="avPre" role="group" aria-label="Cuánto quieres que te hable"></div>
        <details id="avD"><summary>Elegir uno por uno</summary><div id="avO"></div>
          <div class="note">Tiempos del parche 7.42. Dota no avisa si es Turbo: ahí el Tormentor, Roshan, el Aegis (4 minutos) y los neutrales van más rápido.</div></details>
        <div class="note">Deja Draftor abierto mientras juegas. Puede quedar detrás de Dota, pero no minimizado.</div>
      </section>
      <section id="ajOv"><h2>Overlay</h2>
        <p>Un recuadro pequeño encima de Dota con lo próximo del mapa, tu recompra y qué comprar. Solo en Windows, con Dota en ventana sin bordes.</p>
        <div class="ctl"><button class="pri" data-ovp>Ver un ejemplo en la pantalla</button></div>
        <dl class="tec"><dt>Ctrl+Alt+O</dt><dd>Ocultar o mostrar todo</dd><dt>Ctrl+Alt+I</dt><dd>Ocultar o mostrar qué comprar</dd><dt>Ctrl+Alt+P</dt><dd>Moverla con el ratón y cambiar el tamaño con la rueda; otra vez para fijarla</dd><dt>Ctrl+Alt+R</dt><dd>Avisar que murió Roshan</dd></dl>
        <div class="op"><label><input type="checkbox" id="avF"><span>Flecha sobre el poder que toca subir<small>Encendida, mira la barra de poderes mientras tengas un punto sin gastar. Apagada, no mira la pantalla.</small></span></label></div>
      </section>
      <section id="ajCu"><h2>Cuenta y medalla</h2>
        <div class="dosc"><label>ID de cuenta de Dota<input id="acc" class="campo" inputmode="numeric" placeholder="ID de cuenta"></label>
        <label>Medalla para comparar<select id="br">
          <option value="1">Herald</option><option value="2">Guardian</option><option value="3">Crusader</option><option value="4">Archon</option><option value="5">Legend</option><option value="6">Ancient</option><option value="7">Divine</option><option value="8">Immortal</option>
        </select></label></div>
        <div id="me" class="note"></div>
      </section>
      <section id="ajHe"><h2>Mis héroes</h2>
        <p>Con tu pool, Draftor te dice a quién banear y puede sugerirte solo héroes que juegas.</p>
        <div id="ajP" class="pila"></div><div class="ctl"><button data-dpool>Elegir mis héroes</button></div>
      </section>
      <section id="ajIm"><h2>Imágenes y datos</h2>
        <div class="op"><label><input type="checkbox" id="arte"><span>Mostrar las imágenes de Dota<small>Apagado, los héroes, items y habilidades salen con sus iniciales.</small></span></label></div>
        <div class="ctl" style="margin-top:10px"><button id="refresh" title="Ignora lo guardado y vuelve a descargar">Actualizar datos</button><span class="note" id="ajD" style="margin:0"></span></div>
        <div id="how" class="note"></div>
      </section>
    </div>
  </div>
</div>
<div id="vEstado" hidden>
  <div class="senal"><h2 id="esR"></h2><p id="esD"></p><div class="ctl"><button id="esV">Probar voz</button><button data-ovp>Probar overlay</button><button id="esO">Revisar otra vez</button></div></div>
  <section class="ph" id="gsiHelp"><h3>Para dejarlo listo</h3>
  <ol>
    <li>Descarga <a id="cfgLink" href="gamestate_integration_draft.cfg" download>gamestate_integration_draft.cfg</a>.</li>
    <li>Cópialo en <code>Steam\steamapps\common\dota 2 beta\game\dota\cfg\gamestate_integration\</code> (crea la carpeta si no existe).</li>
    <li>En Steam: clic derecho en Dota 2 → Propiedades → Opciones de lanzamiento → agrega <code>-gamestateintegration</code>.</li>
    <li>Reinicia Dota. Cuando entres a una partida, arriba debe decir <b>Dota: conectado</b>.</li>
  </ol>
  <div class="note">Con eso la página borra el draft al empezar la selección, pone tu lado y agrega tu héroe. Valve no envía los héroes de los demás.</div>
  <h3>Overlay: lo importante encima del juego</h3>
  <div class="note">Descarga <a href="overlay.py" download>overlay.py</a> en la misma carpeta del lector: se abre con el mismo .bat. <b>Ctrl+Alt+I</b> oculta o muestra qué comprar, <b>Ctrl+Alt+O</b> lo oculta y <b>Ctrl+Alt+P</b> sirve para moverlo. Deja esta página abierta, porque es la que calcula las sugerencias.</div>
  <h3>Lector de pantalla: aliados, enemigos y bans</h3>
  <div class="note">En tu PC con Python 3, descarga en una misma carpeta <a href="lector.py" download>lector.py</a> e <a href="iniciar-lector.bat" download>iniciar-lector.bat</a>, y abre el .bat antes de jugar. Lee los retratos de la barra de arriba de Dota (en ventana sin bordes). Si no reconoce a alguien, casi siempre es por una skin que cambia el retrato: escríbelo a mano. Lo que corrijas a mano se respeta.</div>
</section>
  <h2 class="sec">Qué está funcionando</h2>
  <ul id="esL"></ul>
</div>
<div id="vDraft" hidden>
  <div class="fila dbar"><div class="seg" id="dSeg" role="group" aria-label="Qué toca ahora"><button data-dv="ban">Banear</button><button data-dv="pick">Elegir</button></div><div class="bans" id="bS"></div>
    <div class="ctl"><select id="side" aria-label="Tu lado"><option value="0">Lado: no sé</option><option value="1">Radiant</option><option value="-1">Dire</option></select><button id="reset">Nuevo draft</button></div></div>
  <div class="teams">
    <div class="team" style="--c:var(--mio)"><h2 id="aT">Tu equipo</h2><div class="slots" id="aS"></div></div>
    <div class="medio"><div class="est"><span id="pct" title="Tu equipo">50%</span><span id="pctR" title="Rivales">50%</span></div><div class="prob" aria-hidden="true"><i id="pb"></i></div><div id="pnote"></div><div id="pfase"></div></div>
    <div class="team" style="--c:var(--suyo)"><h2 id="eT">Enemigos</h2><div class="slots" id="eS"></div></div>
  </div>
  <div id="bans"></div>
  <div class="fila filtros">
    <div class="chips"><span id="posc" class="chips" role="group" aria-label="Tu posición en esta partida"></span><span id="roles" class="chips"></span></div>
  </div>
  <div id="sugTabla">
    <div id="sugVs" class="vsl"></div>
    <div id="sugC">
      <div class="panel"><h2 id="sugT">Mejores picks</h2>
        <ol id="sug"><li class="nada">Las sugerencias aparecen cuando cargan los datos.</li></ol>
        <div class="fila" style="margin-top:10px"><div id="warn"></div><button id="mas" aria-expanded="false">Ver más</button></div></div>
      <div class="panel det" id="pickDetail" hidden></div>
    </div>
  </div>
</div>
<div id="vAvisos" hidden>
  <div class="rel" id="avH"></div>
  <div class="jg">
    <div class="jb"><h2 class="solo-vivo">Lo próximo en el mapa</h2><div id="avG"></div><div class="nx" id="avN"></div></div>
    <div class="jb"><h2>Haz esto ahora</h2><div class="hoy"><div id="avK" aria-live="polite"></div><div id="avS"></div><div id="avI"></div></div><h2>Tu estado</h2><div id="avU" hidden></div><div id="avB"></div><div id="avRo" hidden><span id="roI"></span><div><b>Roshan</b><span id="roT"></span></div><button id="roD" hidden>Deshacer</button><button id="roM">Murió</button></div><div class="nx" id="avX"></div>
      <div class="fila"><span id="avT" style="flex:1 1 200px"></span><button id="avOn" aria-pressed="false">Activar avisos</button></div></div>
  </div>
  <section class="ph" id="avPl"><div class="fila"><h2 id="avPt"></h2><button class="lnk" data-ve="inicio">Cambiar héroe</button></div><div class="tira" id="inL"></div></section>
  <div id="avDer"><div id="avVs" class="vsl"></div><div id="avR"></div><div id="avL"></div>
  <button class="lnk" data-ajv style="margin-top:14px">Elegir qué avisar</button></div>
</div>
<div id="vHist" hidden></div>
<div id="vItems" hidden>
  <div id="iIzq">
  <div class="busca"><input id="hq" class="campo" type="search" placeholder="Buscar héroe: axe, cm, invo…" autocomplete="off" spellcheck="false" aria-label="Buscar héroe"><div class="quick" id="iQuick"></div></div>
  <div class="grid" id="hr" hidden></div>
  <div id="tiers" hidden></div></div>
  <div id="iDer"><div class="ih" id="iHead" hidden></div>
  <div id="iVs"></div>
  <div id="iBody"></div></div>
</div>
</main>
<dialog id="dSlot" aria-labelledby="dsT">
  <div class="dpc"><h2 id="dsT"></h2><div class="ctl"><button id="dsD" hidden>Quitar</button><button class="pri" id="dsX">Listo</button></div></div>
  <div class="ctl"><div class="seg" id="dsS" role="group" aria-label="Dónde va"><button data-k="a">Mi equipo</button><button data-k="e">Rivales</button><button data-k="b">Bans</button></div><input id="dsQ" class="campo" type="search" placeholder="Escribe: am, pa, cm, invo… y pulsa Enter" autocomplete="off" spellcheck="false" aria-label="Buscar héroe"></div>
  <div class="grid" id="dsG"></div>
</dialog>
<dialog id="dPool" aria-labelledby="dpT">
  <div class="dpc"><div><h2 id="dpT">Mis héroes</h2><div class="note" id="dpN" style="margin:0" aria-live="polite"></div></div><button class="pri" id="dpX">Listo</button></div>
  <div class="ctl"><input id="dpQ" class="campo" type="search" placeholder="Busca y pulsa Enter para marcarlo" autocomplete="off" spellcheck="false" aria-label="Buscar héroe"><button id="dpF">Marcar los que más juego</button><button id="dpB">Quitar todos</button></div>
  <div class="grid" id="dpG"></div>
</dialog>
<footer id="pie" class="solo-app"><span id="pieE"></span><span id="pieT"></span></footer>
<div id="menu" role="menu" hidden></div>
<div id="tostada" role="status" hidden><span></span><button hidden>Deshacer</button></div>

<script>
{
const API='https://api.opendota.com/api', CDN='https://cdn.cloudflare.steamstatic.com';
const S={get(k,d){try{const v=localStorage.getItem(k);return v?JSON.parse(v):d}catch(e){return d}},set(k,v){try{localStorage.setItem(k,JSON.stringify(v))}catch(e){}}};
const $=id=>document.getElementById(id);
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const ROLES={Carry:'Carry',Support:'Support',Initiator:'Iniciador',Disabler:'Disabler',Nuker:'Nuker',Durable:'Tanque',Escape:'Escape',Pusher:'Pusher'};
const KEY=['Carry','Support','Initiator','Disabler','Durable'];
const ALIAS={am:'anti-mage',aa:'ancient apparition',ab:'abaddon',alch:'alchemist',aw:'arc warden',axe:'axe',bb:'bristleback',bh:'bounty hunter',bm:'beastmaster',bs:'bloodseeker',bat:'batrider',brew:'brewmaster',bane:'bane',cent:'centaur warrunner',ck:'chaos knight',cm:'crystal maiden',clock:'clockwerk',clink:'clinkz',dawn:'dawnbreaker',dk:'dragon knight',dp:'death prophet',ds:'dark seer',dw:'dark willow',drow:'drow ranger',dazz:'dazzle',disr:'disruptor',ench:'enchantress',ember:'ember spirit',earth:'earth spirit',es:'earthshaker',et:'elder titan',enig:'enigma',fv:'faceless void',void:'faceless void',gyro:'gyrocopter',grim:'grimstroke',hood:'hoodwink',huskar:'huskar',invo:'invoker',io:'io',jakiro:'jakiro',jugg:'juggernaut',kotl:'keeper of the light',kunk:'kunkka',lc:'legion commander',ld:'lone druid',lesh:'leshrac',lich:'lich',ls:'lifestealer',lina:'lina',lion:'lion',luna:'luna',lyc:'lycan',mag:'magnus',mars:'mars',medu:'medusa',dusa:'medusa',meepo:'meepo',mk:'monkey king',mirana:'mirana',potm:'mirana',morph:'morphling',muerta:'muerta',naga:'naga siren',np:"nature's prophet",furion:"nature's prophet",nec:'necrophos',necro:'necrophos',ns:'night stalker',nyx:'nyx assassin',od:'outworld devourer',ogre:'ogre magi',omni:'omniknight',oracle:'oracle',pa:'phantom assassin',pl:'phantom lancer',pango:'pangolier',phx:'phoenix',primal:'primal beast',pb:'primal beast',pudge:'pudge',pugna:'pugna',qop:'queen of pain',razor:'razor',riki:'riki',rubick:'rubick',sb:'spirit breaker',bara:'spirit breaker',sd:'shadow demon',sf:'shadow fiend',sk:'sand king',ss:'shadow shaman',rhasta:'shadow shaman',sil:'silencer',sky:'skywrath mage',slardar:'slardar',slark:'slark',snap:'snapfire',sniper:'sniper',spec:'spectre',storm:'storm spirit',sven:'sven',ta:'templar assassin',tb:'terrorblade',techies:'techies',tide:'tidehunter',timber:'timbersaw',tinker:'tinker',tiny:'tiny',treant:'treant protector',troll:'troll warlord',tusk:'tusk',ug:'underlord',under:'underlord',undying:'undying',ursa:'ursa',vs:'vengeful spirit',venge:'vengeful spirit',veno:'venomancer',viper:'viper',visage:'visage',voids:'void spirit',wd:'witch doctor',wk:'wraith king',wl:'warlock',ww:'winter wyvern',wr:'windranger',weaver:'weaver',zeus:'zeus',marci:'marci',ring:'ring master',kez:'kez',chen:'chen',doom:'doom'};
const norm=t=>t.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'').replace(/[^a-z0-9 ]/g,'');
// Puntaje de coincidencia: abreviatura exacta > iniciales > empieza igual > alguna palabra empieza igual > contiene
function score(h,q){
  q=norm(q).trim();if(!q)return 1;
  const n=norm(h.localized_name),ini=n.split(' ').map(w=>w[0]).join('');
  const al=ALIAS[q.replace(/ /g,'')];
  if(al&&norm(al)===n)return 100;
  if(n===q)return 95;
  if(ini===q)return 80;
  if(n.startsWith(q))return 70;
  if(n.split(' ').some(w=>w.startsWith(q)))return 60;
  if(n.replace(/ /g,'').includes(q.replace(/ /g,'')))return 40;
  if(Object.entries(ALIAS).some(([k,v])=>k.startsWith(q)&&norm(v)===n))return 30;
  return 0;
}
function best(q,skipUsed){
  const used=new Set([...st.a,...st.e,...st.b]);
  let b=null,bs=0;
  for(const h of H){if(skipUsed&&used.has(h.id))continue;const s=score(h,q);if(s>bs){bs=s;b=h}}
  return b;
}

const APP=matchMedia('(min-width:900px) and (min-height:520px)'); // ventana de escritorio: paneles fijos, sin desplazar la página
let H=[],by={},mu={},st=S.get('draft',{a:[],e:[],b:[]}),hist=[],role=null,onlyPool=false,fresh=false;
let br=S.get('br','5'),pool=new Set(S.get('pool',[])),acc=S.get('acc',null),side=S.get('side','0'),M=null,oldModel=false,mine={};
let HG=[],hist2mine={},TH={},pop={},apodo='',cuentaOk=null;
let PO={},pos=S.get('pos','mis'),posAuto=false,posMano=false,libres=[],live=null;
let own=S.get('own',0),auto=S.get('auto',{}),ign=new Set(S.get('ign',[])),lastMatch=S.get('match','');
// own: tu héroe · auto: id→equipo puesto por el lector · ign: los que quitaste a mano y el lector no debe reponer
for(const k of ['heroStats','cItems','it2'])try{localStorage.removeItem(k)}catch(e){}
$('br').value=br;$('acc').value=acc||'';$('side').value=side;

const msg=t=>{$('st').textContent=t;$('st').classList.toggle('listo',H.length>0&&t===status())};
async function cached(key,url,ttl,slim){
  const c=S.get(key);
  if(!fresh&&c&&Date.now()-c.t<ttl)return c.d;
  try{
    const r=await fetch(url);
    if(r.status===429)throw new Error('OpenDota limitó las peticiones (429). Espera un minuto.');
    if(!r.ok)throw new Error('OpenDota respondió '+r.status);
    let d=await r.json();if(slim)d=slim(d);
    S.set(key,{t:Date.now(),d});return d;
  }catch(e){if(c)return c.d;throw e} // mejor datos de ayer que ninguno
}
const slimHeroes=l=>l.map(h=>{const o={};for(const k of ['id','name','localized_name','primary_attr','roles','img'])o[k]=h[k];for(let i=1;i<9;i++){o[i+'_pick']=h[i+'_pick'];o[i+'_win']=h[i+'_win']}return o});
const slimItems=d=>Object.fromEntries(Object.entries(d).map(([k,v])=>[k,{dname:v.dname,img:v.img,qual:v.qual,cost:v.cost,comp:v.components||undefined}]));
// Las imágenes de Dota son de Valve. Si se apagan en Ajustes, cada cosa lleva una ficha propia con sus iniciales
const arte=S.get('arte',true),TONOS=['#3E6E62','#7A5E2A','#5B4A86','#7D4350','#3F5F86','#6A6138'];
function ficha(n){
  n=String(n||'?').replace(/_/g,' ').trim();const p=n.split(/[\s-]+/),t=(p.length>1?p.map(w=>w[0]).join('').slice(0,3):n.slice(0,3)).toUpperCase().replace(/[<>&]/g,'');
  const c=TONOS[[...n].reduce((a,x)=>(a*31+x.charCodeAt(0))%997,7)%TONOS.length];
  return 'data:image/svg+xml,'+encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 72"><path fill="${c}" d="M0 0h128v72H0z"/><path fill="#1B1622" opacity=".28" d="M128 0v72H76L102 0z"/><text x="64" y="50" text-anchor="middle" font-family="Arial Narrow,Arial,sans-serif" font-weight="700" font-size="40" fill="#F5F0E6">${t}</text></svg>`);
}
const pic=(r,n)=>!arte?ficha(n):r?CDN+r:'';
const picD=(r,n)=>pic('/apps/dota2/images/dota_react/'+r+'.png',n||r.split('/').pop());
$('arte').checked=arte;$('arte').addEventListener('change',e=>{S.set('arte',e.target.checked);location.reload()});
const img=h=>h?arte?h.img?CDN+h.img:'':ficha(h.localized_name):'';
const wr=h=>{const p=h[br+'_pick'],w=h[br+'_win'];return p?w/p:.5};
const dec=x=>x.toFixed(1).replace('.',',');
const pct=x=>(x>=0?'+':'-')+dec(Math.abs(x*100));

async function loadMU(id){
  if(mu[id])return;
  const d=await cached('mu'+id,`${API}/heroes/${id}/matchups`,864e5);
  const m={};for(const r of d)m[r.hero_id]={g:r.games_played,w:r.wins};mu[id]=m;
}
async function ensure(){
  if(M)return;
  const ids=[...st.a,...st.e].filter(id=>!mu[id]);
  if(!ids.length)return;
  msg('Descargando matchups…');
  try{for(const id of ids)await loadMU(id);msg(status())}
  catch(e){msg('Error: '+e.message)}
  render();
}
const status=()=>`${H.length} héroes · rango ${$('br').selectedOptions[0].textContent} · ${M?'modelo entrenado':oldModel?'modelo viejo descartado (mezclaba eventos y Turbo): se usan winrates mientras se reentrena':'sin modelo todavía: se usan winrates de OpenDota'}`;

const sig=x=>1/(1+Math.exp(-x));
const hw=id=>M&&M.hero[id]||0;
function pw(x,y){if(!M||x===y)return 0;return x<y?(M.pair[x+'_'+y]||0):-(M.pair[y+'_'+x]||0)}
const aw=(x,y)=>M&&M.ally&&x!==y?M.ally[Math.min(x,y)+'_'+Math.max(x,y)]||0:0; // cuánto suman dos héroes en el mismo equipo
const juntos=t=>t.reduce((s,x,i)=>s+t.slice(i+1).reduce((r,y)=>r+aw(x,y),0),0);
function logit(a,e){let L=(+side)*(M?M.intercept:0);for(const x of a)L+=hw(x);for(const z of e)L-=hw(z);for(const x of a)for(const z of e)L+=pw(x,z);return L+juntos(a)-juntos(e)}
// Tu rendimiento con un héroe: con pocas partidas casi no pesa (cuenta como si sumaras 100 parejas)
// Si OpenDota ve tu perfil privado, sirve el historial propio
const myGames=()=>Object.keys(mine).length?mine:hist2mine;
function me(id){const r=myGames()[id];if(!r||!r.g)return 0;const p=(r.w+50)/(r.g+100);return Math.log(p/(1-p))}
async function loadMe(){
  mine={};apodo='';cuentaOk=null;$('me').textContent='';
  if(!acc){cuentaOk='sin';return render()}
  try{
    const [p,hs]=await Promise.all([cached('p'+acc,`${API}/players/${acc}`,216e5),cached('ph'+acc,`${API}/players/${acc}/heroes?date=365`,216e5)]);
    for(const r of hs)if(r.games)mine[+r.hero_id]={g:r.games,w:r.win};
    const n=p.profile&&p.profile.personaname;apodo=n||'';
    cuentaOk=Object.keys(mine).length?'ok':'privada';
    if(!n&&!hs.length){$('me').textContent='No hay datos de esa cuenta. Activa “Expose Public Match Data” en Dota 2 y espera a jugar unas partidas.';return render()}
    if(!Object.keys(mine).length)try{localStorage.removeItem('ph'+acc);localStorage.removeItem('p'+acc)}catch(e){} // perfil privado: se vuelve a mirar en la próxima visita
    const tot=Object.values(mine).reduce((s,r)=>s+r.g,0);
    $('me').textContent=`Jugando como ${n||acc}${p.rank_tier?' · medalla '+$('br').options[Math.min(8,Math.floor(p.rank_tier/10))-1].textContent:''} · ${tot} partidas en el último año con ${Object.keys(mine).length} héroes`;
    if(p.rank_tier&&S.get('br',null)===null){br=String(Math.min(8,Math.floor(p.rank_tier/10)));$('br').value=br;msg(status())}
  }catch(e){cuentaOk='error';$('me').textContent='No se pudieron leer tus partidas: '+e.message}
  render();
}
async function loadModel(){
  try{const r=await fetch('model.json',{cache:'no-cache'});if(r.ok){const m=await r.json();oldModel=m.v!==2;M=oldModel?null:m}}catch(e){M=null}
}

// Ventaja de c contra e, por encima de lo esperado según sus winrates base. Suaviza muestras pequeñas.
function adv(c,e){
  let g,w;
  if(mu[e]&&mu[e][c]){g=mu[e][c].g;w=g-mu[e][c].w}
  else if(mu[c]&&mu[c][e]){g=mu[c][e].g;w=mu[c][e].w}
  else return 0;
  const exp=Math.min(.7,Math.max(.3,.5+wr(by[c])-wr(by[e])));
  const k=40;
  return (w+k*exp)/(g+k)-exp;
}
function missing(team){
  const have=new Set(team.flatMap(id=>by[id].roles));
  return KEY.filter(r=>!have.has(r));
}
// Posiciones: 'mis' son offlane, support y hard support; las demás, un toque
const POS={mis:['Mis 3 posiciones',[3,4,5]],3:['Offlane',[3]],4:['Support',[4]],5:['Hard support',[5]],1:['Carry',[1]],2:['Mid',[2]],all:['Todas',null]};
const plays=(id,w=(POS[pos]||POS.mis)[1])=>{return !w||!PO[id]||PO[id].some(p=>w.includes(p))};
// Qué banear: héroes que salen seguido en tu rango y bajan más tu probabilidad con los héroes que juegas
function banList(){
  const g=myGames();
  let mios=(pool.size?[...pool]:Object.entries(g).filter(([,r])=>r.g>=3).map(([id])=>+id)).filter(id=>by[id]);
  const enPos=mios.filter(id=>plays(id));if(enPos.length>=3)mios=enPos;
  if(mios.length<3)return {l:[],n:mios.length};
  const used=new Set([...st.a,...st.e,...st.b]),tot=H.reduce((t,h)=>t+(h[br+'_pick']||0),0),riv={};
  for(const m of HG||[])if(m.win!==null)for(const id of m.team==='radiant'?m.dire:m.radiant){const x=riv[id]=riv[id]||{g:0,w:0};x.g++;x.w+=m.win}
  const lg=id=>{const p=Math.min(.7,Math.max(.3,wr(by[id])));return Math.log(p/(1-p))};
  const l=H.filter(h=>!used.has(h.id)&&!mios.includes(h.id)&&!pool.has(h.id)).map(h=>{
    const sale=tot?(h[br+'_pick']||0)/tot*10:0; // cuántas partidas de cada una lo tienen
    const baja=mios.reduce((t,p)=>t+(M?sig(hw(h.id)-pw(p,h.id)):sig(lg(h.id))),0)/mios.length-.5;
    return {h,sale,baja,v:sale*baja,r:riv[h.id]};
  }).filter(x=>x.baja>0).sort((x,y)=>y.v-x.v).slice(0,6);
  return {l,n:mios.length};
}
// Héroes que terminan de verse mal si falta su imagen: se esconde solo la imagen
const foto=(h,c='')=>`<img src="${esc(img(h))}" alt="" loading="lazy" ${c} onerror="this.style.visibility='hidden'">`;
const enCien=x=>x>=.095?`Sale en ${Math.round(x*10)} de cada 10 partidas`:'Sale en menos de 1 de cada 10';
let dVer='ban'; // antes del primer pick: mirar bans o picks
$('dSeg').addEventListener('click',e=>{const b=e.target.closest('button');if(b){dVer=b.dataset.dv;render()}});
function renderBans(){
  const box=$('bans'),libre=!st.a.length&&!st.e.length&&H.length>0,{l,n}=libre?banList():{l:[],n:0};
  $('dSeg').hidden=!libre;const ban=libre&&dVer==='ban';document.querySelectorAll('#dSeg button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.dv===dVer));
  document.body.classList.toggle('baneo',ban);
  if(!ban){box.innerHTML='';return}
  box.innerHTML=l.length?`<div class="its">${l.slice(0,5).map(x=>`<button class="it" data-id="${x.h.id}">${foto(x.h)}<span><b>${esc(x.h.localized_name)}</b><small>Te quita ${dec(x.baja*100)} puntos</small><small>${enCien(x.sale)}</small>${x.r&&x.r.g>=5?`<small>Le has ganado ${x.r.w} de ${x.r.g}</small>`:''}</span></button>`).join('')}</div><div class="note">Calculado para ${pool.size?'tu pool':'los héroes que más juegas'} (${n}). Tócalo cuando quede baneado.</div>`:`<div class="ph">Marca al menos 3 héroes en tu pool para saber qué te conviene banear. <button data-dpool>Elegir mis héroes</button></div>`;
}
// Aviso corto abajo; con «Deshacer» si lo que hiciste se puede deshacer
let tosT=0,tosF=null;
function tostada(t,f){const b=$('tostada');clearTimeout(tosT);tosF=f||null;b.firstElementChild.textContent=t;b.lastElementChild.hidden=!f;b.hidden=false;tosT=setTimeout(()=>{b.hidden=true},f?7000:4500)}
$('tostada').lastElementChild.addEventListener('click',()=>{$('tostada').hidden=true;if(tosF)tosF()});
const conDeshacer=t=>{const u=hist[hist.length-1];tostada(t,()=>{if(hist[hist.length-1]===u)undo()})}; // si ya pasó otra cosa, no se toca
// Escribe solo si cambió: así las imágenes no parpadean
const pinta=(el,h)=>{if(el._h!==h){el.innerHTML=h;el._h=h}};
function suggest(todos){
  if(st.a.length>=5)return [];
  const used=new Set([...st.a,...st.e,...st.b]),miss=st.a.length?missing(st.a):[],now=predict();
  // Mientras no tengas héroe, las sugerencias son para ti y cuenta tu historial; después son para tu equipo.
  const mio=st.a.includes(own)?()=>0:me;
  // con tu héroe elegido, lo que falta es de tus compañeros: sus posiciones, si el lector las leyó
  const mia=st.a.includes(own),falta=libres.length?libres:null;
  return H.filter(h=>!used.has(h.id)&&(mia?plays(h.id,falta):plays(h.id))&&(!role||h.roles.includes(role))&&(!onlyPool||pool.has(h.id))).map(h=>{
    const fill=h.roles.filter(r=>miss.includes(r)),a=[...st.a,h.id];
    let s,base,vs,con=[];
    if(M){
      base=sig(hw(h.id))-.5;vs=st.e.map(e=>({e,a:sig(pw(h.id,e))-.5}));con=st.a.map(e=>({e,a:sig(aw(h.id,e))-.5}));
      s=sig(logit(a,st.e)+me(own)*st.a.includes(own)+mio(h.id))-now;
    }else{
      base=wr(h)-.5;vs=st.e.map(e=>({e,a:adv(h.id,e)}));
      s=base+vs.reduce((t,x)=>t+x.a,0)/2+sig(mio(h.id))-.5;
    }
    return {h,s:s+fill.length*.004,base,vs,con,fill};
  }).sort((x,y)=>y.s-x.s).slice(0,todos?999:10);
}
function predict(A=st.a,E=st.e,mi=own){
  const yo=A.includes(mi)?me(mi):0; // tu historial solo cuenta para tu héroe, no para el de tus compañeros
  let L;
  if(M)L=logit(A,E);
  else{
    L=0;const lo=id=>{const p=Math.min(.7,Math.max(.3,wr(by[id])));return Math.log(p/(1-p))};
    for(const a of A)L+=lo(a);for(const e of E)L-=lo(e);
    for(const a of A)for(const e of E)L+=2*adv(a,e);
  }
  return Math.min(.95,Math.max(.05,sig(L+yo)));
}

function slot(id,side,i,tu){
  const h=by[id];
  if(!h)return `<button class="slot ${tu?'tu':'vacio'}" data-side="${side}" ${tu?'data-yo':''} aria-label="${tu?'Poner tu héroe':side==='a'?'Poner un aliado':'Poner un rival'}">${tu?'Tu pick':'+'}</button>`;
  return `<button class="slot ${h.id===own&&side==='a'?'own':''}" data-side="${side}" data-id="${h.id}" title="Cambiar o quitar a ${esc(h.localized_name)}">${foto(h)}<span>${esc(h.localized_name)}</span></button>`;
}
function render(){
  S.set('draft',st);S.set('own',own);S.set('auto',auto);S.set('ign',[...ign]);
  const yaElegi=st.a.includes(own),lado=side==='1'?'Radiant':side==='-1'?'Dire':'',otro=side==='1'?'Dire':side==='-1'?'Radiant':'';
  pinta($('aS'),[0,1,2,3,4].map(i=>slot(st.a[i],'a',i,!yaElegi&&i===st.a.length)).join(''));
  pinta($('eS'),[0,1,2,3,4].map(i=>slot(st.e[i],'e',i)).join(''));
  $('aT').textContent=`${lado?lado+', tu equipo':'Tu equipo'} · ${st.a.length} de 5`;$('eT').textContent=`${otro?otro+', rivales':'Rivales'} · ${st.e.length} de 5`;
  pinta($('bS'),'<span>Bans</span>'+st.b.map(id=>`<button data-side="b" data-id="${id}" title="Quitar el ban de ${esc(by[id].localized_name)}" aria-label="Quitar el ban de ${esc(by[id].localized_name)}">${foto(by[id])}</button>`).join('')+'<button data-side="b" title="Agregar un ban" aria-label="Agregar un ban">+</button>');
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
  $('roles').hidden=st.a.length>=5;
  $('sugT').textContent=st.a.length>=5?'Qué comprar contra ellos':st.a.includes(own)?'Para tu equipo':'Mejores picks';
  $('sugC').hidden=st.a.length>=5;
  renderVs();
  $('posc').hidden=st.a.length>=5||st.a.includes(own);
  $('posc').innerHTML=Object.entries(POS).sort((a,b)=>'mis345 1 2all'.indexOf(a[0])-'mis345 1 2all'.indexOf(b[0])).map(([k,v])=>`<button data-p="${k}" aria-pressed="${String(pos)===k}">${v[0]}</button>`).join('');
  renderBans();
  $('roles').innerHTML=`<select id="rolsel" aria-label="Tipo de héroe"><option value="">Cualquier tipo</option>${Object.entries(ROLES).map(([k,v])=>`<option value="${k}" ${role===k?'selected':''}>${v}</option>`).join('')}</select>`+
    `<button data-pool aria-pressed="${onlyPool}">★ Solo mis héroes</button>`+
    '';

  const todos=H.length?suggest(true):[],sg=todos.slice(0,APP.matches?40:10),mg=myGames(),mira=todos.some(x=>x.h.id===insp)?insp:sg.length?sg[0].h.id:0;
  pinta($('sug'),sg.length?sg.map(x=>{
    const r=mg[x.h.id];
    return `<li data-id="${x.h.id}" tabindex="0" ${x.h.id===mira?'aria-current="true"':''}>${foto(x.h)}<div><b>${esc(x.h.localized_name)}${pool.has(x.h.id)?' <span class="estrella" title="En tu pool">★</span>':''}</b><small>${r?`Ganaste ${r.w} de ${r.g}`:Object.keys(mg).length?'No lo juegas':''}</small></div><span class="sc ${x.s<0?'n':''}">${pct(x.s)}</span></li>`;
  }).join(''):st.a.length>=5?'':`<li class="nada">${onlyPool&&!pool.size?'Tu pool está vacío. <button data-dpool>Elegir mis héroes</button>':'Ningún héroe cumple estos filtros. Prueba con otra posición o quita “Solo mis héroes”.'}</li>`);
  $('mas').hidden=sg.length<6||APP.matches;
  detalle(todos);
  const gana=lado?`Probabilidad de que gane ${lado}`:'Probabilidad de ganar';
  $('pnote').textContent=!n?'Se mueve cuando salgan héroes':sg.length?`${Math.round(conEl(sg[0].h.id)*100)}% ${yaElegi?'con':'si eliges'} ${sg[0].h.localized_name}`:gana;
  titular();
  if(view==='inicio')renderInicio();
}
function celda(h,us){return `<button class="h ${us?'used':''} ${pool.has(h.id)?'star':''}" data-id="${h.id}" title="${esc(h.localized_name)}">${img(h)?`<img src="${esc(img(h))}" alt="" loading="lazy" onerror="this.style.visibility='hidden'">`:`<span class="noimg">${esc(h.localized_name.slice(0,2))}</span>`}<span>${esc(h.localized_name)}</span></button>`}

// Lo que cambia tu estimación si entra ese héroe: el mismo cálculo de arriba, sin el extra por roles
const conEl=id=>predict([...st.a,id],st.e,st.a.includes(own)?own:id);
// --- Detalle del héroe que estás mirando. Mirarlo no cambia el draft ---
let insp=0,porqueAb=APP.matches;
$('pickDetail').addEventListener('toggle',e=>{porqueAb=e.target.open},true);
const puestos=id=>(PO[id]||[]).map(p=>POS[p][0]).join(' o ');
const fichita=(id,v)=>`<div class="mini">${foto(by[id])}<span>${esc(by[id].localized_name)}</span><b class="${v>=0?'w':'x'}">${pct(v)}</b></div>`;
function detalle(todos){
  const box=$('pickDetail');box.hidden=!todos.length;if(!todos.length){pinta(box,'');return}
  const x=todos.find(t=>t.h.id===insp)||todos[0],h=x.h,mg=myGames(),r=mg[h.id],yo=st.a.includes(own),tot=l=>l.reduce((t,v)=>t+v.a,0);
  const fac=[['Fuerza en tu rango',x.base],...(x.vs.length?[['Contra ellos',tot(x.vs)]]:[]),...(x.con.length&&M&&M.ally&&Object.keys(M.ally).length?[['Con tu equipo',tot(x.con)]]:[])],mx=Math.max(.05,...fac.map(f=>Math.abs(f[1])));
  const ord=l=>[...l].sort((a,b)=>b.a-a.a),bien=ord(x.vs).filter(v=>v.a>.003).slice(0,2),mal=ord(x.vs).reverse().filter(v=>v.a<-.003).slice(0,2),con=ord(x.con).filter(v=>v.a>.003).slice(0,2);
  const conf=yo?null:todos.find(t=>t!==x&&(pool.has(t.h.id)||(mg[t.h.id]||{g:0}).g>=5)),grupo=(t,l)=>l.length?`<div><h4>${t}</h4>${l.map(v=>fichita(v.e,v.a)).join('')}</div>`:'';
  pinta(box,`<div class="dtop"><div class="cara"><img src="${esc(img(h))}" alt="${esc(h.localized_name)}" onerror="this.style.visibility='hidden'"></div>
    <div><div class="dcab"><div><h3>${esc(h.localized_name)}</h3><span>${[puestos(h.id),r?`ganaste ${r.w} de ${r.g}`:Object.keys(mg).length?'no lo juegas':''].filter(Boolean).join(', ')}</span></div><div class="pts"><b class="${x.s<0?'x':''}">${pct(x.s)}</b><small>puntaje</small></div></div>
    <p id="porque">${esc(porque(x))}</p></div></div>
    <div class="dcu"><div class="acc"><button class="pri" data-mas="${h.id}">${yo?'Poner en mi equipo':`Elegir a ${esc(h.localized_name)}`}</button>${conf?`<button data-ver="${conf.h.id}"><span class="estrella">★</span> De los tuyos: ${esc(conf.h.localized_name)} ${pct(conf.s)}</button>`:''}</div>
    <details ${porqueAb?'open':''}><summary>Ver por qué</summary><div class="fx">${fac.map(([n,v])=>{const a=Math.min(50,Math.abs(v)/mx*50);return `<span>${n}</span><div class="div"><i style="--b:var(--${v>=0?'al':'en'});width:${a.toFixed(1)}%;left:${(v>=0?50:50-a).toFixed(1)}%"></i></div><b class="${v>=0?'w':'x'}">${pct(v)}</b>`}).join('')}</div>
    <div class="cx">${grupo('Fuerte contra',bien)}${grupo('Cuidado con',mal)}${grupo('Combina con',con)}</div>
    ${M?`<p style="margin:14px 0 0">Tu estimación pasaría de ${Math.round(predict()*100)}% a <b>${Math.round(conEl(h.id)*100)}%</b>.</p>`:''}
    <div class="note">El puntaje ordena la lista: junta esto, tu historial y los roles que faltan.</div></details></div>`);
}
function mira(id){insp=id;render();if(matchMedia('(max-width:760px)').matches)$('pickDetail').scrollIntoView({block:'start',behavior:'smooth'})}
$('pickDetail').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if(b.dataset.ver)return mira(+b.dataset.ver);const id=+b.dataset.mas;if(!st.a.includes(own))own=id;insp=0;add(id,'a')});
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
  hist.push({op:'add',id});ign.delete(id);st[k].push(id);
  render();ensure();
  conDeshacer(by[id].localized_name+{a:', a tu equipo',e:', a los rivales',b:', baneado'}[k]);
}
function remove(k,id){hist.push({op:'rm',id,k,own:own===id});drop(id);ign.add(id);if(own===id)own=0;render();conDeshacer(`Quitaste a ${by[id].localized_name}`)}
function undo(){
  const h=hist.pop();if(!h)return;
  if(h.op==='add'){drop(h.id);ign.add(h.id);if(own===h.id)own=0}
  else if(h.op==='rm'){ign.delete(h.id);if(![...st.a,...st.e,...st.b].includes(h.id)&&(h.k==='b'||st[h.k].length<5)){st[h.k].push(h.id);if(h.own)own=h.id}}
  else{st=h.st;own=h.own;auto=h.auto;ign.clear()}
  render();ensure();
}

// --- Poner, cambiar o quitar un héroe: se toca la casilla ---
let sl={k:'e',id:0,yo:false};
function abreSlot(k,id=0,yo=false){sl={k,id,yo};$('dsQ').value='';dibujaSlot();if(!$('dSlot').open)$('dSlot').showModal();$('dsG').scrollTop=0;$('dsQ').focus()}
function dibujaSlot(){
  const q=$('dsQ').value.trim(),{k,id,yo}=sl,usados=new Set([...st.a,...st.e,...st.b]);
  $('dsT').textContent=id?`Cambiar a ${by[id].localized_name}`:yo?'¿Qué héroe eliges tú?':k==='b'?`Bans: ${st.b.length}`:`${k==='a'?'Mi equipo':'Rivales'}: ${st[k].length} de 5`;
  $('dsD').hidden=!id;$('dsS').hidden=!!id||yo;
  document.querySelectorAll('#dsS button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.k===k));
  const l=q?H.filter(h=>score(h,q)>0).sort((a,b)=>score(b,q)-score(a,q)):H;
  $('dsG').innerHTML=l.map(h=>{const aqui=!id&&!yo&&st[k].includes(h.id);return celda(h,usados.has(h.id)).replace('<button class="h',`<button ${usados.has(h.id)&&!aqui?'disabled':''} class="h ${aqui?'aqui':''}`)}).join('')||'<div class="note">Ningún héroe con ese nombre.</div>';
}
function ponSlot(n){
  const {k,id,yo}=sl;
  if(id){ // cambio: queda en la misma casilla
    hist.push({op:'reset',st:{a:[...st.a],e:[...st.e],b:[...st.b]},own,auto:{...auto}});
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
function titular(){
  const n=st.a.length+st.e.length,yo=by[own],g=HG&&HG[0],puesto=POS[pos]&&POS[pos][1]&&POS[pos][1].length===1?', '+POS[pos][0].toLowerCase():'';
  $('titulo').textContent=view==='inicio'?'Inicio':view==='estado'?'Conexión':view==='ajustes'?'Ajustes':view==='items'?(ih?'Héroes':'Héroes más fuertes'):view==='historial'?(g&&g.win!==null&&by[g.own]&&Date.now()/1000-g.t<14400?`${g.win?'Ganaron':'Perdieron'} con ${by[g.own].localized_name}`:'Tu progreso')
    :view==='avisos'?(reloj?reloj.p?'En pausa':'En partida':'Partida'):!H.length?'Draftor':document.body.classList.contains('baneo')?'Banea a uno de estos':st.a.length>=5&&st.e.length>=5?'Draft completo':st.a.includes(own)?`Ya tienes a ${yo.localized_name}`:'Te toca elegir'+puesto;
}
document.querySelector('#vDraft').addEventListener('click',e=>{
  const b=e.target.closest('button[data-side]');if(!b)return;
  const {side,id}=b.dataset;
  if(side==='b'&&id)remove('b',+id);else abreSlot(side,+id||0,'yo' in b.dataset);
});
$('sug').addEventListener('keydown',e=>{if(e.key==='Enter'&&e.target.matches('li[data-id]'))e.target.click()});
$('mas').addEventListener('click',()=>{const t=$('sug').classList.toggle('todo');$('mas').textContent=t?'Ver menos':'Ver más';$('mas').setAttribute('aria-expanded',t)});
$('sug').addEventListener('click',e=>{const li=e.target.closest('li[data-id]');if(li)mira(+li.dataset.id)});
$('roles').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if('pool' in b.dataset){if(!pool.size&&!onlyPool)return abrePool();onlyPool=!onlyPool;render()}});
$('roles').addEventListener('change',e=>{role=e.target.value||null;render()});
$('posc').addEventListener('click',e=>{const b=e.target.closest('button');if(b){pos=b.dataset.p;posMano=true;posAuto=false;S.set('pos',pos);render()}});
$('bans').addEventListener('click',e=>{const b=e.target.closest('button[data-id]');if(b)add(+b.dataset.id,'b')});
$('br').addEventListener('change',e=>{br=e.target.value;S.set('br',br);msg(status());render();if(view==='items'&&!ih)verTiers()});
$('side').addEventListener('change',e=>{side=e.target.value;S.set('side',side);render()});
$('acc').addEventListener('change',e=>{acc=e.target.value.replace(/\D/g,'');S.set('acc',acc);loadMe()});
$('reset').addEventListener('click',()=>{hist.push({op:'reset',st,own,auto});clearDraft();render();conDeshacer('Draft borrado')});
let antesAj='inicio';
$('cfg').addEventListener('click',()=>{if(view==='ajustes')setView(antesAj);else{antesAj=view;scrollTo(0,0);setView('ajustes')}});
const secAj=(sec,x)=>{document.querySelectorAll('.ajn button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.sec===sec));document.querySelectorAll('.aj section').forEach(e=>e.classList.toggle('on',e.id===sec));if(!APP.matches)$(sec).scrollIntoView(x)};
function irAjustes(sec){if(view!=='ajustes')antesAj=view;setView('ajustes');secAj(sec,{block:'start'})}
document.querySelector('.ajn').addEventListener('click',e=>{const b=e.target.closest('button');if(b)secAj(b.dataset.sec,{block:'start',behavior:'smooth'})});
if(APP.matches)secAj('ajVoz');
$('gsi').addEventListener('click',()=>{scrollTo(0,0);setView('estado')});
// --- Mis héroes: se marcan aquí, desde cualquier pantalla ---
function dibujaPool(){
  const q=$('dpQ').value.trim(),mg=myGames(),g=h=>(mg[h.id]||{g:0}).g;
  $('dpN').textContent=pool.size?`${pool.size} ${pool.size===1?'elegido':'elegidos'}${pool.size<3?'. Con 3 o más sale a quién banear.':''}`:'Toca los que juegas. Con 3 o más sale a quién banear.';
  delete $('dpB').dataset.ok;$('dpB').textContent='Quitar todos';
  $('dpF').hidden=!Object.keys(mg).length;$('dpB').hidden=!pool.size;
  $('dpG').innerHTML=(q?H.filter(h=>score(h,q)>0).sort((a,b)=>score(b,q)-score(a,q)):[...H].sort((a,b)=>g(b)-g(a))).map(h=>celda(h).replace('<button ',`<button aria-pressed="${pool.has(h.id)}" `)).join('')||'<div class="note">Ningún héroe con ese nombre.</div>';
}
function abrePool(){$('dpQ').value='';dibujaPool();$('dPool').showModal();$('dpG').scrollTop=0;$('dpQ').focus()}
const guardaPool=()=>{S.set('pool',[...pool]);dibujaPool()};
document.addEventListener('click',e=>{const b=e.target.closest('[data-dpool],[data-ovp],[data-ajv]');if(!b)return;'dpool' in b.dataset?abrePool():'ovp' in b.dataset?pruebaOv():irAjustes('ajVoz')});
$('dpG').addEventListener('click',e=>{const b=e.target.closest('.h');if(!b)return;const id=+b.dataset.id,y=$('dpG').scrollTop;pool.has(id)?pool.delete(id):pool.add(id);guardaPool();$('dpG').scrollTop=y;const n=$('dpG').querySelector(`[data-id="${id}"]`);if(n)n.focus({preventScroll:true})});
$('dpQ').addEventListener('input',dibujaPool);
$('dpQ').addEventListener('keydown',e=>{if(e.key!=='Enter')return;e.preventDefault();const b=$('dpQ').value.trim()&&$('dpG').querySelector('.h');if(!b)return;const id=+b.dataset.id;pool.has(id)?pool.delete(id):pool.add(id);$('dpQ').value='';guardaPool()});
$('dpF').addEventListener('click',()=>{const l=Object.entries(myGames()).filter(([id,r])=>by[id]&&r.g>=3).sort((x,y)=>y[1].g-x[1].g).slice(0,20);if(!l.length){$('dpN').textContent='Todavía no tienes héroes con 3 partidas o más.';return}l.forEach(([id])=>pool.add(+id));guardaPool()});
$('dpB').addEventListener('click',()=>{const b=$('dpB');if(!b.dataset.ok){b.dataset.ok=1;b.textContent='¿Quitar todos? Toca otra vez';return}pool.clear();onlyPool=false;guardaPool()});
$('dpX').addEventListener('click',()=>$('dPool').close());
$('dPool').addEventListener('click',e=>{if(e.target===$('dPool'))$('dPool').close()});
$('dPool').addEventListener('close',()=>{render();if(view==='ajustes')renderAjustes()});
function renderAjustes(){
  $('ajP').innerHTML=[...pool].filter(id=>by[id]).map(id=>`<span>${esc(by[id].localized_name)}</span>`).join('')||'<span class="note" style="margin:0">Todavía no elegiste ninguno.</span>';
  $('ajD').textContent=(window.PROGRAMA?`Draftor ${PROGRAMA.version} · `:'')+(H.length?status():'');barraVoz();pintaPre();
}
// Muestra el overlay unos segundos, para saber dónde sale sin esperar una partida
async function pruebaOv(){
  const s=gsiUlt||{},P=window.PROGRAMA;
  if(P&&!P.overlay)return tostada('El overlay solo existe en Windows.');
  if(!s.overlay)return tostada(P?'El overlay todavía no arrancó. Espera unos segundos y prueba otra vez.':'Abre iniciar-lector.bat en tu PC y prueba otra vez.');
  try{if(!(await post('gsi/vista',{prueba:true})).ok)throw 0;tostada('Míralo en la pantalla: sale unos segundos.')}catch(e){tostada('No se pudo mostrar. Prueba otra vez.')}
}
$('refresh').addEventListener('click',async()=>{fresh=true;mu={};IT={};try{await init()}finally{fresh=false}});

let view='inicio',IT={},IID={},patch='',ih=null;
const PH=[['start_game_items','Inicio'],['early_game_items','Early (0–10 min)'],['mid_game_items','Mid (10–25 min)'],['late_game_items','Late (25+ min)']];
async function loadItemsMeta(){
  if(Object.keys(IT).length)return;
  const [items,ids,pat]=await Promise.all([cached('it3',`${API}/constants/items`,6048e5,slimItems),cached('cIds',`${API}/constants/item_ids`,6048e5),cached('cPatch',`${API}/constants/patch`,864e5)]);
  IT=items;IID=ids;const l=pat[pat.length-1];patch=l?l.name:'';
}
const loadTiempos=id=>cached('tm'+id,`${API}/scenarios/itemTimings?hero_id=${id}`,6048e5,l=>l.map(r=>[r.item,r.time,+r.games])).then(l=>{tiempos[id]=l}).catch(()=>{tiempos[id]=[]});
async function loadPop(id){
  const [d]=await Promise.all([cached('ip'+id,`${API}/heroes/${id}/itemPopularity`,864e5),
    loadTiempos(id)]);
  return pop[id]=d;
}
// --- Habilidades: el orden más común en tu rango (habilidades.json, lo arma habilidades.py en el servidor) ---
const NIVELES_H=[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,20];
let HAB={},nivel=null,nivelT=0;
// Con tu posición se usa el orden de core o de support; sin ella o con pocos datos, el de todos
function habDe(id,p=+pos){
  const d=HAB[id];if(!d)return null;
  const rol=p>=4?'support':p>=1?'core':'todos',x=d[rol]||d.todos||d.core||d.support;
  return x&&x.o.length?{...x,rol:d[rol]&&rol!=='todos'?rol:'',ab:d.ab,tal:d.tal}:null;
}
// Lo que ya subiste, según Dota: nivel de cada habilidad del orden y cuántos talentos. null = no se sabe
let habs=null,tals=null;
function subido(x){
  if(!habs)return null;
  const v=x.ab.map(([,img])=>{const k=(/abilities\/([a-z0-9_]+)\.png/.exec(img||'')||[])[1],h=habs.find(z=>z[0]===k);return h?[h[1],h[2]]:[0,false]});
  const lv=v.map(z=>z[0]),n=lv.reduce((a,b)=>a+b,0);
  return n||nivel<3?{lv,ult:v.map((z,i)=>z[1]||i===x.ab.length-1&&!habs.some(h=>h[2])),n,tal:tals||0}:null;
}
function falta(x,u,N){ // el primer punto del orden que te falta y que se puede subir en el nivel N
  const w=u.ult.findIndex(Boolean),k0=x.o.findIndex((a,k)=>a===w&&x.o.slice(0,k+1).filter(b=>b===w).length>u.lv[w]);
  if(k0>=0&&NIVELES_H[k0]<=N&&u.lv[w]<Math.floor(N/6))return k0; // la ulti atrasada va primero
  const c={};
  for(let k=0;k<x.o.length;k++){
    const a=x.o[k];c[a]=(c[a]||0)+1;
    if(a<0){if(c[a]>u.tal&&N>=[10,15,20,25][u.tal])return k;continue}
    if(c[a]>u.lv[a]&&(u.ult[a]?u.lv[a]<Math.floor(N/6):u.lv[a]<Math.min(4,Math.ceil(N/2))))return k;
  }
  return -1;
}
function toca(id){ // qué subir: lo que de verdad te falta o, si Dota no dice qué subiste, lo de tu nivel
  const x=habDe(id);if(!x||!nivel)return null;
  const nom=k=>x.o[k]===undefined?'':x.o[k]<0?'un talento':x.ab[x.o[k]][0],img=k=>x.o[k]<0?'':x.ab[x.o[k]][1],u=subido(x);
  if(u){
    const ya=u.n+u.tal<NIVELES_H.filter(n=>n<=nivel).length,N=ya?nivel:NIVELES_H.find(n=>n>nivel);if(!N)return null;
    const i=falta(x,u,N);if(i<0)return null;
    const c={},hechos=x.o.map(a=>(c[a]=(c[a]||0)+1)<=(a<0?u.tal:u.lv[a])),d={...u,lv:[...u.lv]};
    if(x.o[i]<0)d.tal++;else d.lv[x.o[i]]++;
    const j=falta(x,d,NIVELES_H.find(n=>n>N)||N);
    return {i,n:N,ya,nuevo:ya,nom:nom(i),sig:j<0?'':nom(j),img:img(i),hechos};
  }
  const i=NIVELES_H.findIndex(n=>n>=nivel);if(i<0||i>=x.o.length)return null;
  return {i,n:NIVELES_H[i],ya:NIVELES_H[i]===nivel,nuevo:NIVELES_H[i]===nivel&&Date.now()-nivelT<2e4,nom:nom(i),sig:nom(i+1),img:img(i)};
}
function habHtml(id,i=-1,hechos){
  const x=habDe(id);if(!x)return '';
  const max=[...new Set([...x.o].filter(a=>a>=0&&x.o.filter(b=>b===a).length>=4))].sort((a,b)=>x.o.lastIndexOf(a)-x.o.lastIndexOf(b)).map(a=>x.ab[a][0]);
  const pico=t=>`<img src="${esc(pic(t[1],t[0]))}" alt="${esc(t[0])}" loading="lazy" data-i="${esc(t[0].split(' ').map(w=>w[0]).join('').slice(0,2))}" onerror="const i=document.createElement('i');i.textContent=this.dataset.i;this.replaceWith(i)">`;
  return `<div class="hb">${x.o.map((a,k)=>`<span class="${k===i?'toca':(hechos?hechos[k]:k<i)?'hecho':''}" title="Nivel ${NIVELES_H[k]}: ${a<0?'talento':esc(x.ab[a][0])}">${a<0?'<i>T</i>':pico(x.ab[a])}${NIVELES_H[k]}</span>`).join('')}</div>
    ${max.length>1?`<div style="margin-top:10px">Al máximo: ${esc(max.join(', luego '))}.</div>`:''}
    <div class="tls">${x.tal.map((t,k)=>[t,[10,15,20,25][k]]).filter(([t])=>t.length===2).map(([t,n])=>{const [a,b]=[...t].sort((p,q)=>q[1]-p[1]);return `<div><strong>${n}</strong><span>${esc(a[0])}</span><span>${a[1]}%</span><span class="no">${esc(b[0])}</span><span class="no">${b[1]}%</span></div>`}).join('')}</div>
    <div class="note">Lo que más se sube con este héroe${x.rol?' de '+x.rol:''} en tu rango: ${num(x.n)} partidas. Es lo común, no siempre lo mejor.</div>`;
}
// --- Ruta de compra: los items grandes que más se compran con un héroe y en qué minuto (OpenDota, todas las medallas) ---
let tiempos={};
const CORTES=[240,450,600,720,900,1200,1500,1800]; // OpenDota agrupa así los segundos y no mira después del minuto 30
const SUELTOS=['blink','ghost','aghanims_shard'],INTERMEDIOS=['pers','soul_booster','sange','yasha','kaya'];
const BOTAS=['phase_boots','power_treads','arcane_boots','tranquil_boots','travel_boots','travel_boots_2','guardian_greaves','boots_of_bearing'];
function minuto(f,q){ // f: compras en cada tramo; en qué segundo cae la fracción q
  let r=f.reduce((a,b)=>a+b,0)*q;
  for(let i=0;i<f.length;i++){if(r<=f[i]&&f[i])return CORTES[i]+(CORTES[i+1]-CORTES[i])*r/f[i];r-=f[i]}
  return 1800;
}
function ruta(id){
  const m={};
  for(const [k,t,g] of tiempos[id]||[]){
    const it=IT[k],i=CORTES.indexOf(t)-1;
    if(i<0||!it||INTERMEDIOS.includes(k)||k.startsWith('recipe_')||(!(it.comp||[]).length&&!SUELTOS.includes(k)))continue;
    (m[k]=m[k]||[0,0,0,0,0,0,0])[i]+=g;
  }
  const l=Object.entries(m).map(([key,f])=>({key,it:IT[key],g:f.reduce((a,b)=>a+b,0),lo:minuto(f,.25),mid:minuto(f,.5),hi:minuto(f,.75)})).sort((a,b)=>b.g-a.g);
  const bota=l.find(x=>BOTAS.includes(x.key)),top=l.filter(x=>x.g>=25&&x.g>=l[0].g*.12&&(!BOTAS.includes(x.key)||x===bota)); // unas solas botas
  return top.slice(0,6).sort((a,b)=>a.mid-b.mid);
}
const cuando=x=>{const a=Math.round(x.lo/60),b=Math.round(x.hi/60);return b>=28?`desde el min ${a}`:a===b?`min ${a}`:`min ${a} a ${b}`};
const contiene=(k,parte)=>((IT[k]||{}).comp||[]).some(c=>c===parte||contiene(c,parte));
// Lo tienes si está en tu inventario, si ya lo convertiste en otro item o si llevas otras botas
const tiene=k=>!!live&&!!live.items&&live.items.some(i=>i===k||contiene(i,k)||(BOTAS.includes(k)&&BOTAS.includes(i)));
function rutaHtml(id,sig){
  const r=ruta(id);if(!r.length)return '';
  return `<div class="rt">${r.map(x=>{
    const ya=tiene(x.key),g=!ya&&live&&live.items&&x.key!=='aghanims_shard'?progress(x.key):null;
    return `<div class="${ya?'ya':sig===x.key?'sig':''}"><img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" loading="lazy" onerror="this.style.visibility='hidden'"><p><b>${esc(x.it.dname||x.key)}</b>Normal: ${cuando(x)}${ya?'<br><span class="w">Ya lo tienes</span>':g?`<br>${g.left?`Te faltan ${num(g.left)}`:'<span class="w">Te alcanza ya</span>'}`:''}</p></div>`}).join('')}</div>`;
}
async function loadThreats(){
  try{const r=await fetch('habilidades.json',{cache:'no-cache'});if(r.ok)HAB=(await r.json()).heroes||{}}catch(e){}
  try{const r=await fetch('posiciones.json',{cache:'no-cache'});if(r.ok)PO=await r.json()}catch(e){}
  try{const r=await fetch('amenazas.json',{cache:'no-cache'});if(r.ok)TH=await r.json()}catch(e){}}

// --- Qué comprar contra estos enemigos ---
// Amenazas: amenazas.json, revisadas con los datos del parche. Reglas: qué amenaza responde cada item y cuánto.
const NEED={ctrl:['su control',1],magia:['su daño mágico',.7],fis:['su daño físico',.7],cura:['su curación',1.1],eva:['su evasión',1.6],inv:['sus invisibles',1.7],ilu:['sus ilusiones e invocaciones',1.1],unit:['sus hechizos dirigidos',1],dis:['sus silencios y raíces',.8],pas:['sus pasivas',.9],esc:['sus escapes',.8]};
const RULES={
  black_king_bar:[{ctrl:1,dis:.6,magia:.5},'Los hechizos no te afectan mientras dura'],
  pipe:[{magia:1},'Escudo mágico para todo el equipo'],
  eternal_shroud:[{magia:.8},'Resistes más cuanto más daño mágico recibes'],
  mage_slayer:[{magia:.75},'Al que golpeas le baja el daño de hechizos'],
  glimmer_cape:[{magia:.7},'Salva a un aliado: invisibilidad y barrera mágica'],
  sphere:[{unit:1.2},'Bloquea un hechizo dirigido cada cierto tiempo'],
  lotus_orb:[{unit:1,dis:.6},'Devuelve hechizos dirigidos y disipa'],
  manta:[{dis:1.2},'Disipa silencios y raíces de ti mismo'],
  cyclone:[{dis:1.1},'Te disipa y te vuelve invulnerable un momento'],
  spirit_vessel:[{cura:1.1},'Recorta la curación del objetivo'],
  skadi:[{cura:.9},'Tus golpes recortan su curación y lo frenan'],
  monkey_king_bar:[{eva:1.3},'Tus golpes atraviesan la evasión'],
  silver_edge:[{pas:1.2},'Apaga las pasivas del que golpeas'],
  dust:[{inv:1.2},'Revela a los invisibles cerca de ti'],
  ward_sentry:[{inv:1.1},'Visión de invisibles en una zona'],
  gem:[{inv:.9},'Visión de invisibles permanente; se cae si mueres'],
  heavens_halberd:[{fis:1},'Desarma a su golpeador'],
  ghost:[{fis:.9},'Inmune a golpes unos segundos'],
  shivas_guard:[{fis:.9},'Armadura y les baja la velocidad de ataque'],
  crimson_guard:[{fis:.7,ilu:.9},'Bloquea parte de cada golpe a todo el equipo'],
  blade_mail:[{fis:.65,magia:.3},'Les devuelve el daño que te hacen'],
  mjollnir:[{ilu:1.1},'Rayos que saltan entre varias unidades'],
  radiance:[{ilu:1},'Quema a todo lo que esté cerca'],
  orchid:[{esc:1},'Los silencia antes de que escapen'],
  sheepstick:[{esc:1.1},'Los convierte en animal: no escapan'],
  rod_of_atos:[{esc:.9},'Los deja enraizados para que no escapen']};
const CHEAP=['dust','ward_sentry','gem'];
// Qué tan usual es el item en tu héroe (0 a 1), según OpenDota
function usual(hero,key){
  const d=pop[hero];if(!d)return null;
  let m=0;
  for(const k of ['early_game_items','mid_game_items','late_game_items']){
    const e=Object.entries(d[k]||{}).filter(([i])=>IID[i]&&IT[IID[i]]&&IT[IID[i]].qual!=='consumable'&&!IID[i].startsWith('recipe_'));
    const max=Math.max(1,...e.map(x=>x[1])),f=e.find(([i])=>IID[i]===key);
    if(f)m=Math.max(m,f[1]/max);
  }
  return m;
}
function counters(hero){
  const out=[];
  for(const [key,[cov,why]] of Object.entries(RULES)){
    const it=IT[key];if(!it)continue; // si un parche lo quita, deja de salir
    let sum=0;const by2={};
    for(const e of st.e)for(const [tag,w,ab] of TH[e]||[])if(cov[tag]){
      const v=w*cov[tag]*NEED[tag][1];sum+=v;const b=by2[tag]=by2[tag]||{v:0,l:[]};b.v+=v;b.l.push([w,`${ab} (${by[e].localized_name})`]);
    }
    if(sum<1.8)continue; // amenaza menor: no amerita cambiar la compra
    const u=CHEAP.includes(key)?null:usual(hero,key),fit=u===null?1:u>=.25?1.35:u>=.08?1.1:u>=.02?.75:.35;
    const [tag,b]=Object.entries(by2).sort((x,y)=>y[1].v-x[1].v)[0];
    out.push({key,it,why,tag,u,s:sum*fit,src:b.l.sort((x,y)=>y[0]-x[0]).slice(0,3).map(x=>x[1])});
  }
  const n={};
  return out.sort((a,b)=>b.s-a.s).filter(x=>(n[x.tag]=(n[x.tag]||0)+1)<=2);
}
// Oro que falta para un item, descontando las piezas que ya tienes (cada una se usa una sola vez)
function owned(key,bag){
  const i=bag.indexOf(key);if(i>=0){bag.splice(i,1);return IT[key]?IT[key].cost||0:0}
  const rc='recipe_'+key,r=bag.indexOf(rc);let base=0;
  if(r>=0&&IT[rc]){bag.splice(r,1);base=IT[rc].cost||0}
  return base+((IT[key]||{}).comp||[]).reduce((t,c)=>t+(IT[c]?owned(c,bag):0),0);
}
function progress(key){
  if(!live||!live.items)return null;
  if(!CHEAP.includes(key)&&live.items.includes(key))return {have:true};
  const cost=IT[key].cost||0,pieces=owned(key,[...live.items]);
  return {have:false,pieces,left:Math.max(0,cost-pieces-(live.gold||0))};
}
// Lo que ya pusiste en piezas, tu oro y lo que falta, a escala del costo del item
function bolsa(x){
  const g=progress(x.key),c=x.it.cost;if(!g||g.have||!c)return '';
  const o=Math.max(0,Math.min(live.gold||0,c-g.pieces)),p=v=>(v/c*100).toFixed(1);
  return `<div class="oro3" aria-hidden="true"><i style="width:${p(Math.min(c,g.pieces))}%"></i><i style="width:${p(o)}%"></i></div><div class="ley"><span style="--c:var(--neu)">Piezas ${num(g.pieces)}</span><span style="--c:var(--acc)">Oro ${num(o)}</span><span style="--c:var(--line)">Falta ${num(g.left)}</span></div>`;
}
const progText=(x,g=progress(x.key))=>!g?`${num(x.it.cost||0)} de oro`:g.have?'<b class="w">Ya lo tienes</b>':(g.left?`Te faltan <b>${num(g.left)}</b> de oro`:'<b class="w">Te alcanza ya</b>')+(g.pieces?` · tienes piezas por ${num(g.pieces)}`:'');
const deQuien=x=>{const n=[...new Set(x.src.map(t=>(String(t).match(/\(([^)]+)\)$/)||[])[1]).filter(Boolean))];return n.length?' Contra '+esc(junta(n))+'.':''};
function vsHtml(list){
  if(live&&live.items)list=[...list].sort((a,b)=>!!progress(a.key).have-!!progress(b.key).have); // lo comprado, al final
  return `<div class="its">${list.map(x=>`<div class="it ${(progress(x.key)||{}).have?'have':''}"><img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" onerror="this.style.visibility='hidden'"><div><b>${esc(x.it.dname||x.key)}</b><small>${progText(x)}</small><small title="${esc(x.src.join(', '))}"><em>${esc(x.why)}.</em>${deQuien(x)}</small></div></div>`).join('')}</div>`;
}
let vsBusy=0;
function renderVs(){
  const full=st.a.length>=5,hero=view==='items'?ih:own;
  $('iVs').innerHTML='';$('sugVs').innerHTML='';$('avVs').innerHTML='';
  const box=view==='items'?$('iVs'):view==='avisos'?$('avVs'):full?$('sugVs'):null;
  if(!box||!H.length)return;
  if(view==='avisos'&&own&&!pop[own]&&!st.e.length){loadItemsMeta().then(()=>loadPop(own)).then(()=>renderAv()).catch(()=>{pop[own]={}});return}
  if(view==='items'&&APP.matches&&!st.e.length)return;
  if(!st.e.length){if(full)box.innerHTML='<div class="note">Cuando haya enemigos, aquí verás qué comprar contra ellos.</div>';return}
  if(!Object.keys(IT).length||(hero&&!pop[hero])){ // faltan datos: se piden una vez y se vuelve a pintar
    if(vsBusy===(hero||-1))return;
    vsBusy=hero||-1;
    Promise.all([loadItemsMeta(),hero?loadPop(hero).catch(()=>{pop[hero]={}}):0]).then(()=>{vsBusy=0;renderVs()})
      .catch(e=>{box.innerHTML='<div class="note">No se pudieron cargar los items: '+esc(e.message)+'</div>'});
    return;
  }
  const l=counters(hero).slice(0,view==='items'?8:6),who=hero&&by[hero]?' con '+esc(by[hero].localized_name):'';
  const body=l.length?vsHtml(l):'<div class="note">Ninguna amenaza pide un item especial: sigue tu compra normal.</div>';
  box.innerHTML=view==='items'
    ?`<section class="ph vs"><h3>Contra estos enemigos${who}</h3><div class="vsl">${body}</div><div class="note">Son opciones, no una lista para comprar entera: elige según quién te esté matando.</div></section>`
    :(view!=='items'?'<h2 class="sec">Qué comprar contra ellos</h2>':'')+body;
}

// --- Historial: lo guarda el LXC; aquí se muestra y se completa ---
const post=(u,d)=>fetch(u,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(d)});
let savedDraft='';
function saveDraft(s){ // cada cambio del draft de la partida en curso, con el porcentaje que mostró la página
  if(!s.match_id||s.match_id!==lastMatch||!s.team||st.a.length+st.e.length===0)return;
  const [r,d]=s.team==='radiant'?[st.a,st.e]:[st.e,st.a];
  const b={match_id:s.match_id,team:s.team,own:own||0,pos:st.a.includes(own)&&+pos||0,radiant:r,dire:d,p:st.a.length===5&&st.e.length===5?predict():null},k=JSON.stringify(b);
  if(k===savedDraft)return;
  savedDraft=k;post('gsi/draft',b).then(r=>{if(!r.ok)savedDraft=''}).catch(()=>{savedDraft=''});
}
// Tus partidas del último año en OpenDota: una llamada, como mucho cada hora
const CAMPOS=['heroes','start_time','hero_id','kills','deaths','assists','gold_per_min','xp_per_min','last_hits','denies','hero_damage','tower_damage'];
async function traerOD(){
  const get=async u=>{const r=await fetch(`${API}/players/${acc}/${u}`);if(!r.ok)throw new Error('OpenDota '+r.status);return r.json()};
  const l=await get('matches?date=365&'+CAMPOS.map(c=>'project='+c).join('&'));
  if(!l.length||(l[0].start_time&&l[0].heroes&&l[0].hero_id))return l;
  // OpenDota no aceptó pedir varios campos juntos: se piden por partes y se unen
  const [base,he,rec]=[await get('matches?date=365'),await get('matches?date=365&project=heroes'),await get('recentMatches').catch(()=>[])];
  const x={};for(const p of [base,he,rec])for(const m of p)if(p!==rec||x[m.match_id])x[m.match_id]={...x[m.match_id],...m};
  return Object.values(x);
}
async function importOD(force){
  const k='impt'+acc;
  if(!acc||(!force&&Date.now()-S.get(k,0)<36e5))return false;
  try{
    const matches=(await traerOD()).filter(m=>m.start_time).map(m=>({...m,heroes:Object.fromEntries(Object.entries(m.heroes||{}).map(([i,p])=>[i,{hero_id:p&&p.hero_id}]))}));
    if(!matches.length)return false;
    if(!(await post('gsi/import',{matches})).ok)return false;
    S.set(k,Date.now());return true;
  }catch(e){return false}
}
async function loadHist(){
  try{const r=await fetch('gsi/history',{cache:'no-store'});if(!r.ok)throw 0;HG=await r.json()}catch(e){HG=null}
  hist2mine={};
  for(const g of HG||[])if(g.own&&g.win!==null){const m=hist2mine[g.own]=hist2mine[g.own]||{g:0,w:0};m.g++;m.w+=g.win}
  if((HG||[]).some(g=>(g.items||[]).length))await loadItemsMeta().catch(()=>{});
  if(view==='historial'&&H.length)renderHist();
  if(view==='inicio')renderInicio();
  // Si saliste antes de que Dota anunciara el ganador, se le pregunta a OpenDota
  const pend=(HG||[]).filter(g=>g.win===null&&Date.now()/1000-g.t>5400&&!S.get('sin'+g.id)).slice(0,3);
  let ch=false;
  for(const g of pend){
    try{
      const r=await fetch(`${API}/matches/${g.id}`);
      if(r.status===404){if(Date.now()/1000-g.t>172800)S.set('sin'+g.id,1);continue}
      if(!r.ok)break;
      const m=await r.json();
      if(typeof m.radiant_win==='boolean'){await post('gsi/result',{match_id:g.id,win:m.radiant_win===(g.team==='radiant')});ch=true}
    }catch(e){break}
  }
  if(ch)return loadHist();
}
// --- Nota de la partida: tu rendimiento frente a lo normal con ese héroe (OpenDota, por medalla y core/support) ---
// campo, nombre, dato de OpenDota, por minuto, [peso core, peso support], qué decir si quedó flojo
const MET=[
  ['deaths','Muertes','deaths_per_min',1,[3,3],'Antes de avanzar, cuenta cuántos rivales no ves en el mapa.'],
  ['assists','Asistencias','assists_per_min',1,[1,3],'Acércate a donde esté peleando tu equipo y lleva siempre un TP.'],
  ['kills','Kills','kills_per_min',1,[1,1],'Busca pelear cuando tus habilidades fuertes estén listas.'],
  ['gpm','Oro / min','gold_per_min',0,[3,1],'Entre pelea y pelea, limpia una oleada o un campamento.'],
  ['xpm','XP / min','xp_per_min',0,[2,2],'Quédate cerca de las oleadas y no dejes pasar la sabiduría cada 7 minutos.'],
  ['lh','Last hits','last_hits_per_min',1,[2,0],'Recoge las oleadas que nadie está tomando.'],
  ['hd','Daño a héroes','hero_damage_per_min',1,[2,2],'Entra a la pelea a tiempo de usar todas tus habilidades.'],
  ['td','Daño a torres','tower_damage',0,[1,0],'Después de ganar una pelea, pega a una torre.']];
function percentil(l,v){ // l: [percentil, valor] de menor a mayor
  let p0=0,v0=0;
  for(const {percentile:p,value:x} of l){
    if(v<x)return p0+(p-p0)*(v-v0)/(x-v0||1);
    if(v===x){const u=l.filter(r=>r.value===x);return (u[0].percentile+u[u.length-1].percentile)/2}
    p0=p;v0=x;
  }
  return .99;
}
// Tu rol: lo que marcaste, la posición que leyó el lector o, si no, tus last hits. El héroe solo desempata
function rolPor(g){
  const mano=S.get('rol'+g.id,null);if(mano)return [mano,'mano'];
  if(g.pos)return [g.pos<4?'core':'support','pos'];
  const ps=PO[g.own]||[],l=g.dur&&g.lh!==null&&g.lh!==undefined?g.lh/(g.dur/60):null;
  if(l!==null&&l>3.2)return ['core','lh'];
  if(l!==null&&l<2.2&&!(ps.length&&ps.every(p=>p<3)))return ['support','lh'];
  return [ps.length?ps.every(p=>p>3)?'support':ps.every(p=>p<4)?'core':'':'','heroe'];
}
const rolDe=g=>rolPor(g)[0];
const conNota=g=>g.own&&g.win!==null&&g.mode!==23&&g.dur>=900&&g.gpm!==null&&g.gpm!==undefined&&g.deaths!==null;
async function nota(g){
  const rol=rolDe(g),u=`${API}/benchmarks?hero_id=${g.own}&bracket=${br}`+(rol?'&role='+rol:'');
  const d=(await cached(`bm${g.own}_${br}_${rol}`,u,2592e5)).result||{},min=g.dur/60,m=[];
  for(const [k,name,key,per,w,tip] of MET){
    const l=(d[key]||[]).filter(x=>typeof x.value==='number'),v=g[k];
    if(v===null||v===undefined||l.length<8)continue;
    const p=percentil(l,per?v/min:v),n=l.find(x=>x.percentile===.5);
    m.push({k,name,v,tip,w:rol?w[rol==='support'?1:0]:['gpm','lh','td'].includes(k)?0:1, // sin saber el rol, el oro no se compara
      p:k==='deaths'?1-p:p,n:Math.round((n?n.value:0)*(per?min:1))});
  }
  const c=m.filter(x=>x.w),t=c.reduce((s,x)=>s+x.w,0);
  if(c.length<4)return null;
  return {rol,m:c,n:Math.round(c.reduce((s,x)=>s+x.w*x.p,0)/t*100)};
}
const num=x=>x.toLocaleString('es',{useGrouping:'always'});
const frase=x=>({deaths:`Moriste ${num(x.v)} ${x.v===1?'vez':'veces'}; lo normal eran ${num(x.n)}.`}[x.k]||`${x.name}: ${num(x.v)}; lo normal eran ${num(x.n)}.`);
let notaId='';
const marcaG=()=>document.querySelectorAll('#lista .g').forEach(x=>{const y=x.dataset.m===String(notaId);y?x.setAttribute('aria-current','true'):x.removeAttribute('aria-current')});
async function verNota(g){
  const box=$('notaBox');if(!box||!g)return;
  notaId=g.id;
  let r;try{r=await nota(g)}catch(e){r=undefined}
  if(notaId!==g.id||!$('notaBox'))return;
  const nom=(by[g.own]||{}).localized_name||'';
  marcaG();
  if(!r){$('notaBox').innerHTML=`<section class="ph"><h3>${esc(nom)}</h3><div class="note">${r===null?'OpenDota todavía no tiene suficientes partidas de este héroe en tu medalla para comparar.':'No se pudo pedir la comparación a OpenDota. Prueba en un minuto.'}</div></section>`;return}
  const o=[...r.m].sort((a,b)=>b.p-a.p),b=o[0],w=o[o.length-1],med=$('br').selectedOptions[0].textContent;
  const t=r.n>=65?'Muy por encima de lo normal':r.n>=55?'Mejor que lo normal':r.n>=45?'Una partida normal':r.n>=35?'Por debajo de lo normal':'Una partida difícil';
  $('notaBox').innerHTML=`${g.id===(HG[0]||{}).id&&/^(Ganaron|Perdieron)/.test($('titulo').textContent)?'':`<h2 style="margin-bottom:10px">${g.id===(HG.find(conNota)||{}).id?'Tu última partida':'Partida del '+new Date(g.t*1000).toLocaleDateString('es',{day:'numeric',month:'long'})} con ${esc(nom)}</h2>`}<div class="nota"><div class="oro">${foto(by[g.own]||{})}<div><span class="n" style="--v:${r.n};--b:${r.n>=45?'var(--al)':'var(--acc)'}">${r.n}<small>de 100</small></span><b>${t}</b>50 es lo normal para ${esc(nom)}${r.rol?' de '+r.rol:''} en ${esc(med)}.<br>${[g.win?'Ganaste':'Perdiste',g.kills!==null?`${g.kills}/${g.deaths}/${g.assists}`:'',g.dur?Math.round(g.dur/60)+' min':''].filter(Boolean).join(' · ')}</div></div>
    <div class="der">${APP.matches?`<div class="eq">${[g.radiant,g.dire].sort(a=>a.includes(g.own)?-1:1).map((t,i)=>`<span style="--c:var(--${i?'en':'al'})">${t.map(id=>picH(id,id===g.own?'yo':'')).join('')}</span>`).join('')}</div>`:''}<div class="mt">${r.m.map(x=>`<span>${x.name}</span><div class="bar"><i style="width:${Math.round(x.p*100)}%;--b:${x.p>=.45?'var(--al)':'var(--acc)'}"></i></div><span>${num(x.v)} <em>/ ${num(x.n)}</em></span>`).join('')}</div>
    ${b.p>=.55?`<p><span class="w">Lo mejor:</span> ${esc(frase(b))}</p>`:''}${w.p<.45?`<p><span style="color:var(--acc)">Para mejorar:</span> ${esc(frase(w))} ${esc(w.tip)}</p>`:'<p>Nada quedó por debajo de lo normal.</p>'}
    <div class="note">A la derecha: lo tuyo / lo normal en ese tiempo, ganes o pierdas.${g.hd===null?' El daño se suma cuando OpenDota procese la partida.':''}${g.mode===null?' Si fue Turbo, no la tengas en cuenta.':''}</div>
    <div style="margin-top:14px">${!r.rol?'No sé si fuiste core o support, así que no comparé tu oro. ¿Qué jugaste?':`Te comparé como ${r.rol}${{pos:', por tu posición en el draft',lh:', por tus last hits',heroe:', por lo usual en este héroe',mano:''}[rolPor(g)[1]]}. Si no fue así, cámbialo:`}</div>
    <div class="chips" style="margin-top:8px" data-rol="${esc(g.id)}">${['core','support'].map(x=>`<button data-r="${x}" aria-pressed="${r.rol===x}">Jugué de ${x}</button>`).join('')}</div></div></div>`;
}
// --- Tu progreso: la nota de tus partidas recientes, semana a semana, y lo que se repite ---
const PG=100; // partidas que mira
let prog=null,progK='',progN=0;
async function cadaNota(l,avisa){ // una consulta por héroe y rol, con pausa: OpenDota admite unas 60 por minuto
  const out=[],falla=new Set();let malas=0;
  for(let i=0;i<l.length&&malas<3;i++){
    const g=l[i],k=`bm${g.own}_${br}_${rolDe(g)}`,nueva=!S.get(k);
    if(falla.has(k))continue;
    try{const r=await nota(g);malas=0;if(r)out.push({g,...r})}catch(e){falla.add(k);malas++}
    if(nueva){avisa(i);await new Promise(r=>setTimeout(r,350))}
  }
  return {l:out,corto:malas>=3};
}
const media=l=>l.reduce((a,b)=>a+b,0)/l.length;
function lunes(t){const d=new Date(t*1000);d.setHours(0,0,0,0);d.setDate(d.getDate()-(d.getDay()+6)%7);return d.getTime()}
// Compara las 20 más recientes con las anteriores. Solo dice que cambió si la diferencia supera el ruido normal entre partidas
function tendencia(l){
  const a=l.slice(0,20).map(x=>x.n),b=l.slice(20,60).map(x=>x.n);
  if(a.length<15||b.length<15)return null;
  const v=x=>{const m=media(x);return x.reduce((t,y)=>t+(y-m)**2,0)/(x.length-1)/x.length},d=media(a)-media(b);
  return {a:media(a),b:media(b),n:b.length,d,claro:Math.abs(d)>2*Math.sqrt(v(a)+v(b))};
}
// Lo que se repite: cuántas veces quedaste por debajo (o por encima) de lo normal. Pide más de lo que daría la suerte
function repetido(l){
  const cu=(l,k)=>{const p=l.map(r=>r.m.find(m=>m.k===k)).filter(Boolean).map(m=>m.p);return {n:p.length,mal:p.filter(x=>x<.5).length}};
  const raro=(x,n,z)=>n&&(x-n/2)/Math.sqrt(n/4)>=z,mal=[],bien=[],ya=new Set();
  for(const [k,name,,,,tip] of MET){
    const c=cu(l,k);if(c.n<15)continue;
    if(raro(c.mal,c.n,2.5)){mal.push({k,name,tip,n:c.n,x:c.mal,s:(c.mal/c.n-.5)*Math.sqrt(c.n)});ya.add(k)}
    else if(raro(c.n-c.mal,c.n,2.5))bien.push({k,name,n:c.n,x:c.n-c.mal,s:(.5-c.mal/c.n)*Math.sqrt(c.n)});
  }
  const hs={};for(const r of l)(hs[r.g.own]=hs[r.g.own]||[]).push(r);
  const por=[];
  for(const [id,x] of Object.entries(hs))if(x.length>=9&&by[id])for(const [k,name,,,,tip] of MET){
    if(ya.has(k))continue;const c=cu(x,k);
    if(c.n>=9&&raro(c.mal,c.n,3))por.push({id:+id,k,name,tip,n:c.n,x:c.mal,s:(c.mal/c.n-.5)*Math.sqrt(c.n)});
  }
  const o=(a,b)=>b.s-a.s;
  return {mal:[...mal.sort(o).slice(0,3),...por.sort(o).slice(0,2)],bien:bien.sort(o).slice(0,1)};
}
const menos=k=>k==='deaths'?'moriste más de lo normal':`tuviste menos ${MET.find(m=>m[0]===k)[1].toLowerCase()} de lo normal`;
const mas=k=>k==='deaths'?'moriste menos de lo normal':`tuviste más ${MET.find(m=>m[0]===k)[1].toLowerCase()} de lo normal`;
function grafico(l){
  const w={};for(const r of l){const k=lunes(r.g.t);(w[k]=w[k]||[]).push(r.n)}
  const x=Object.entries(w).map(([t,n])=>({t:+t,n:Math.round(media(n)),c:n.length})).sort((a,b)=>a.t-b.t).slice(-12);
  if(x.length<3)return '';
  const cel=innerWidth<560,W=cel?360:900,HH=cel?190:210,L=30,R=16,T=16,B=26,lo=Math.min(30,...x.map(p=>p.n-5)),hi=Math.max(70,...x.map(p=>p.n+5));
  const t0=x[0].t,t1=x[x.length-1].t,X=t=>L+(t-t0)/(t1-t0)*(W-L-R),Y=n=>T+(hi-n)/(hi-lo)*(HH-T-B),fe=t=>new Date(t).toLocaleDateString('es',{day:'numeric',month:'short'});
  const pts=x.map(p=>[X(p.t).toFixed(1),Y(p.n).toFixed(1)]),mid=x[Math.floor(x.length/2)],last=x[x.length-1];
  return `<div class="gr"><svg viewBox="0 0 ${W} ${HH}" role="group" aria-label="Nota media por semana, de ${x[0].n} a ${last.n}">
    <line x1="${L}" x2="${W-R}" y1="${Y(50)}" y2="${Y(50)}" stroke="var(--mut)" stroke-dasharray="4 4"/><text x="${L-6}" y="${Y(50)+4}" text-anchor="end">50</text>
    <polyline points="${pts.map(p=>p.join()).join(' ')}" fill="none" stroke="var(--acc)" stroke-width="3" stroke-linejoin="round"/>
    ${x.map((p,i)=>`<g><circle class="hit" cx="${pts[i][0]}" cy="${pts[i][1]}" r="18" fill="transparent" tabindex="0" data-tip="Semana del ${fe(p.t)}: ${p.n}, en ${p.c} ${p.c===1?'partida':'partidas'}" aria-label="Semana del ${fe(p.t)}: ${p.n}, en ${p.c} ${p.c===1?'partida':'partidas'}"/><circle cx="${pts[i][0]}" cy="${pts[i][1]}" r="5" fill="${p.c<3?'var(--pan)':'var(--acc)'}" stroke="var(--acc)" stroke-width="2" pointer-events="none"/></g>`).join('')}
    <text x="${pts[pts.length-1][0]}" y="${+pts[pts.length-1][1]-12}" text-anchor="end" style="fill:var(--ink);font-weight:600">${last.n}</text>
    <text x="${L}" y="${HH-6}">${fe(x[0].t)}</text>${x.length>4?`<text x="${X(mid.t)}" y="${HH-6}" text-anchor="middle">${fe(mid.t)}</text>`:''}<text x="${W-R}" y="${HH-6}" text-anchor="end">${fe(last.t)}</text></svg></div>
    <div class="note">Nota media de cada semana; la línea punteada es lo normal. Un punto hueco son menos de 3 partidas: pesa poco.</div>
    <details class="note"><summary>Ver en tabla</summary>${x.map(p=>`<div>Semana del ${fe(p.t)}: ${p.n} (${p.c})</div>`).join('')}</details>`;
}
function verTip(e){
  const c=e.target.closest&&e.target.closest('.hit'),g=e.target.closest&&e.target.closest('.gr');
  document.querySelectorAll('.gr .tip').forEach(t=>t.remove());if(!c||!g)return;
  const a=g.getBoundingClientRect(),b=c.getBoundingClientRect(),t=document.createElement('div');t.className='tip';t.textContent=c.dataset.tip;g.append(t);
  const m=t.offsetWidth/2;t.style.left=Math.min(a.width-m,Math.max(m,b.left-a.left+b.width/2))+'px';t.style.top=(b.top-a.top+4)+'px';
}
// --- Tu pool ideal ---
// Puntos sobre 50% que te da un héroe: su fuerza en tu rango, cómo le va contra lo que más sale, y tu historial con él
function valor(id){
  const h=by[id],tot=H.reduce((t,x)=>t+(x[br+'_pick']||0),0)||1;let L;
  if(M)L=hw(id)+H.reduce((t,x)=>t+(x[br+'_pick']||0)/tot*pw(id,x.id),0)*5;
  else{const p=Math.min(.7,Math.max(.3,wr(h)));L=Math.log(p/(1-p))}
  const g=myGames(),all=Object.values(g),n=all.reduce((t,r)=>t+r.g,0),p0=n?(all.reduce((t,r)=>t+r.w,0)+25)/(n+50):.5,r=g[id],lg=p=>Math.log(p/(1-p));
  return {base:sig(L)-.5,s:sig(L+(r?lg((r.w+100*p0)/(r.g+100))-lg(p0):0))-.5,r};
}
function poolIdeal(notas){
  const usados=new Set(),nt={};for(const x of notas)(nt[x.g.own]=nt[x.g.own]||[]).push(x.n);
  const grupo=(t,ps,n)=>{
    const c=H.filter(h=>(PO[h.id]||[]).some(p=>ps.includes(p))&&!usados.has(h.id)).map(h=>({h,...valor(h.id),nt:nt[h.id]&&nt[h.id].length>=3?Math.round(media(nt[h.id])):null}));
    const conoce=c.filter(x=>x.r&&x.r.g>=5),juega=conoce.filter(x=>x.s>-.005).sort((a,b)=>b.s-a.s).slice(0,n),nuevo=c.filter(x=>!x.r||x.r.g<5).sort((a,b)=>b.base-a.base)[0];
    juega.forEach(x=>usados.add(x.h.id));if(nuevo)usados.add(nuevo.h.id);
    return {t,juega,resta:conoce.length-conoce.filter(x=>x.s>-.005).length,nuevo:nuevo&&nuevo.base>0?nuevo:null};
  };
  return [grupo('Offlane',[3],2),grupo('Support y hard support',[4,5],3)];
}
let poolIds=[];
function poolHtml(notas){
  const gs=poolIdeal(notas);poolIds=gs.flatMap(g=>g.juega.map(x=>x.h.id));
  const f=(x,n)=>`<div class="hl"><img src="${esc(img(x.h))}" alt="" loading="lazy" onerror="this.style.visibility='hidden'"><span>${esc(x.h.localized_name)}<small>${n===true?'<b style="color:var(--ink)">Para aprender</b> · ':''}${[x.r?`ganaste ${x.r.w} de ${x.r.g}`:'no lo has jugado este año',`en tu rango ${pct(x.base)}`,x.nt!==null?`nota media ${x.nt}`:''].filter(Boolean).join(' · ')}</small></span><b class="${x.s>=0?'w':'x'}">${pct(x.s)}</b></div>`;
  return `<section class="ph pl"><h3>Tu pool ideal</h3>${gs.map(g=>`<h4>${g.t}</h4>${g.juega.map(x=>f(x)).join('')||`<div class="note">${g.resta?'Ninguno de los que juegas aquí te suma puntos hoy.':'Aún no tienes un héroe con 5 partidas en esta posición.'}</div>`}${g.nuevo?f(g.nuevo,true):''}`).join('')}
    ${poolIds.length?`<div class="chips"><button data-pl>${poolIds.every(i=>pool.has(i))&&pool.size===poolIds.length?'Este ya es tu pool':'Usar como mi pool'}</button></div>`:''}
    <div class="note">El número son los puntos que suma el héroe a tu probabilidad de ganar: su fuerza en tu rango en este parche, más tu historial con él. Con pocas partidas, tu historial pesa poco. “Para aprender” es el más fuerte de los que casi no juegas.</div></section>`;
}
async function progreso(){
  const box=$('progBox');if(!box)return;
  const l=(HG||[]).filter(conNota).slice(0,PG),k=[br,l.length,l.map(g=>g.id+rolDe(g)+(g.hd||'')).join()].join('|');
  const pinta=()=>{const b=$('progBox');if(!b||!prog)return;b.innerHTML=progHtml(prog);$('poolBox').innerHTML=poolHtml(prog.l);const v=prog.l.slice(0,ven);if(v.length){$('notaMed').textContent=Math.round(media(v.map(x=>x.n)));$('notaMedT').textContent=`nota media en ${v.length} partidas; 50 es lo normal`}};
  if(k===progK&&prog)return pinta();
  const yo=++progN;
  box.innerHTML='<section class="ph"><h3>Tendencia</h3><div class="note" id="progT">Comparando tus partidas…</div></section>';
  const r=await cadaNota(l,i=>{const t=$('progT');if(t&&yo===progN)t.textContent=`Comparando tus partidas con OpenDota: ${i+1} de ${l.length}. Solo tarda la primera vez.`});
  if(yo!==progN)return;
  prog={...r,total:l.length};progK=r.corto?'':k;pinta();
}
function progHtml({l,corto,total}){
  if(l.length<5)return `<section class="ph"><h3>Tendencia</h3><div class="note">${corto?'OpenDota no respondió. Vuelve a abrir Progreso en un minuto.':`Hacen falta al menos 5 partidas con datos para ver tu progreso; hay ${l.length}.`}</div></section>`;
  const t=tendencia(l),{mal,bien}=repetido(l),m=Math.round(media(l.map(x=>x.n)));
  const li=(x,b,tx)=>`<li style="--b:${b}">${x.id?`Con <b>${esc(by[x.id].localized_name)}</b>, en`:'En'} <b>${x.x} de ${x.n}</b> partidas ${tx(x.k)}.${x.tip?` <small>${esc(x.tip)}</small>`:''}</li>`;
  const p=mal[0],obj=`<section class="ph meta"><h3>Tu prioridad en las próximas partidas</h3>${p?`<p>En <b>${p.x} de ${p.n}</b> partidas ${menos(p.k)}. La meta: que te pase en la mitad o menos.</p>${p.tip?`<p>${esc(p.tip)}</p>`:''}`:'<p>Aún no hay evidencia de un patrón que corregir. Sigue jugando igual y vuelve a mirar.</p>'}</section>`;
  return obj+`<section class="ph"><h3>Tendencia</h3><div>Tu nota media es <b>${m}</b> en ${l.length} partidas. ${t?(t.claro?`En las últimas 20 ${t.d>0?'subiste':'bajaste'} de ${Math.round(t.b)} a ${Math.round(t.a)}.`:`En las últimas 20 no hay un cambio claro: ${Math.round(t.a)}, y antes ${Math.round(t.b)}.`):'Con unas 35 partidas ya se puede decir si vas subiendo.'}</div>${grafico(l)}
    ${corto?`<div class="note">OpenDota cortó la consulta: se compararon ${l.length} de ${total}. Vuelve a abrir Progreso en un minuto para completarla.</div>`:''}
    <h3 style="margin-top:14px">Lo que se repite</h3><ul class="hz">${mal.slice(1).map(x=>li(x,'var(--acc)',menos)).join('')||(p?'':'<li style="--b:var(--line)">No hay una falla que se repita más de lo que daría la suerte.</li>')}${bien.map(x=>li(x,'var(--al)',mas)).join('')}</ul>
    <div class="note">Comparado con ${esc($('br').selectedOptions[0].textContent)}, tu mismo héroe y tu rol. Sin Turbo ni partidas de menos de 15 minutos.${l.some(x=>!x.rol)?` En ${l.filter(x=>!x.rol).length} no sé si fuiste core o support, así que ahí no comparo oro ni last hits. Puedes marcarlo con “Ver nota”.`:''}</div></section>`;
}
for(const ev of ['mouseover','focusin','click'])$('vHist').addEventListener(ev,verTip);
let ven=S.get('ven',50),fil={own:'',win:'',rol:''};
const picH=(id,c='')=>by[id]?`<img class="${c}" src="${esc(img(by[id]))}" alt="${esc(by[id].localized_name)}" title="${esc(by[id].localized_name)}" loading="lazy">`:'';
function lista(){ // las partidas, con los filtros puestos
  const l=HG.filter(g=>(!fil.own||String(g.own)===fil.own)&&(!fil.win||String(g.win)===fil.win)&&(!fil.rol||rolDe(g)===fil.rol));
  $('lista').innerHTML=(l.length>50?`<div class="note">Las 50 más recientes de ${l.length}.</div>`:'')+(l.slice(0,50).map(g=>{
    const [a,e]=g.team==='radiant'?[g.radiant,g.dire]:[g.dire,g.radiant],caros=(g.items||[]).filter(k=>IT[k]&&IT[k].cost>=1000);
    return `<div class="g" data-m="${esc(g.id)}" ${APP.matches?'tabindex="0"':''}>${picH(g.own)}<div class="l"><b class="${g.win===null?'':g.win?'w':'x'}">${g.win===null?'Sin resultado':g.win?'Ganada':'Perdida'}</b><span>${new Date(g.t*1000).toLocaleDateString('es',{day:'numeric',month:'short',hour:'numeric',minute:'2-digit'})}</span>${g.p!==null?`<span class="pd">Te daba ${Math.round(g.p*100)}%</span>`:''}${g.kills!==null?`<span>${g.kills}/${g.deaths}/${g.assists}</span>`:''}${g.dur>0?`<span>${Math.round(g.dur/60)} min</span>`:''}${g.mode===23?'<span>Turbo</span>':''}</div>
      <div class="r"><span style="--c:var(--al)">${a.map(id=>picH(id,id===g.own?'yo':'')).join('')||'sin draft'}</span><span style="--c:var(--en)">${e.map(id=>picH(id)).join('')||'sin draft'}</span></div>
      ${caros.length?`<div class="r"><span style="--c:transparent">${caros.map(k=>`<img src="${esc(pic(IT[k].img,IT[k].dname||k))}" alt="${esc(IT[k].dname||k)}" title="${esc(IT[k].dname||k)}" loading="lazy">`).join('')}</span></div>`:''}
      <div class="l">${g.win===null?'<button data-w="1">La gané</button><button data-w="0">La perdí</button>':''}${conNota(g)?'<button data-nota>Ver nota</button>':''}<button data-del>Borrar</button></div></div>`}).join('')||'<div class="note">Ninguna partida con esos filtros.</div>');
  marcaG();
}
$('vHist').addEventListener('change',e=>{const k=e.target.dataset.f;if(k){fil[k]=e.target.value;lista()}});
const share=(w,g)=>Math.round(w/g*100)+'%';
const SUBS=[['nota','Partida'],['tend','Tendencia'],['her','Mis héroes'],['part','Partidas']];let subH='nota';
function verSub(k=subH){if(APP.matches&&k==='part')k='nota';subH=k;document.querySelectorAll('#vHist .sub').forEach(x=>{x.hidden=x.dataset.s!==k&&!(APP.matches&&x.dataset.s==='part')});document.querySelectorAll('#vHist [data-sub]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.sub===k))}
function renderHist(){
  const box=$('vHist');
  if(!HG){box.innerHTML='<section class="ph">No se pudo leer el historial del servidor.</section>';return}
  if(!HG.length){box.innerHTML='<section class="ph"><h3>Todavía no hay partidas</h3><div class="note">Se guardan solas desde la próxima que juegues con Dota conectado, y si tu perfil de OpenDota es público también se traen las del último año: los 10 héroes, el porcentaje que te dio la página y si ganaste.</div></section>';return}
  const done=HG.filter(g=>g.win!==null),w=done.reduce((t,g)=>t+g.win,0);
  const pr=done.filter(g=>g.p!==null),hit=pr.filter(g=>(g.p>=.5)===!!g.win).length;
  // Partidas de antes: qué habría dicho el modelo de hoy, sin usar tu historial (sería hacer trampa)
  const old=M?done.filter(g=>g.p===null&&g.mode===22&&g.radiant.length===5&&g.dire.length===5).map(g=>({...g,q:sig(M.intercept+g.radiant.reduce((t,x)=>t+hw(x),0)-g.dire.reduce((t,x)=>t+hw(x),0)+g.radiant.reduce((t,x)=>t+g.dire.reduce((u,z)=>u+pw(x,z),0),0)+juntos(g.radiant)-juntos(g.dire))})).map(g=>({win:g.win,q:g.team==='radiant'?g.q:1-g.q})):[];
  const oh=old.filter(g=>(g.q>=.5)===!!g.win).length,of=old.filter(g=>g.q>=.5),oc=old.filter(g=>g.q<.5);
  const fav=pr.filter(g=>g.p>=.5),con=pr.filter(g=>g.p<.5),sum=l=>l.reduce((t,g)=>t+g.win,0);
  const agg=pick=>{const m={};for(const g of done)for(const id of pick(g)){const x=m[id]=m[id]||{id,g:0,w:0};x.g++;x.w+=g.win}return Object.values(m)};
  const mis=agg(g=>g.own?[g.own]:[]).sort((a,b)=>b.g-a.g||b.w-a.w).slice(0,8);
  const riv=agg(g=>g.team==='radiant'?g.dire:g.radiant).filter(x=>x.g>=(done.length>=100?8:3)&&x.w/x.g<.5).sort((a,b)=>a.w/a.g-b.w/b.g||b.g-a.g).slice(0,8);
  const pic=picH;
  const row=x=>`<div class="hl">${pic(x.id)}<span>${esc((by[x.id]||{}).localized_name||x.id)}</span><b>${x.w} de ${x.g}</b></div>`;
  const ver=HG.find(g=>g.id===notaId&&conNota(g))||HG.find(conNota);
  const vl=done.slice(0,ven),vw=sum(vl);
  box.innerHTML=`<div class="seg" role="group" aria-label="Qué mirar">${SUBS.map(([k,n])=>`<button data-sub="${k}">${n}</button>`).join('')}</div>
    <div class="sub" data-s="nota"><div id="notaBox">${ver?'':'<div class="vacia"><h2>Aquí sale tu nota</h2><p>Termina una partida con Dota conectado y Draftor la compara con lo normal para tu héroe y tu medalla.</p></div>'}</div></div><div class="sub" data-s="tend">
    <div class="fila" style="margin-bottom:16px"><h2>Cómo vas</h2><div class="chips" role="group" aria-label="Cuántas partidas mirar">${[20,50,100].map(n=>`<button data-ven="${n}" aria-pressed="${ven===n}">Últimas ${n}</button>`).join('')}</div></div>
    <div class="nums"><div><b>${vl.length?share(vw,vl.length):'–'}</b><small>de victorias: ${vw} de ${vl.length}</small></div>
    <div><b id="notaMed">–</b><small id="notaMedT">nota media</small></div>
    ${pr.length?`<div><b>${share(hit,pr.length)}</b><small>acertó el predictor: ${hit} de ${pr.length}</small></div>
    <div><b>${fav.length?`${sum(fav)} de ${fav.length}`:'–'}</b><small>ganadas cuando te daba ventaja</small></div>
    <div><b>${con.length?`${sum(con)} de ${con.length}`:'–'}</b><small>ganadas cuando te daba desventaja</small></div>`:''}</div>
    <div class="note">${done.length>vl.length?`En el último año: ${w} victorias de ${done.length}. `:''}${!pr.length?'Desde tu próxima partida con la página abierta, aquí verás cuántas veces acierta el predictor.':pr.length<30?`Con ${pr.length} ${pr.length===1?'partida':'partidas'}, el acierto del predictor todavía es casi suerte: desde unas 30 empieza a decir algo.`:''}</div>
    <div id="progBox"></div>
    ${old.length?`<section class="ph"><h3>El modelo de hoy en tus ${old.length} partidas All Pick anteriores</h3><div>Habría acertado <b>${oh} de ${old.length}</b> (${share(oh,old.length)}). Ganaste ${of.length?`${share(sum(of),of.length)} de las ${of.length} donde te veía con ventaja`:'0 con ventaja'} y ${oc.length?`${share(sum(oc),oc.length)} de las ${oc.length} donde te veía en desventaja`:'0 en desventaja'}.</div><div class="note">Es un cálculo hacia atrás, no lo que te dijo la página antes de jugar. Si los dos últimos porcentajes son parecidos, el draft no está decidiendo tus partidas.</div></section>`:''}</div><div class="sub" data-s="her">
    <div class="two"><section class="ph"><h3>Tus héroes</h3>${mis.map(row).join('')||'<div class="note">Aún sin datos.</div>'}</section>
    <section class="ph"><h3>Rivales que más te ganan</h3>${riv.map(row).join('')||'<div class="note">Aparecen cuando te hayas cruzado varias veces con un héroe.</div>'}${riv.length?'<div class="note">Victorias tuyas contra cada uno.</div>':''}</section></div><div id="poolBox"></div></div><div class="sub" data-s="part">
    <section class="ph" id="partidas"><div class="fila"><h3>Partidas</h3><div class="ctl">
      <select data-f="own" aria-label="Héroe"><option value="">Héroe: todos</option>${[...new Set(HG.map(g=>g.own).filter(i=>by[i]))].sort((a,b)=>by[a].localized_name.localeCompare(by[b].localized_name)).map(i=>`<option value="${i}" ${fil.own===String(i)?'selected':''}>${esc(by[i].localized_name)}</option>`).join('')}</select>
      <select data-f="win" aria-label="Resultado"><option value="">Resultado</option><option value="1" ${fil.win==='1'?'selected':''}>Ganadas</option><option value="0" ${fil.win==='0'?'selected':''}>Perdidas</option></select>
      <select data-f="rol" aria-label="Rol"><option value="">Rol</option>${['core','support'].map(x=>`<option ${fil.rol===x?'selected':''}>${x}</option>`).join('')}</select></div></div>
      <div id="lista"></div><div class="note"><a href="gsi/history" download="historial-dota.json">Descargar una copia del historial</a></div></section>
    </div>`;
  verSub();
  lista();
  titular();verNota(ver);progreso();
}
$('vHist').addEventListener('click',async e=>{
  const b=e.target.closest('button');
  if(!b){const g=APP.matches&&e.target.closest('.g');if(g){verSub('nota');verNota(HG.find(x=>x.id===g.dataset.m))}return}
  if(b.dataset.sub)return verSub(b.dataset.sub);
  if(b.dataset.ven){ven=+b.dataset.ven;S.set('ven',ven);return renderHist()}
  if('pl' in b.dataset){
    if(pool.size&&!b.dataset.ok&&!(poolIds.every(i=>pool.has(i))&&pool.size===poolIds.length)){b.dataset.ok=1;b.textContent=`Reemplaza tus ${pool.size} actuales. Toca otra vez`;return}
    pool=new Set(poolIds);S.set('pool',[...pool]);b.textContent='Listo: ya es tu pool';render();return}
  if(b.dataset.r){const id=b.closest('[data-rol]').dataset.rol;S.set('rol'+id,b.dataset.r);await verNota(HG.find(g=>g.id===id));return progreso()}
  const id=b.closest('.g').dataset.m;
  if('nota' in b.dataset){await verNota(HG.find(g=>g.id===id));verSub('nota');scrollTo(0,0);return}
  if('del' in b.dataset&&!b.dataset.ok){b.dataset.ok=1;b.textContent='¿Borrar? Toca otra vez';return}
  try{await ('del' in b.dataset?post('gsi/forget',{match_id:id}):post('gsi/result',{match_id:id,win:b.dataset.w==='1'}))}catch(x){}
  loadHist();
});
// --- Tier list: la fuerza de cada héroe en tu rango, sin tu historial ---
let tpos='mis';
const NIVELES=[['S',.03],['A',.015],['B',0],['C',-.015],['D',-1]];
function verTiers(){
  $('tiers').hidden=false;if(!APP.matches||!ih){ih=null;$('iHead').hidden=true;$('iVs').innerHTML='';$('iBody').innerHTML=''}
  const w=POS[tpos][1],l=H.filter(h=>!w||(PO[h.id]||[]).some(p=>w.includes(p))).map(h=>({h,v:Math.round(valor(h.id).base*1000)/1000})).sort((a,b)=>b.v-a.v);let i=0;
  const filas=NIVELES.map(([n,min])=>{const x=[];while(i<l.length&&l[i].v>=min)x.push(l[i++]);return [n,x]}).filter(f=>f[1].length);
  $('tiers').innerHTML=`<div class="chips">${Object.entries(POS).sort((a,b)=>'mis345 1 2all'.indexOf(a[0])-'mis345 1 2all'.indexOf(b[0])).map(([k,v])=>`<button data-tp="${k}" aria-pressed="${tpos===k}">${v[0]}</button>`).join('')}</div>
    <div class="tl">${filas.map(([n,x])=>`<div><strong>${n}</strong><span class="hs">${x.map(({h,v})=>`<button data-id="${h.id}" class="${pool.has(h.id)?'star':''}" title="${esc(h.localized_name)}">${foto(h)}<span><b>${esc(h.localized_name)}</b>${pct(v)}</span></button>`).join('')}</span></div>`).join('')}</div>
    <div class="note">Puntos que suma cada héroe a la probabilidad de ganar en ${esc($('br').selectedOptions[0].textContent)}${M&&M.patch?', parche '+esc(M.patch):''}. Es su fuerza en general, no solo en esa posición. Con borde dorado, los de tu pool. Toca uno para ver su ruta de compra.</div>`;
  marcaQuick();titular();
  if(APP.matches&&!ih&&view==='items'){const h=delPlan()||(l[0]||{}).h;if(h)showItems(h.id)}
}
const marcaQuick=()=>document.querySelectorAll('#iQuick button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.id?+b.dataset.id===ih:!ih)),marcaT=()=>document.querySelectorAll('#tiers [data-id]').forEach(b=>b.toggleAttribute('aria-current',+b.dataset.id===ih));
$('tiers').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if(b.dataset.tp){tpos=b.dataset.tp;verTiers()}else{showItems(+b.dataset.id);window.scrollTo({top:0})}});
// Con quién y contra quién le va mejor, según tu modelo
function relaciones(id){
  if(!M)return '';
  const f=(w,s)=>H.filter(h=>h.id!==id).map(h=>({e:h.id,a:sig(w(id,h.id))-.5})).filter(x=>x.a*s>.003).sort((a,b)=>(b.a-a.a)*s).slice(0,4),g=(t,l)=>l.length?`<div><h4>${t}</h4>${l.map(v=>fichita(v.e,v.a)).join('')}</div>`:'';
  const h=g('Fuerte contra',f(pw,1))+g('Cuidado con',f(pw,-1))+g('Combina con',f(aw,1));
  return h?`<section class="ph"><h3>Enfrentamientos</h3><div class="cx">${h}</div><div class="note">Puntos en partidas de tu rango. Con pocos datos de una pareja, el modelo la deja cerca de cero.</div></section>`:'';
}
$('iHead').addEventListener('click',e=>{const b=e.target.closest('[data-pt]');if(!b)return;const id=+b.dataset.pt;add(id,'p');b.setAttribute('aria-pressed',pool.has(id));b.textContent=pool.has(id)?'★ En tu pool':'☆ Agregar a mi pool'});
async function showItems(id){
  const h=by[id];if(!h)return;
  ih=id;if(!APP.matches)$('tiers').hidden=true;else if(!$('tiers').firstChild||$('tiers').hidden)verTiers();
  $('iHead').hidden=false;marcaQuick();marcaT();titular();$('iDer').scrollTop=0;
  renderVs();
  $('iHead').innerHTML=`<img src="${esc(img(h))}" alt="" onerror="this.style.visibility='hidden'"><div><h2>${esc(h.localized_name)}</h2><div>${esc(puestos(id))}</div><div class="note" id="iSub">Cargando items…</div><div class="chips"><button data-pt="${id}" aria-pressed="${pool.has(id)}">${pool.has(id)?'★ En tu pool':'☆ Agregar a mi pool'}</button></div></div>`;
  $('iBody').innerHTML='';
  try{
    await loadItemsMeta();
    const d=await loadPop(id);
    if(ih!==id)return;
    const rt=rutaHtml(id);
    $('iBody').innerHTML=relaciones(id)+(rt?`<section class="ph"><h3>Ruta de compra</h3>${rt}<div class="note">Los items grandes que más se compran con él y cuándo lo hace la mitad de la gente, en todas las medallas y posiciones. OpenDota mide hasta el minuto 30.</div></section>`:'')+(habHtml(id)?`<section class="ph"><h3>Orden de habilidades</h3>${habHtml(id)}</section>`:'')+(PH.map(([k,t],pi)=>{
      const list=Object.entries(d[k]||{}).map(([iid,n])=>{const key=IID[iid],it=key&&IT[key];return it?{key,it,n}:null})
        .filter(x=>x&&!x.key.startsWith('recipe_')&&(pi===0||x.it.qual!=='consumable'))
        .sort((a,b)=>b.n-a.n).slice(0,pi===0?10:8);
      if(!list.length)return '';
      const max=list[0].n;
      return `<section class="ph"><h3>${t}</h3><div class="its">${list.map(x=>`<div class="it" title="${esc(x.it.dname||x.key)}"><img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" loading="lazy" onerror="this.style.visibility='hidden'"><div><b>${esc(x.it.dname||x.key)}</b><small>${x.it.cost?num(x.it.cost)+' de oro · ':''}${esc(x.n)} partidas</small><div class="bar"><i style="width:${Math.round(x.n/max*100)}%"></i></div></div></div>`).join('')}</div></section>`;
    }).join('')||'<div class="note">OpenDota no tiene datos de items para este héroe todavía.</div>');
    const r=myGames()[id];
    $('iSub').textContent=`Parche ${patch||'actual'}`+(r?` · tú: ${Math.round(r.w/r.g*100)}% en ${r.g} partidas`:'');
  }catch(e){$('iSub').textContent='No se pudieron cargar los items: '+e.message}
}
function setView(v){
  view=v;document.body.dataset.v=v;document.body.classList.toggle('iv',v==='items');
  document.querySelectorAll('.tabs button').forEach(b=>b.setAttribute('aria-selected',b.dataset.v===v));
  for(const [k,id] of [['inicio','vInicio'],['estado','vEstado'],['ajustes','vAjustes'],['draft','vDraft'],['items','vItems'],['historial','vHist'],['avisos','vAvisos']])$(id).hidden=k!==v;
  if(v==='historial')loadHist();
  if(v==='inicio'){renderInicio();loadHist()}
  if(v==='estado')renderEstado();
  if(v==='ajustes')renderAjustes();
  $('cfg').setAttribute('aria-pressed',v==='ajustes');$('gsi').setAttribute('aria-pressed',v==='estado');$('hq').value='';buscaH();
  if(v==='avisos'){renderAv();renderVs()}
  pie();
  const q=[...st.a,...st.e];
  $('iQuick').innerHTML='<button data-tl>Tier list</button>'+q.map(id=>`<button data-id="${id}" style="border-bottom:3px solid var(--${st.a.includes(id)?'mio':'suyo'})">${esc(by[id].localized_name)}</button>`).join('');
  if(v==='items'&&H.length){const m=st.a.includes(own)?own:0;if(m&&!st.a.includes(ih))showItems(m);else if(ih)showItems(ih);else verTiers()}
  titular();
  try{history.replaceState(null,'','#'+v)}catch(e){}
}
document.querySelector('.tabs').addEventListener('click',e=>{const b=e.target.closest('button');if(b)setView(b.dataset.v)});
$('iQuick').addEventListener('click',e=>{const b=e.target.closest('button');if(b)b.dataset.id?showItems(+b.dataset.id):verTiers()});

function buscaH(){const q=$('hq').value.trim(),l=q?H.filter(h=>score(h,q)>0).sort((a,b)=>score(b,q)-score(a,q)).slice(0,24):[];$('hr').hidden=!q;$('hr').innerHTML=q?l.map(h=>celda(h)).join('')||'<div class="note">Ningún héroe con ese nombre.</div>':''}
const abreH=id=>{$('hq').value='';buscaH();showItems(id);scrollTo(0,0)};
$('hq').addEventListener('input',buscaH);
$('hq').addEventListener('keydown',e=>{const f=e.key==='Enter'&&$('hr').querySelector('.h');if(f)abreH(+f.dataset.id);else if(e.key==='Escape'){$('hq').value='';buscaH()}});
$('hr').addEventListener('click',e=>{const b=e.target.closest('.h');if(b)abreH(+b.dataset.id)});

// Ctrl+Z deshace en el draft
document.addEventListener('keydown',e=>{if((e.ctrlKey||e.metaKey)&&e.key==='z'&&view==='draft'&&!/^(INPUT|SELECT)$/.test(document.activeElement.tagName)){e.preventDefault();undo()}});
// --- De escritorio: barra de abajo, clic derecho, flechas y Ctrl+K ---
const PIE={inicio:'1 a 5 cambian de pantalla',draft:'↑ ↓ recorren la lista · Enter elige · clic derecho: más opciones · Ctrl Z deshace',avisos:'Ctrl Alt R: murió Roshan · Ctrl Alt O: mostrar u ocultar el overlay',historial:'↑ ↓ recorren las partidas · clic derecho: más opciones',items:'↑ ↓ recorren los héroes · clic derecho: más opciones',ajustes:'0 vuelve a donde estabas',estado:'6 abre esta pantalla'};
function pie(){$('pieT').textContent=PIE[view]||''}
const ponSt=()=>(APP.matches?$('pieE'):document.querySelector('.cab .estado')).append($('st'));ponSt();
APP.addEventListener('change',()=>{ponSt();$('tiers').innerHTML='';setView(view);if(H.length)render();if(APP.matches)secAj('ajVoz')});
$('buscar').addEventListener('click',()=>{setView('items');$('hq').focus()});
const M0=$('menu');let antesM=null;
const cierraM=()=>{if(!M0.hidden){M0.hidden=true;if(antesM&&antesM.isConnected)antesM.focus({preventScroll:true})}};
function opciones(t){ // qué se puede hacer con lo que tocaste
  const g=t.closest('#lista .g');
  if(g){const p=HG.find(x=>x.id===g.dataset.m);return [[esc((by[p.own]||{}).localized_name||'Partida')],['Ver nota',()=>{verSub('nota');verNota(p)}],...(by[p.own]?[['Ver héroe',()=>{setView('items');showItems(p.own)}]]:[]),0,['Borrar partida',()=>{if(!confirmaB(p.id))return}]]}
  const e=t.closest('[data-id],[data-he]'),id=e&&+(e.dataset.id||e.dataset.he),h=by[id];if(!h)return null;
  const puesto=[...st.a,...st.e,...st.b].includes(id),k=['a','e','b'].find(x=>st[x].includes(id)),llevo=st.a.includes(own);
  return [[esc(h.localized_name)],...(puesto?[['Cambiar por otro',()=>{setView('draft');abreSlot(k,id)}],['Quitar del draft',()=>remove(k,id)]]:[...(!llevo&&st.a.length<5?[['Elegirlo para mí',()=>{own=id;insp=0;add(id,'a')}]]:[]),...(st.a.length<5?[['Poner en mi equipo',()=>add(id,'a')]]:[]),...(st.e.length<5?[['Poner con los rivales',()=>add(id,'e')]]:[]),['Marcar como baneado',()=>add(id,'b')]]),0,
    ...(view==='items'&&ih===id?[]:[['Ver héroe',()=>{setView('items');showItems(id)}]]),[pool.has(id)?'Quitar de mis héroes':'Agregar a mis héroes',()=>{add(id,'p');if(view==='items'){verTiers();showItems(id)}tostada(pool.has(id)?`${h.localized_name}, en tus héroes`:`${h.localized_name} ya no está en tus héroes`)}]];
}
function confirmaB(id){const g=HG.find(x=>x.id===id),b=[...document.querySelectorAll('#lista .g')].find(x=>x.dataset.m===id);if(!g||!b)return;b.querySelector('[data-del]').click();b.classList.add('borra');tostada('Toca “Borrar” en la partida para confirmar.')}
function abreM(t,x,y){
  const l=opciones(t);if(!l)return false;
  antesM=document.activeElement;M0.innerHTML=l.map((o,i)=>!o?'<hr>':o[1]?`<button role="menuitem" data-i="${i}">${o[0]}</button>`:`<b>${o[0]}</b>`).join('');M0.hidden=false;
  M0.style.left=Math.max(4,Math.min(x,innerWidth-M0.offsetWidth-6))+'px';M0.style.top=Math.max(4,Math.min(y,innerHeight-M0.offsetHeight-6))+'px';
  M0.onclick=e=>{const b=e.target.closest('button');if(b){cierraM();l[b.dataset.i][1]()}};M0.querySelector('button').focus();return true;
}
document.addEventListener('contextmenu',e=>{
  if(!APP.matches||e.target.closest('input,code,a')||String(getSelection()))return;
  e.preventDefault();cierraM();if(document.querySelector('dialog[open]'))return;
  const r=e.target.getBoundingClientRect();abreM(e.target,e.clientX||r.left+20,e.clientY||r.top+20);
});
addEventListener('pointerdown',e=>{if(!M0.contains(e.target))cierraM()},true);addEventListener('blur',cierraM);addEventListener('resize',cierraM);
M0.addEventListener('keydown',e=>{const l=[...M0.querySelectorAll('button')],i=l.indexOf(document.activeElement);if(e.key==='Escape')cierraM();else if(e.key==='ArrowDown')l[(i+1)%l.length].focus();else if(e.key==='ArrowUp')l[(i+l.length-1)%l.length].focus();else return;e.preventDefault();e.stopPropagation()});
document.addEventListener('keydown',e=>{
  if((e.ctrlKey||e.metaKey)&&e.key.toLowerCase()==='k'&&!document.querySelector('dialog[open]')){e.preventDefault();return $('buscar').click()}
  if(!APP.matches||!M0.hidden||document.querySelector('dialog[open]')||/^(INPUT|SELECT|TEXTAREA)$/.test(document.activeElement.tagName))return;
  const [caja,it]=view==='draft'?['sug','li[data-id]']:view==='historial'?['lista','.g']:view==='items'?['tiers','[data-id]']:[];if(!caja)return;
  const l=[...$(caja).querySelectorAll(it)];if(!l.length)return;const i=l.findIndex(x=>x.hasAttribute('aria-current'));
  if(e.key==='ArrowDown'||e.key==='ArrowUp'){e.preventDefault();const n=Math.max(0,Math.min(l.length-1,i+(e.key==='ArrowDown'?1:-1)));l[n].click();const x=$(caja).querySelectorAll(it)[n];if(x){x.scrollIntoView({block:'nearest'});x.focus({preventScroll:true})}}
  else if(e.key==='Enter'&&view==='draft'&&i>=0&&(document.activeElement===document.body||$('sug').contains(document.activeElement))){e.preventDefault();e.stopImmediatePropagation();const b=$('pickDetail').querySelector('[data-mas]');if(b)b.click()}
},true);
$('sug').addEventListener('dblclick',e=>{const b=e.target.closest('li[data-id]')&&$('pickDetail').querySelector('[data-mas]');if(b&&APP.matches)b.click()});
pie();
// Teclas: 1 a 6 cambian de pantalla, 0 abre Ajustes y / busca
document.addEventListener('keydown',e=>{
  if(e.ctrlKey||e.metaKey||e.altKey||document.querySelector('dialog[open]')||/^(INPUT|SELECT|TEXTAREA)$/.test(document.activeElement.tagName))return;
  const b=document.querySelectorAll('.tabs button')[+e.key-1];
  if(e.key==='6')$('gsi').click();
  else if(/^[1-5]$/.test(e.key)&&b){scrollTo(0,0);setView(b.dataset.v)}
  else if(e.key==='0')$('cfg').click();
  else if(e.key==='/'){e.preventDefault();if(view==='items')return $('hq').focus();if(view!=='draft')setView('draft');abreSlot(st.e.length<5?'e':'a')}
});
document.querySelectorAll('.tabs button').forEach((b,i)=>{b.title=`${b.textContent.trim()} (tecla ${i+1})`});

// --- Avisos por voz: solo el reloj de la partida y tu propio oro ---
// id, nombre, detalle, encendido, primera vez, cada cuánto, última, segundos antes, qué dice
const AV=[
  ['agua','Runas de agua','2:00 y 4:00',1,120,120,240,20,'runas de agua'],
  ['poder','Runas de poder','Desde 6:00, cada 2 min, hasta 20:00',1,360,120,1200,20,'runa de poder'],
  ['oro','Runas de oro (bounty)','Cada 4 min, hasta 28:00',1,240,240,1680,20,'runas de oro'],
  ['sab','Sabiduría','Cada 7 min, con 30 segundos de anticipación',1,420,420,2520,30,'sabiduría'],
  ['stack','Stack','Cada minuto, de 1:55 a 14:55',1,115,60,895,15,'stack'],
  ['torm','Tormentor','El primero, a los 15:00, un minuto antes',1,900,900,900,60,'Tormentor'],
  ['loto','Lotos','Cada 3 min, hasta 18:00',0,180,180,1080,20,'lotos'],
  ['neu','Items neutrales','Cuando abre cada nivel: 15:00, 30:00 y 50:00',1,900,900,1800,20,'nuevo nivel de items neutrales'],
  ['neu4','Items neutrales','',1,3000,3000,3000,20,'último nivel de items neutrales'],
  ['cata','Catapulta','Cada 5 min; desde 30:00, cada 2:30',1,300,300,1500,20,'oleada con catapulta'],
  ['cata2','Catapulta','',1,1800,150,36000,20,'oleada con catapulta'],
  ['noche','Noche','Cada 5 minutos: noche a los 5:00, día a los 10:00…',1,300,600,36000,20,'llega la noche'],
  ['dia','Día','',1,600,600,36000,20,'llega el día']];
const DE={dia:'noche',neu4:'neu',cata2:'cata'}; // estos comparten el interruptor de otro
const CERCA={stack:20,cata:45,cata2:45,neu:120,neu4:120}; // en pantalla solo salen cuando ya casi tocan
const RUNA={agua:240,poder:36e3,oro:36e3,sab:36e3}; // sus contadores salen siempre; los límites de arriba son de la voz
// Los mismos símbolos que dibuja overlay.py: [color, dibujo de 128 x 128]
const SIMB={
  agua:['#4FA9E8','<path fill="#4FA9E8" d="M64 6C78 34 102 54 102 80a38 38 0 0 1-76 0C26 54 50 34 64 6z"/><path fill="#2F7FC0" d="M64 118a38 38 0 0 0 38-38c0-8-2-15-6-22 0 34-20 50-54 50 6 6 14 10 22 10z"/><ellipse fill="#CDEBFF" cx="50" cy="78" rx="8" ry="14" transform="rotate(18 50 78)"/>'],
  poder:['#E0684C','<path fill="#D9573F" d="M64 6l46 36-14 70H32L18 42z"/><path fill="#A93A2B" d="M110 42L96 112H64V98l26-36z"/><path fill="#FFD9A0" d="M64 26l26 36-26 36-26-36z"/><path fill="#FFF3DC" d="M64 26v72L38 62z"/>'],
  oro:['#FFC94A','<circle cx="64" cy="64" r="56" fill="#C98A1B"/><circle cx="64" cy="61" r="53" fill="#F0B338"/><circle cx="64" cy="61" r="40" fill="#FFE08A"/><path fill="#B87514" d="M64 34l21 27-21 27-21-27z"/><path fill="#E0A032" d="M64 34v54L43 61z"/>'],
  sab:['#A98BF0','<path fill="#A98BF0" d="M64 4l16 44 44 16-44 16-16 44-16-44L4 64l44-16z"/><path fill="#7F5FD0" d="M64 124l16-44 44-16H64z"/><circle cx="64" cy="64" r="13" fill="#F1EAFF"/>'],
  stack:['#5DB985','<path fill="#3E8F62" d="M64 66l52 26-52 26-52-26z"/><path fill="#5DB985" d="M64 38l52 26-52 26-52-26z"/><path fill="#A5E8BF" d="M64 10l52 26-52 26-52-26z"/>'],
  torm:['#58C7C9','<path fill="#BDF3F0" d="M64 8l48 26-48 26-48-26z"/><path fill="#2F9AA0" d="M16 34l48 26v60L16 92z"/><path fill="#58C7C9" d="M112 34L64 60v60l48-28z"/>'],
  loto:['#EE8DB6','<g transform="translate(64 108)"><g fill="#D9659A"><ellipse rx="17" ry="42" cy="-42" transform="rotate(-68)"/><ellipse rx="17" ry="42" cy="-42" transform="rotate(68)"/></g><g fill="#EE8DB6"><ellipse rx="17" ry="44" cy="-44" transform="rotate(-35)"/><ellipse rx="17" ry="44" cy="-44" transform="rotate(35)"/></g><ellipse rx="17" ry="46" cy="-46" fill="#FFC4DA"/></g>'],
  noche:['#8F9EE8','<path fill="#B9C4F5" d="M74 14a52 52 0 1 0 38 74A46 46 0 0 1 74 14z"/><path fill="#E8ECFF" d="M98 22l4 11 11 4-11 4-4 11-4-11-11-4 11-4z"/>'],
  dia:['#FFC857','<path stroke="#FFC857" stroke-width="11" stroke-linecap="round" d="M64 10v108M10 64h108M26 26l76 76M102 26l-76 76"/><circle cx="64" cy="64" r="34" fill="#FFDF8E" stroke="#251F2E" stroke-width="5"/>'],
  rec:['#7ED6A2','<path fill="none" stroke="#7ED6A2" stroke-width="17" d="M88 32a42 42 0 1 1-50 2"/><path fill="#7ED6A2" d="M64 2l46 24-42 36z"/>']};
Object.assign(SIMB,{
  neu:['#5DB985','<path fill="#2F7D4F" d="M64 6l50 29v58l-50 29-50-29V35z"/><path fill="#9BE28A" d="M64 22c26 18 34 36 34 46 0 20-16 32-34 38-18-6-34-18-34-38 0-10 8-28 34-46z"/><path stroke="#2F7D4F" stroke-width="6" stroke-linecap="round" fill="none" d="M64 38v64M64 64l16-14M64 82l18-14M64 72L48 58"/>'],
  cata:['#D8A25E','<path stroke="#D8A25E" stroke-width="13" stroke-linecap="round" d="M26 90l72-58"/><circle cx="102" cy="28" r="16" fill="#C9D3DA"/><path fill="#9A6A34" d="M14 82h100l-8 18H22z"/><g fill="#E6BC80"><circle cx="36" cy="104" r="17"/><circle cx="92" cy="104" r="17"/></g><g fill="#6B4720"><circle cx="36" cy="104" r="7"/><circle cx="92" cy="104" r="7"/></g>'],
  rosh:['#E0684C','<path fill="#E8D9B5" d="M8 8c6 22 16 34 38 34L30 64C12 52 4 30 8 8zM120 8c-6 22-16 34-38 34l16 22c18-12 26-34 22-56z"/><path fill="#C4573B" d="M36 34h56l12 38-24 46H48L24 72z"/><path fill="#93382A" d="M64 34h28l12 38-24 46H64z"/><path fill="#FFE08A" d="M34 62l24 10-18 8zM94 62L70 72l18 8z"/><path fill="#4A1A12" d="M48 94h32l-16 16z"/>'],
  alijo:['#D8A25E','<path fill="#9A6A34" d="M14 56h100v52H14z"/><path fill="#C48A48" d="M14 56c0-24 12-36 50-36s50 12 50 36z"/><path fill="#FFD98A" d="M54 48h20v26H54z"/><path fill="#6B4720" d="M60 58h8v9h-8zM14 54h40v5H14zM74 54h40v5H74z"/>']});
SIMB.neu4=SIMB.neu;SIMB.cata2=SIMB.cata;
const simb=k=>SIMB[k]?`<svg class="sb" viewBox="0 0 128 128" aria-hidden="true">${SIMB[k][1]}</svg>`:/^(items|abilities)\//.test(k)?`<img class="sb" src="${esc(picD(k))}" alt="" onerror="this.style.visibility='hidden'">`:'';
const BB=1500; // recompra: desde el minuto 25
let av=S.get('avisos',{on:false,vol:80,no:{},si:{}}),reloj=null,avUlt=null,rec={falta:0,listo:true,t:0},compra={k:null,falta:false,ok:0,dichos:{}},avPoll=0,voz=null;
const avVe=x=>{const k=DE[x[0]]||x[0];return av.si[k]||(x[3]&&!av.no[k])};
const mmss=t=>{const s=Math.abs(Math.floor(t));return (t<0?'-':'')+Math.floor(s/60)+':'+String(s%60).padStart(2,'0')};
// El reloj sigue corriendo entre un dato de Dota y el siguiente, salvo en pausa
const hora=()=>reloj?reloj.c+(reloj.p?0:Math.min(15,(performance.now()-reloj.t)/1000)):null;
const tocada=()=>!navigator.userActivation||navigator.userActivation.hasBeenActive; // sin un toque, el navegador no deja sonar
// Primero que suene natural (Edge trae voces "Natural"; Chrome, las de Google) y después el acento
const vNat=v=>/natural|neural|premium|enhanced|mejorada/i.test(v.name)?2:/google/i.test(v.name)?1:0;
const vAcento=v=>{const i=['es-co','es-mx','es-us','es-419'].indexOf((v.lang||'').replace('_','-').toLowerCase());return i<0?9:i};
const vNombre=v=>{const n=(v.name||'Voz').replace(/^Microsoft /,'').replace(/ Online \(Natural\)/,'').replace(/ - .*$/,'');let r='';try{r=new Intl.DisplayNames('es',{type:'region'}).of((v.lang.split(/[-_]/)[1]||'').toUpperCase())}catch(e){}return n+(r&&!/google/i.test(n)?' · '+r:'')+(vNat(v)===2?' (natural)':'')};
let voces=[];
function eligeVoz(){
  voces=(window.speechSynthesis?speechSynthesis.getVoices():[]).filter(v=>/^es/i.test(v.lang)).sort((a,b)=>vNat(b)-vNat(a)||vAcento(a)-vAcento(b));
  voz=voces.find(v=>av.voz&&v.name===av.voz)||voces[0]||null;
  const h=voces.map(v=>`<option value="${esc(v.name||'')}"${v===voz?' selected':''}>${esc(vNombre(v))}</option>`).join('');
  if($('avZ').dataset.k!==h){$('avZ').innerHTML=h;$('avZ').dataset.k=h}
  $('avZl').hidden=!voces.length;$('avZn').hidden=!voces.length||voces.some(v=>vNat(v)===2);
}
if(window.speechSynthesis){eligeVoz();speechSynthesis.addEventListener('voiceschanged',eligeVoz)}
let dicho=null,ac=null;
function pito(){
  try{ac=ac||new AudioContext();ac.resume();const o=ac.createOscillator(),g=ac.createGain();o.frequency.value=880;g.gain.value=av.vol/400;o.connect(g).connect(ac.destination);o.start();o.stop(ac.currentTime+.25)}catch(e){}
}
// La voz natural tarda en arrancar: se mide cada vez y el aviso sale antes, para que el número sea cierto cuando lo oyes
const demora=()=>{const l=S.get('demora',{})[voz&&voz.name];return Math.min(3,typeof l==='number'?l:voz&&!voz.localService?.8:.2)+.4};
let hablo=0,rotas={},cola=[]; // última señal de vida de la voz, y las que se trabaron hace poco
function decir(t,v=voz){
  const s=window.speechSynthesis,local=()=>voces.find(x=>x.localService&&x!==v);
  if(!s||!s.getVoices().length)return pito();
  if(v&&performance.now()<(rotas[v.name]||0)&&local())v=local();
  if((s.speaking||s.pending)&&performance.now()-hablo>12e3)s.cancel(); // quedó trabada con algo de antes
  if(s.paused)s.resume();
  const libre=!s.speaking&&!s.pending,t0=performance.now(),d=dicho=new SpeechSynthesisUtterance(t);d.lang=v?v.lang:'es';if(v)d.voice=v;d.volume=av.vol/100;d.t0=t0;d.rate=v&&vNat(v)?1:1.05;
  if(libre)hablo=t0;
  let fin=false;const yo={t,t0};cola=cola.filter(x=>t0-x.t0<15e3);cola.push(yo);const sale=()=>{cola=cola.filter(x=>x!==yo)};
  const otra=()=>{if(fin)return;fin=true;const l=v&&!v.localService&&local();l?decir(t,l):pito()};
  d.onend=()=>{fin=true;sale();hablo=performance.now()};
  // Las voces naturales necesitan internet: si falla, lo dice una del equipo
  d.onerror=e=>{sale();if(['canceled','interrupted','not-allowed'].includes(e.error))fin=true;else otra()};
  d.onstart=()=>{
    fin=true;sale();hablo=performance.now();const x=(hablo-t0)/1000,m=S.get('demora',{}),y=m[v&&v.name];
    if(v&&libre&&x<6){m[v.name]=typeof y==='number'?y*.6+x*.4:x;S.set('demora',m)}
  };
  s.speak(d);
  // A veces la voz de internet no arranca ni da error, y con ella se callan todas las siguientes
  if(libre)setTimeout(()=>{
    if(fin)return;
    const ya=performance.now(),q=cola;cola=[];fin=true;if(v)rotas[v.name]=ya+3e5;s.cancel();
    const l=v&&!v.localService&&local();if(!l)return pito();
    // se repite lo que quedó sin decir, con los segundos que de verdad faltan
    for(const x of q){const r=Math.round((ya-x.t0)/1000);decir(x.t.replace(/En (\d+) segundos/g,(m,n)=>`En ${Math.max(1,n-r)} segundos`),l)}
  },4000);
}
// Tras recargar, el navegador no deja sonar nada hasta que toques la página
const muda=()=>av.on&&!tocada();
function avisoMuda(){$('muda').hidden=!muda()}
for(const ev of ['pointerup','keyup'])addEventListener(ev,()=>{if(!$('muda').hidden){avisoMuda();if($('muda').hidden)decir('Voz lista')}});
const junta=l=>l.length<2?l.join(''):l.slice(0,-1).join(', ')+' y '+l[l.length-1];
// Lo que hay que decir entre dos momentos del reloj, juntando lo que coincide
function avisosEntre(a,b){
  const m={};
  for(const x of AV)if(avVe(x))for(let t=x[4];t<=x[6];t+=x[5])if(t-x[7]>a&&t-x[7]<=b)(m[t]=m[t]||[]).push(x[8]);
  let dura=0; // lo que tarda en decir las frases de antes; el número va primero, que es lo que corre
  return Object.entries(m).sort((p,q)=>p[0]-q[0]).map(([t,l])=>{const n=Math.max(1,Math.round(t-b-dura)),f=`En ${n>55?'un minuto':n+' segundos'}, ${junta(l)}`;dura+=f.length*.07+.4;return f}).join('. ');
}
const recFalta=()=>reloj&&reloj.bb>0&&!(reloj.cd>0)&&reloj.g!==null?reloj.bb-reloj.g:null;
// Cuando juntas el oro de tu próximo item: una vez por item, y solo si se mantiene unos segundos
function alcanza(c){
  if(av.no.item||c<0)return '';
  const x=proximo(),g=x&&progress(x.key);if(!g||g.have)return '';
  if(compra.k!==x.key){
    if(compra.nueva&&!g.left)compra.dichos[x.key]=1; // al abrir la página ya te alcanzaba: no es novedad
    Object.assign(compra,{k:x.key,ok:0,nueva:false});
  }
  if(g.left){compra.ok=0;return ''}
  if(compra.dichos[x.key]||++compra.ok<3)return '';
  compra.dichos[x.key]=1;
  const resto=live.gold-Math.max(0,(x.it.cost||0)-g.pieces),b=reloj&&reloj.bb>0&&!(reloj.cd>0)&&c>=BB&&live.gold>=reloj.bb&&resto<reloj.bb;
  return `Ya te alcanza para ${x.it.dname||x.key}${b?', pero te quedas sin recompra':''}`;
}
// Tu ulti: solo se anuncia si tuvo una recarga larga; las cortas serían ruido
let ul=null,sinUlti=false;
const ulFalta=()=>ul?Math.max(0,ul.cd-(reloj&&reloj.p?0:(performance.now()-ul.t)/1000)):0;
function ultiDe(s){
  const u=s.ulti;if(!u||!reloj){ul=null;return}
  const otra=!ul||ul.n!==u[0]||ul.id!==s.match_id,cd=u[1]?Math.max(0,u[1]-(s.paused?0:s.age||0)):0;
  ul={n:u[0],id:s.match_id,cd,t:performance.now(),max:otra?cd:Math.max(ul.max,cd)};
}
function ultiLista(){
  if(!ul||ul.max<30||av.no.ulti||ulFalta()>demora())return '';
  ul.max=0;return 'Tu ulti está lista';
}
// Items con recarga larga, TP y wards
const recargaLarga=k=>/blink$/.test(k)?12:40;
let cds={},tpF=null,tpDicho=-999,wd=null;
const quedan=x=>Math.max(0,x.cd-(reloj&&reloj.p?0:(performance.now()-x.t)/1000));
function cosasDe(s){
  if(!reloj){cds={};tpF=wd=null;tpDicho=-999;return}
  const v={},paso=s.paused?0:s.age||0,mide=(x,cd)=>{cd=cd?Math.max(0,cd-paso):0;return {id:s.match_id,cd,t:performance.now(),max:x&&x.id===s.match_id?Math.max(x.max,cd):cd}};
  for(const [k,cd] of s.recargas||[])v[k]=mide(cds[k],cd);
  cds=v;wd=typeof s.wards==='number'?mide(wd,s.wards):null;
  const c=hora();if(s.tp===0&&s.vivo!==false&&c>=120){if(tpF===null||c<tpF)tpF=c}else tpF=null;
  if(c<tpDicho)tpDicho=-999;
}
// Roshan, alijo, recompra y varita
let ros=null,alij={l:[],s:0},vari=0,al={};
const nuevasDe=s=>{ros=reloj?s.roshan||null:null;alij=reloj?{l:s.alijo||[],s:s.alijo_s||0}:{l:[],s:0};vari=reloj?s.varita||0:0};
const olvidado=()=>!av.no.alijo&&alij.l.length>0&&alij.s>=45&&est.vivo!==false;
const conVarita=()=>!av.no.vari&&vari>=8&&est.vivo!==false&&typeof est.vida==='number'&&est.vida<=35;
function roshVoz(a,b){ // lo que cae entre dos momentos del reloj
  if(!ros||av.no.rosh)return '';
  const en=t=>t>a&&t<=b;
  return [[ros.vence&&ros.vence-60,'Al Aegis le queda un minuto'],[ros.desde-30,'En 30 segundos puede aparecer Roshan'],[ros.hasta,'Roshan ya está vivo']].filter(([t])=>t&&en(t)).map(x=>x[1]).join('. ');
}
function nuevas(c,f){
  const t=[];
  if(conVarita()&&c-(al.vari??-99)>=45){al.vari=c;t.push('Usa la varita')}
  if(reloj.cd>0)al.cd=1;else if(al.cd&&f!==null&&f<=0){al.cd=0;if(!av.no.recl)t.push('Recompra lista')}
  if(olvidado()&&c-(al.alijo??-999)>=180){al.alijo=c;t.push('Tienes items en el alijo')}
  return t.join('. ');
}
let rosMal=0; // hasta cuándo se muestra que el botón no funcionó
// Calla lo que se está diciendo y lo devuelve, con los segundos al día, para repetirlo después de la varita
function corta(){
  const s=window.speechSynthesis;if(!s||!(s.speaking||s.pending)||!dicho)return '';
  const x=dicho,p=Math.round((performance.now()-x.t0)/1000);s.cancel();
  return p>5?'':x.text.replace(/En (\d+) segundos/g,(_,n)=>`En ${Math.max(1,n-p)} segundos`);
}
async function roshan(que){
  let ok=false;try{ok=(await post('gsi/roshan',{que,match_id:gsiUlt&&gsiUlt.match_id||''})).ok}catch(e){}
  rosMal=ok?0:Date.now()+4000;if(ok)await pollGsi();renderAv();
}
const conWards=()=>!av.no.wards&&(!!av.si.wards||+pos>=4);
const recargando=()=>Object.entries(cds).filter(([k,x])=>x.max>=recargaLarga(k)&&quedan(x)>0).map(([k])=>k);
function cosas(c){
  const o=[];
  for(const [k,x] of Object.entries(cds))if(x.max>=recargaLarga(k)&&quedan(x)<=demora()){x.max=0;if(!av.no.cds)o.push((IT[k]||{}).dname||k.replace(/_/g,' '))}
  const t=o.length?[junta(o)+(o.length>1?' disponibles':' disponible')]:[];
  if(tpF!==null&&!av.no.tp&&c-tpF>=20&&c-tpDicho>=240){tpDicho=c;t.push('No llevas TP')}
  if(wd&&wd.max>0&&quedan(wd)<=0){wd.max=0;if(conWards())t.push('Ya hay wards en la tienda')}
  return t.join('. ');
}
// --- Consejos: uno a la vez, con lo que Dota dice de ti y los héroes del draft. De los rivales no se sabe nada en
// vivo: sus items son un promedio de cuándo se compran.
const PICO={blink:'No te quedes adelante',black_king_bar:'Tus hechizos pueden fallarle',invis_sword:'Lleva dust o centinelas',silver_edge:'Lleva dust o centinelas',radiance:'Evita peleas largas',orchid:'Te puede silenciar',bloodthorn:'Te puede silenciar',sheepstick:'Te puede dejar sin responder',desolator:'Cuida tus torres'};
const PELEA=['blink','overwhelming_blink','swift_blink','arcane_blink','black_king_bar'];
const DEF=['black_king_bar','pipe','eternal_shroud','glimmer_cape','sphere','lotus_orb','manta','cyclone','ghost','heavens_halberd','shivas_guard','crimson_guard','blade_mail'];
let est={},tip=null,tips={},tipCarga=false;
const tipNuevo=()=>{tip=null;tips={ult:-999,k:{},riesgo:null,listo:null}};tipNuevo();
async function cargaConsejos(){ // de a uno, para no saturar OpenDota
  if(tipCarga||!own||(Object.keys(IT).length&&pop[own]&&st.e.every(e=>tiempos[e])))return;
  tipCarga=true;
  try{await loadItemsMeta();if(!pop[own])await loadPop(own);for(const e of [...st.e])if(!tiempos[e]){await loadTiempos(e);await new Promise(r=>setTimeout(r,1200))}}catch(e){}
  setTimeout(()=>{tipCarga=false},2e4);
}
const CORTO={blink:'Blink',black_king_bar:'BKB',monkey_king_bar:'MKB',heavens_halberd:'Halberd',shivas_guard:'Shiva',silver_edge:'Silver Edge',cyclone:'Eul',sheepstick:'Hex',sphere:'Linken',radiance:'Radiance',eye_of_skadi:'Skadi',skadi:'Skadi'};
const nomIt=k=>CORTO[k]||(IT[k]||{}).dname||k.replace(/_/g,' '),icoIt=k=>ico((IT[k]||{}).img);
function candidato(c){
  const hace=(k,s)=>c-(tips.k[k]??-9999)>=s,vivo=est.vivo!==false,x=proximo(),px=x&&progress(x.key);
  // 1. Oro que se puede perder, sin recompra y sin estar por completar un item
  const oro=est.inseguro??(reloj.g||0),sin=reloj.bb>0&&(reloj.cd>0||reloj.g<reloj.bb);
  if(vivo&&c>=900&&sin&&oro>=1500&&!(px&&px.left>0&&px.left<=600)){
    if(tips.riesgo===null)tips.riesgo=c;
    if(c-tips.riesgo>=8&&hace('riesgo',300)){const n=num(Math.floor(oro/100)*100);return {k:'riesgo',t:`${n} de oro sin gastar`,d:px&&!px.left?`Compra ${nomIt(x.key)} antes de pelear`:'Sin recompra: compra algo ya',i:px&&!px.left?icoIt(x.key):'',voz:`Tienes ${n} de oro sin gastar y no tienes recompra. Compra antes de pelear`}}
  }else tips.riesgo=null;
  // 2. Un rival llega al minuto en que la mitad de los que compran ese item ya lo tiene
  let p=null;
  if(c>=360)for(const e of st.e){
    const r=ruta(e),top=Math.max(1,...r.map(y=>y.g));
    for(const y of r)if(PICO[y.key]&&y.g>=top*.45&&c>=y.mid&&c<y.mid+150&&!tips.k[`p${e}${y.key}`]&&(!p||y.g/top>p.v))p={v:y.g/top,e,y};
  }
  if(p){const h=by[p.e].localized_name,n=nomIt(p.y.key);return {k:`p${p.e}${p.y.key}`,t:`${h}: ¿ya tiene ${n}?`,d:PICO[p.y.key],i:icoIt(p.y.key),voz:`${h} ya suele tener ${n}. ${PICO[p.y.key]}`}}
  // 3. Al caer la noche, según quién la aprovecha
  const n=Math.floor(c/600);
  if(vivo&&c%600>=300&&c%600<345&&n<4&&!tips.k['n'+n]){
    const inv=n<2&&st.e.find(e=>(TH[e]||[]).some(z=>z[0]==='inv'&&z[1]>=2)),e=st.e.includes(60)?60:inv;
    if(e){const h=by[e].localized_name;return {k:'n'+n,t:`De noche, ojo con ${h}`,d:e===60?'No vayas solo':'No vayas solo y lleva dust',i:ico(by[e].img),voz:`De noche, ojo con ${h}. No vayas solo`}}
  }
  // 4. Ulti, item de pelea, vida y maná listos a la vez
  const its=PELEA.filter(k=>cds[k]&&quedan(cds[k])<=0),listo=vivo&&c>=360&&ul&&ulFalta()<=0&&est.ok!==false&&(est.mana??100)>=60&&(est.vida??100)>=70;
  if(!listo)tips.listo=null;else if(tips.listo===null)tips.listo=c;
  if(listo&&c-tips.listo>=3&&c-tips.listo<60&&hace('listo',360)&&(its.length||ul.max>=60))return {k:'listo',t:'Listo para pelear',d:`Tienes ${junta(['ulti',...its.slice(0,2).map(nomIt),...(its.length>1?[]:['maná'])])}`,i:'abilities/'+ul.n,voz:''};
  // 5. Un item contra ellos, antes que el que sigue en tu ruta
  if(c>=600&&x&&px&&!px.have&&px.pieces<(x.it.cost||1)*.3&&hace('compra',420)){
    const muere=est.muertes>=4&&est.muertes/(c/60)>=.28,l=counters(own).filter(y=>y.u>=.08&&y.s>=3&&!tiene(y.key)&&!tips.k['c'+y.key]);
    const y=muere?l.find(y=>DEF.includes(y.key)):l[0]&&!l.some(z=>z.key===x.key)?l[0]:null;
    if(y&&(muere||y.key!==x.key))return {k:'c'+y.key,g:'compra',t:muere?`Mueres mucho: ${nomIt(y.key)}`:`${nomIt(y.key)} antes que ${nomIt(x.key)}`,d:`Sirve contra ${NEED[y.tag][0]}`,i:icoIt(y.key),voz:''};
  }
  return null;
}
// Lo que hay que decir, o '' . Nunca encima de un aviso de reloj y con dos minutos
// entre uno y otro; solo uno importante (con voz) puede salir antes, si el último fue de los menores
function consejo(c,z,ocupada){
  if(av.no.tips){tip=null;return ''}
  if(tip&&c-tip.c>25)tip=null;
  if(c<0||reloj.p||!own)return '';
  cargaConsejos();
  if(!Object.keys(IT).length)return '';
  const y=candidato(c);
  if(!y||c-tips.ult<(y.voz&&!tips.voz?30:120)||ocupada||avisosEntre(z,z+7)||(window.speechSynthesis&&speechSynthesis.speaking))return '';
  tips.ult=tips.k[y.k]=c;tips.voz=!!y.voz;if(y.g)tips.k[y.g]=c;tip={...y,c};
  return y.voz;
}
function avisar(todo=true){
  const c=hora();
  if(c===null){avUlt=null;tip=null;return}
  const z=c+(reloj.p?0:demora());
  if(avUlt===null||z<avUlt-5||z>avUlt+30){avUlt=z;rec={falta:0,listo:true,t:-999};compra={k:null,falta:false,ok:0,dichos:{},nueva:true};al={};tipNuevo();return} // partida nueva o página recién abierta
  const f=recFalta(),de=Math.max(avUlt,z-6);let t=[avisosEntre(de,z),roshVoz(de,z)].filter(Boolean).join('. ');avUlt=Math.max(avUlt,z);
  const nu=av.on&&todo?nuevas(c,f):'';if(nu)t=[nu,nu.startsWith('Usa')?corta():'',t].filter(Boolean).join('. '); // la varita no espera
  if(todo&&c>=BB&&f!==null&&!av.no.rec){
    if(f<=0){rec.falta=0;rec.listo=true}
    else if(!rec.falta)rec.falta=c;
    else if(rec.listo&&c-rec.falta>=4&&c-rec.t>=180){rec.listo=false;rec.t=c;t+=(t?'. ':'')+`Sin oro para recompra. Te faltan ${Math.ceil(f/10)*10}`}
  }
  const uu=av.on&&todo?ultiLista():'';if(uu)t+=(t?'. ':'')+uu;
  const co=av.on&&todo?cosas(c):'';if(co)t+=(t?'. ':'')+co;
  const y=av.on&&todo?alcanza(c):'';if(y)t+=(t?'. ':'')+y;
  const co2=todo?consejo(c,z,!!t):'';if(co2)t=co2;
  if(t&&av.on){decir(t);$('avT').dataset.u=t}
}
function enEspera(){ // antes de la partida: si todo está listo, y cómo arreglar lo que no
  const s=gsiUlt||{},P=window.PROGRAMA,f=(ok,n,d,b)=>`<div><i class="pt ${ok?'ok':''}"></i><span><b>${n}</b>${d}</span>${b}</div>`;
  return `<h2>Esperando tu partida</h2><p>Esta pantalla se abre sola cuando empieza.</p><div class="espera">${f(s.connected,s.connected?'Dota está conectado':'Dota no está conectado',s.connected?'Listo para empezar.':'Abre Dota 2, o revisa qué falta.',s.connected?'':'<button data-ve="estado">Revisar</button>')}${f(av.on,av.on?'Avisos por voz encendidos':'Avisos por voz apagados','Runas, objetivos y recompra, en voz alta.',av.on?'<button data-ve="voz">Probar</button>':'<button class="pri" data-ve="on">Encender</button>')}${P&&!P.overlay?'':f(s.overlay,s.overlay?'Overlay listo':'Overlay apagado','Lo próximo, encima del juego.',s.overlay?'<button data-ovp>Ver ejemplo</button>':'')}</div>`;
}
$('vAvisos').addEventListener('click',e=>{const d=e.target.closest('[data-ir=ruta]');if(d){const h=delPlan();scrollTo(0,0);setView('items');if(h)showItems(h.id);return}const b=e.target.closest('[data-ve]');if(!b)return;({inicio:()=>{scrollTo(0,0);setView('inicio')},estado:()=>setView('estado'),voz:()=>$('avP').click(),on:()=>$('avOn').click()})[b.dataset.ve]()});
function renderAv(){
  const c=hora(),tk=tocada(),h=by[own],num0='<span class="note" style="margin:0">';
  if(!$('avC')||$('avH').dataset.k!==String(own)){$('avH').dataset.k=own;$('avH').innerHTML=`${h?foto(h):''}<div><h2>${h?esc(h.localized_name):'Tu partida'}</h2><small id="avNi"></small></div><div class="dato o"><b id="avOr"></b><small>Oro</small></div><div class="dato"><b id="avC"></b><small>Reloj</small></div>`}
  $('avC').textContent=c===null?'--:--':mmss(c);$('avOr').textContent=reloj&&reloj.g!==null&&reloj.g!==undefined?num(reloj.g):'–';
  $('avNi').textContent=[nivel?'Nivel '+nivel:'',POS[pos]&&POS[pos][1]&&POS[pos][1].length===1?POS[pos][0]:''].filter(Boolean).join(', ');
  $('avOn').textContent=av.on?'Silenciar avisos':'Activar avisos por voz';$('avOn').setAttribute('aria-pressed',av.on);
  $('avT').textContent=av.on&&!tk?'Toca cualquier parte de la página para que pueda sonar.':c===null?(av.on?'Avisos activados: empiezan solos con la partida.':'Te digo en voz alta las runas, cuándo stackear y si te quedas sin recompra.'):reloj.p?'Partida en pausa.':av.on?($('avT').dataset.u?'Último aviso: '+$('avT').dataset.u:'Avisos activados.'):'Los avisos por voz están apagados.';
  const l=[];
  if(c!==null)for(const x of AV)if(avVe(x)||RUNA[x[0]]){const fin=RUNA[x[0]]||x[6];let t=x[4];while(t<Math.floor(c)&&t<=fin)t+=x[5];if(t<=fin&&(!CERCA[x[0]]||t-c<=CERCA[x[0]])&&!(x[0]==='noche'&&c>300&&Math.floor(c/300)%2)&&!(x[0]==='dia'&&Math.floor(c/300)%2===0))l.push([t,x[1],x[0]])}
  l.sort((a,b)=>a[0]-b[0]);
  const g=l.shift(),jun=g?l.filter(x=>x[0]===g[0]):[];for(const x of jun)l.splice(l.indexOf(x),1); // lo que cae a la vez, junto
  $('avG').className=g&&c!==null&&g[0]-Math.floor(c)<=30?'urge':'';
  $('avG').style.setProperty('--k',g&&c!==null?SIMB[g[2]][0]:'#2C7F8A');
  $('vAvisos').classList.toggle('sin',c===null);
  pinta($('avG'),c===null?enEspera():g?`<strong>${mmss(g[0]-Math.floor(c))}</strong><div class="junta">${[g,...jun].map(x=>`<span>${simb(x[2])}${esc(x[1])}</span>`).join('')}</div>`:'<p>Ya no quedan avisos de reloj. Cuida tu recompra.</p>');
  $('avN').innerHTML=l.map(([t,n,k])=>`<div class="${t-c<=30?'y':''}">${simb(k)}<span>${esc(n)}</span><b>${mmss(t-Math.floor(c))}</b></div>`).join('');
  const f=c===null?null:recFalta(),B=$('avB');
  B.hidden=c===null;B.style.setProperty('--b',f===null?'var(--line)':f>0?'var(--acc)':'var(--al)');
  B.innerHTML=c===null?'':simb('rec')+'<span>'+(reloj.cd>0?`Recompra lista en ${mmss(reloj.cd)}`:f===null?'Dota todavía no manda el costo de la recompra.':f>0?`Recompra: te faltan <b>${num(f)}</b>`:`<b>Recompra lista</b>. Te sobran ${num(-f)}`)+'</span>';
  const uf=Math.ceil(ulFalta()),U=$('avU');U.hidden=!ul&&!sinUlti;U.style.setProperty('--b',ul&&!uf?'var(--al)':'var(--line)');
  const UH=ul?`<img src="${esc(picD('abilities/'+ul.n,ul.n.split('_').slice(1).join(' ')))}" alt="" onerror="this.style.visibility='hidden'"><div>${uf?`Tu ulti vuelve en <b>${mmss(uf)}</b>`:'<b>Tu ulti está lista</b>'}</div>`:sinUlti?'Para ver tu ulti, descarga otra vez el archivo de Dota (.cfg) y reinicia el juego.':'';
  if(U.dataset.k!==UH){U.innerHTML=UH;U.dataset.k=UH}
  const X=c===null?[]:[...(conVarita()?[['Usa la varita',vari+' cargas',1,'items/magic_wand']]:[]),...(olvidado()?[['En el alijo',alij.l.length===1?'1 item':alij.l.length+' items',1,'alijo']]:[]),...(ros&&!av.no.rosh&&ros.vence&&c<ros.vence?[['Aegis',mmss(ros.vence-Math.floor(c)),ros.vence-c<=60,'items/aegis']]:[]),...recargando().map(k=>[(IT[k]||{}).dname||k.replace(/_/g,' '),mmss(Math.ceil(quedan(cds[k]))),0,'items/'+k]),...(tpF!==null&&!av.no.tp?[['TP','No llevas',1,'items/tpscroll']]:[]),...(wd&&conWards()?[['Wards',quedan(wd)>0?mmss(Math.ceil(quedan(wd))):'Hay',0,'items/ward_observer']]:[])];
  $('avX').hidden=!X.length;$('avX').innerHTML=X.map(([n,v,y,k])=>`<div class="${y?'y':''}">${simb(k)}<span>${esc(n)}</span><b>${v}</b></div>`).join('');
  $('avRo').hidden=c===null||!!av.no.rosh;
  if(c!==null){$('roT').textContent=Date.now()<rosMal?'No se guardó. Toca otra vez.':!ros?'Avísame cuando muera':c<ros.desde?`Puede volver en ${mmss(ros.desde-Math.floor(c))}`:c<ros.hasta?`Quizá ya volvió. Seguro en ${mmss(ros.hasta-Math.floor(c))}`:'Vivo';$('roD').hidden=!ros}
  const K=tip&&c!==null?`${tip.i?`<img src="${esc(picD(tip.i))}" alt="" onerror="this.style.visibility='hidden'">`:''}<div><b>${esc(tip.t)}</b>${esc(tip.d)}</div>`:'';
  if($('avK').dataset.k!==K){$('avK').innerHTML=K;$('avK').dataset.k=K}
  const x=proximo(),rr=x&&x.lo?x:null;
  const I=x?`<img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" onerror="this.style.visibility='hidden'"><div><b>${esc(x.it.dname||x.key)}</b>${progress(x.key).left?`Te faltan ${num(progress(x.key).left)} de oro`:'Te alcanza ya'}${rr?`. Normal: ${cuando(rr)}`:''}${bolsa(x)}</div>`:'';
  if($('avI').dataset.k!==I){$('avI').innerHTML=I;$('avI').dataset.k=I}
  const s=own?toca(own):null,fresco=!!s&&s.nuevo,SH=s?`${s.img?`<img src="${esc(pic(s.img,s.nom))}" alt="" onerror="this.style.visibility='hidden'">`:''}<div>${s.ya?s.hechos?'Tienes un punto: sube':`Nivel ${s.n}, sube`:`En el nivel ${s.n}, sube`}<b>${esc(s.nom)}</b>${s.sig?'Después: '+esc(s.sig):''}</div>`:'';
  if($('avS').dataset.k!==SH){$('avS').innerHTML=SH;$('avS').dataset.k=SH}
  $('avS').classList.toggle('nuevo',fresco);
  const LL=own?habHtml(own,s?s.i:-1,s&&s.hechos):'',LH=LL?`<h2 class="sec">Qué subir con ${esc((h||{}).localized_name||'tu héroe')}</h2>${LL}`:'';
  if($('avL').dataset.k!==LH){$('avL').innerHTML=LH;$('avL').dataset.k=LH}
  const R=own&&pop[own]&&Object.keys(IT).length?rutaHtml(own,x&&x.key):'',RH=R?`<h2 class="sec">Tu ruta con ${esc((h||{}).localized_name||'tu héroe')}</h2>${R}<div class="note">Cuándo lo compra la mitad de la gente, en todas las medallas.</div>`:'';
  if($('avR').dataset.k!==RH){$('avR').innerHTML=RH;$('avR').dataset.k=RH}
  if(c===null&&view==='avisos')renderPlan();
  titular();
}
const UNI=Object.fromEntries([['ulti','<path d="M13 2L5 14h6l-1 8 9-13h-6z"/>'],['item','<path d="M4 8h16l-1 12H5zM8 8a4 4 0 0 1 8 0"/>'],['tips','<path d="M9 18h6M10 21h4M12 3a6 6 0 0 0-4 10c1 1 1 2 1 3h6c0-1 0-2 1-3a6 6 0 0 0-4-10z"/>']].map(([k,d])=>[k,`<svg class="sb li" viewBox="0 0 24 24" aria-hidden="true">${d}</svg>`]));
const FILAS=[...AV.filter(x=>!DE[x[0]]).map(x=>[x[0],x[0]==='noche'?'Noche y día':x[1],x[2],avVe(x)]),['rec','Oro para recompra','Desde el minuto 25, si dejas de tener lo que cuesta',!av.no.rec],['recl','Recompra lista','Cuando termina su enfriamiento y tienes el oro',!av.no.recl],['rosh','Roshan y Aegis','Cuando vence el Aegis y cuándo puede volver Roshan',!av.no.rosh],['alijo','Alijo','Si dejas items en la base 45 segundos o más',!av.no.alijo],['vari','Varita','Con poca vida y 8 cargas o más',!av.no.vari],['ulti','Tu ulti','Cuando vuelve a estar lista, si tarda 30 segundos o más',!av.no.ulti],['cds','Tus items','Cuando vuelven Blink, BKB y otros de recarga larga',!av.no.cds],['tp','TP','Si pasas 20 segundos sin llevar uno',!av.no.tp],['wards','Wards','Cuando vuelve a haber en la tienda, si juegas de support',!av.no.wards],['item','Tu próximo item','Cuando ya tienes el oro para comprarlo',!av.no.item],['tips','Consejos','Pocos y cortos: oro en riesgo, items de los rivales, noche, pelea y compras',!av.no.tips]];
const GRUPOS=[['En el mapa',['agua','poder','oro','sab','stack','loto','torm','rosh','neu','cata','noche']],['Tu héroe',['ulti','cds','vari','tp','alijo','wards']],['Tu oro y consejos',['item','rec','recl','tips']]];
const avOn=k=>AV.some(x=>x[0]===k)?!!avVe(AV.find(x=>x[0]===k)):!av.no[k],ESEN=['poder','sab','torm','rosh','vari','tp','rec'];
const PRE=[['esen','Solo lo esencial','Runas de poder, sabiduría, Tormentor, Roshan, varita, TP y oro para recompra'],['reco','Recomendado','Casi todo, menos los lotos'],['todo','Todo','También lotos y wards en cualquier posición']];
function preDe(){const on=FILAS.map(f=>f[0]).filter(avOn);return on.length===FILAS.length?'todo':on.length===FILAS.length-1&&!on.includes('loto')?'reco':String([...on].sort())===String([...ESEN].sort())?'esen':''}
function pintaPre(){const y=preDe();pinta($('avPre'),PRE.map(([k,n,d])=>`<button data-pre="${k}" aria-pressed="${y===k}">${n}<small>${d}</small></button>`).join(''))}
$('avPre').addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;const k=b.dataset.pre,ks=FILAS.map(f=>f[0]),de=l=>Object.fromEntries(l.map(x=>[x,1]));
  av.no=k==='esen'?de(ks.filter(x=>!ESEN.includes(x))):{};av.si=k==='esen'?de(ESEN):k==='todo'?de(ks):{};
  S.set('avisos',av);$('avO').querySelectorAll('input').forEach(i=>{i.checked=avOn(i.dataset.a)});pintaPre();document.querySelector(`#avPre [data-pre=${k}]`).focus()});
$('avO').innerHTML=GRUPOS.map(([t,l])=>`<h4>${t}</h4><div class="op">${l.map(k=>FILAS.find(f=>f[0]===k)).map(([k,n,d,on])=>`<label><input type="checkbox" data-a="${k}" ${on?'checked':''}>${simb({ulti:'',cds:'items/blink',tp:'items/tpscroll',wards:'items/ward_observer',recl:'rec',vari:'items/magic_wand'}[k]||k)||UNI[k]}<span>${n}<small>${d}</small></span></label>`).join('')}</div>`).join('');
$('avO').addEventListener('change',e=>{const k=e.target.dataset.a;delete av.no[k];delete av.si[k];(e.target.checked?av.si:av.no)[k]=1;S.set('avisos',av);pintaPre()});
$('roI').innerHTML=simb('rosh');$('roM').addEventListener('click',()=>roshan('murio'));$('roD').addEventListener('click',()=>roshan('deshacer'));
$('avV').value=av.vol;
$('avV').addEventListener('change',e=>{av.vol=+e.target.value;S.set('avisos',av);barraVoz()});
$('avF').checked=!!av.flecha;$('avF').addEventListener('change',e=>{av.flecha=e.target.checked;S.set('avisos',av)});
$('avZ').addEventListener('change',e=>{av.voz=e.target.value;S.set('avisos',av);eligeVoz();if(window.speechSynthesis)speechSynthesis.cancel();decir('En 20 segundos, runas de oro')});
$('avP').addEventListener('click',()=>decir('En 20 segundos, runa de poder y runas de oro'));
$('avOn').addEventListener('click',()=>{av.on=!av.on;S.set('avisos',av);if(av.on)decir('Avisos activados');else if(window.speechSynthesis)speechSynthesis.cancel();renderAv();barraVoz()});
// Con Dota encima, el navegador frena los temporizadores de la página; los de un worker no
let pulso=0,segundo=null;
function latido(){ // cuatro veces por segundo: el reloj; una vez por segundo: lo demás
  const c=hora(),s=c===null?null:Math.floor(c),todo=++pulso%4===0;
  avisar(todo);if(view==='avisos'&&(s!==segundo||s===null&&todo))renderAv();
  segundo=s;if(!todo)return;
  if(document.hidden&&++avPoll%(av.on||ovOn?1:8)===0)pollGsi(true);
}
try{const w=new Worker(URL.createObjectURL(new Blob(['setInterval(()=>postMessage(0),250)'])));w.onmessage=latido}catch(e){setInterval(latido,250)}

// --- Plan: qué comprar y qué pasa en el mapa en los primeros 30 minutos, con el héroe que elijas ---
const ELENCO=['dragon_knight','lina','bounty_hunter','sniper','spirit_breaker']; // si todavía no hay historial
const corto=h=>h.name.replace('npc_dota_hero_','');
const MAPA=[['Runas de río',['agua','poder']],['Runas de oro',['oro']],['Sabiduría',['sab']],['Tormentor',['torm']],['Neutrales',['neu']],['Catapulta',['cata','cata2']]];
let planH=0,inK='',planK='';
// Los que más juegas
function elenco(){
  const l=Object.entries(myGames()).filter(([i])=>by[i]).sort((a,b)=>b[1].g-a[1].g).map(([i])=>by[i]);
  for(const n of ELENCO){if(l.length>=5)break;const h=H.find(h=>corto(h)===n);if(h&&!l.includes(h))l.push(h)}
  return l.slice(0,5);
}
const delPlan=()=>by[planH]||by[st.a.includes(own)?own:0]||elenco()[0];
function barraVoz(){const i=$('ajV');i.setAttribute('aria-checked',av.on);i.textContent=av.on?'Encendidos':'Apagados';if(view==='inicio')renderAhora();$('avV').value=av.vol}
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
  $('avPt').textContent=`Tus primeros 30 minutos con ${h.localized_name}`;
  const k=()=>h.id+'|'+!!(tiempos[h.id]&&Object.keys(IT).length),dibuja=()=>{planK=k();$('inL').innerHTML=tira(h,tiempos[h.id]&&Object.keys(IT).length?ruta(h.id):null)};
  if(planK!==k()){dibuja();cargaRuta(h).then(()=>{if(delPlan()===h)dibuja()})}
}
const cargaRuta=h=>tiempos[h.id]&&Object.keys(IT).length?Promise.resolve():Promise.all([loadItemsMeta(),tiempos[h.id]||loadTiempos(h.id)]).catch(()=>{});
const yaJugado=g=>!!g&&g.win!==null&&!!lastMatch&&String(g.id)===String(lastMatch); // el draft guardado es de la partida que ya terminó
// Lo de arriba en Inicio: qué hacer ahora, con un solo botón principal
function renderAhora(){
  const P=window.PROGRAMA,s=gsiUlt||{},g=HG&&HG[0],n=yaJugado(g)?0:st.a.length+st.e.length,on=!!s.connected,falta=P&&(P.cuenta===null||!P.cfg||!P.opcion)&&!on;
  const [t,d,b,ir,c]=falta?['Termina de conectar Dota','Son cuatro pasos cortos y solo se hace una vez.','Continuar','estado','acc']
    :reloj?['Estás en partida','Tus tiempos, tu oro y qué comprar.','Ver la partida','avisos','al']
    :n&&n<10?[`Draft en curso: ${n} de 10`,'Te digo a quién elegir con lo que ya salió.','Seguir el draft','draft','al']
    :g&&g.win!==null&&by[g.own]&&Date.now()/1000-g.t<7200?[`${g.win?'Ganaste':'Perdiste'} con ${by[g.own].localized_name}`,'Mira tu nota y qué mejorar para la próxima.','Ver mi nota','historial','al']
    :on?['Todo listo. Busca partida','Draftor cambia solo de pantalla cuando empiece el draft.','Abrir el draft','draft','al']
    :['Abre Dota 2 para empezar','Draftor se conecta solo. Mientras tanto puedes practicar un draft.','Practicar un draft','draft','acc'];
  $('inS').style.setProperty('--t',`var(--${c})`);
  pinta($('inS'),`<div><h1>${esc(t)}</h1><p>${d}</p><button class="pri" data-ir="${ir}">${b}</button></div><ul class="lis"><li><b>Dota</b>${on?'<span class="w">Conectado</span>':'<button class="lnk" data-ir="estado">Sin conectar</button>'}</li><li><b>Avisos por voz</b><button class="sw" data-voz role="switch" aria-checked="${av.on}" aria-label="Avisos por voz">${av.on?'Encendidos':'Apagados'}</button></li>${P&&!P.overlay?'':`<li><b>Overlay</b>${s.overlay?'<button class="lnk" data-ovp>Ver ejemplo</button>':'<span>Apagado</span>'}</li>`}</ul>`);
}
for(const e of ['programa','dota'])addEventListener(e,()=>{if(view==='inicio')renderAhora()});
async function renderInicio(){
  const l=elenco(),h=delPlan(),mg=myGames(),n=yaJugado(HG&&HG[0])?0:st.a.length+st.e.length,g=HG&&HG.find(conNota),done=(HG||[]).filter(g=>g.win!==null).slice(0,20);
  if(h&&!l.includes(h))l.unshift(h);
  renderAhora();
  const op=x=>`<option value="${x.id}">${esc(x.localized_name)}</option>`;
  pinta($('inH'),h?`<option value="${h.id}" hidden selected>${esc(h.localized_name)}</option><optgroup label="Los que más juegas">${l.slice(0,5).filter(x=>x!==h).map(op).join('')}</optgroup><optgroup label="Todos">${H.filter(x=>x!==h).map(op).join('')}</optgroup>`:'<option>…</option>');
  pinta($('inP'),Object.entries(POS).map(([k,v])=>`<option value="${k}">${k==='all'?'Cualquier posición':k==='mis'?'Mis posiciones':v[0]}</option>`).join(''));$('inP').value=String(pos);
  const B=H.length&&!n?banList():{l:[],n:0};
  pinta($('inB'),n?`<p class="note">Ya hay un draft con ${n} de 10 héroes.</p>`:B.l.length?B.l.slice(0,3).map(x=>`<button class="cara3" data-he="${x.h.id}">${foto(x.h)}<b>${esc(x.h.localized_name)}</b><span class="x">te quita ${dec(x.baja*100)} puntos</span></button>`).join(''):'<p class="note">Elige tres héroes tuyos y te digo cuáles les ganan.</p><button data-dpool>Elegir mis héroes</button>');
  const compras=()=>{const r=h&&tiempos[h.id]&&Object.keys(IT).length?ruta(h.id):null;if(APP.matches&&h)return pinta($('inC'),`<div class="tira">${tira(h,r)}</div>`);pinta($('inC'),!r?'<p class="note">Cargando…</p>':r.slice(0,3).map(x=>`<div class="cara3 it1"><img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt=""><b>${esc(x.it.dname||x.key)}</b><strong>${cuando(x)}</strong></div>`).join('')||'<p class="note">OpenDota no tiene tiempos para este héroe todavía.</p>')};
  compras();if(h&&!(tiempos[h.id]&&Object.keys(IT).length))cargaRuta(h).then(()=>{if(delPlan()===h)compras()});
  const gan=done.filter(g=>g.win).length;
  pinta($('inR'),done.length?`<div class="rch" role="img" aria-label="Ganaste ${gan} de tus últimas ${done.length} partidas">${[...done].reverse().map(g=>`<i class="${g.win?'':'p'}"></i>`).join('')}</div><p>Ganaste ${gan} de las últimas ${done.length}.</p>`:'<p class="note">Tus partidas salen aquí después de jugar.</p>');
  titular();
  const k=g?g.id+br+rolDe(g):'',N=$('yoN');if(k&&k===inK)return;
  inK=k;N.innerHTML=g?'<p>Calculando tu última nota…</p>':'';
  if(!g)return;
  let r=null;try{r=await nota(g)}catch(e){if(inK===k)inK=''}
  if(k!==(inK||k))return;
  const w=r&&[...r.m].sort((a,b)=>a.p-b.p)[0];
  N.innerHTML=r?`<b>${r.n}</b><p>${g.win?'Ganaste':'Perdiste'} con ${esc((by[g.own]||{}).localized_name||'')}<small>Tu última nota. 50 es lo normal.</small></p>${w&&w.p<.45?`<div class="mej"><h3>Para la próxima</h3><p>${esc(w.tip)}</p><small>${esc(frase(w))}</small></div>`:''}`:'<p>La última quedó sin nota: faltan datos para comparar.</p>';
}
$('vInicio').addEventListener('click',e=>{
  const b=e.target.closest('button');if(!b)return;
  if('voz' in b.dataset)return $('avOn').click();
  if(b.dataset.he){scrollTo(0,0);setView('items');showItems(+b.dataset.he);return}
  if(b.dataset.ir==='ruta'){const h=delPlan();setView('items');if(h)showItems(h.id);return}
  if(b.dataset.ir){scrollTo(0,0);setView(b.dataset.ir)}
});
$('inH').addEventListener('change',e=>{planH=+e.target.value;renderInicio()});
$('inP').addEventListener('change',e=>{pos=e.target.value;posMano=true;posAuto=false;S.set('pos',pos);render()});
$('ajV').addEventListener('click',()=>$('avOn').click());

// --- Conexión: qué está funcionando y qué falta. El programa de escritorio agrega lo suyo en window.PROGRAMA ---
let gsiUlt=null; // lo último que respondió el receptor; false si no responde
const HACE=t=>t<60?`Hace ${Math.round(t)} s`:t<3600?`Hace ${Math.round(t/60)} min`:'Hace más de una hora';
function renderEstado(){
  const s=gsiUlt||{},P=window.PROGRAMA,on=!!s.connected,pk=s.picks,l=[];
  const falta=P&&!P.cfg?'Toca Conectar en los pasos.':P&&!P.opcion?'Falta la opción de lanzamiento: mira los pasos.':'';
  l.push(['Dota',on?'ok':falta?'ojo':'',on?'Conectado':falta?'Sin conectar':'Esperando',on?'':falta||'Abre Dota 2 (o reinícialo) y deja esta ventana abierta.']);
  l.push(['Último dato de Dota',on?'ok':'',typeof s.age==='number'?HACE(s.age):'Ninguno todavía','']);
  l.push(['Partida',on&&GS[s.game_state]?'ok':'',on&&GS[s.game_state]?GS[s.game_state][0].toUpperCase()+GS[s.game_state].slice(1):'Ninguna','']);
  l.push(['Lector de héroes',...(P&&!P.lector?['ojo','No funciona con Wayland','Entra a tu sesión con X11 o escribe los héroes a mano.']:pk&&(pk.version||1)<LECTOR?['ojo','Lector viejo','Descarga lector.py otra vez.']:pk&&pk.age<15?['ok','Leyendo la pantalla','']:['','En espera','Solo lee durante la selección de héroes.'])]);
  l.push(['Overlay sobre el juego',...(s.overlay?['ok','Encendido','']:P&&!P.overlay?['','Solo existe en Windows','']:['','Apagado',P?'Se abre solo. Si sigue apagado en un minuto, cierra y abre el programa.':'Abre iniciar-lector.bat en tu PC.'])]);
  l.push(['Avisos por voz',...(muda()?['ojo','En silencio','Toca cualquier parte de la página.']:av.on?['ok','Encendidos','']:['','Apagados','Se encienden en Ajustes.'])]);
  l.push(['Tus partidas públicas',...({ok:['ok',apodo?`Cuenta de ${apodo}`:'Se ven bien',''],sin:['ojo','Sin cuenta',P?'Pon tu cuenta en los pasos.':'Pon tu ID en Ajustes.'],privada:['ojo','No se ven tus partidas','En Dota: Ajustes, Social, activa “Expose Public Match Data”.'],error:['ojo','OpenDota no respondió','Se intenta otra vez al abrir la página.']}[cuentaOk]||['','Revisando…',''])]);
  l.push(['Modelo de tu rango',M?'ok':'',M?`Entrenado con ${num(M.matches)} partidas`:'Todavía no está',M?'':'Mientras tanto se usan los winrates de OpenDota.']);
  pinta($('esL'),l.map(([n,c,v,h])=>`<li class="${c}"><i class="pt ${c}"></i><div><small>${n}</small><b>${esc(v)}</b>${h?`<em>${esc(h)}</em>`:''}</div></li>`).join(''));
  const [c,t,d]=gsiUlt===false?['mal','Sin conexión','El programa que recibe los datos de Dota no responde.']:on?['ok','Funcionando','Dota está enviando tus datos.']:falta?['ojo','Falta un paso',falta]:['','Esperando a Dota',P?'Dota todavía no ha enviado nada. Ábrelo; si ya estaba abierto, ciérralo y ábrelo otra vez.':'Abre Dota 2. Si no se conecta, revisa los pasos.'];
  $('esR').style.color=c?`var(--${{ok:'al',ojo:'acc',mal:'en'}[c]})`:'';pinta($('esR'),t);$('esD').textContent=d;
}
addEventListener('programa',()=>{if(view==='estado')renderEstado()});
$('esV').addEventListener('click',()=>$('avP').click());
$('esO').addEventListener('click',async()=>{const b=$('esO');b.textContent='Revisando…';if(cuentaOk!=='ok')loadMe();await pollGsi();b.textContent='Revisar otra vez'});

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
    if(k!=='b'&&st.b.includes(id)){drop(id);ch=true}
    if([...st.a,...st.e,...st.b].includes(id)||(k!=='b'&&st[k].length>=5))continue;
    st[k].push(id);auto[id]=k;ch=true;
  }
  return ch;
}
function applyState(s){
  const gs=s.game_state||'',team=s.team,drafting=DRAFT.includes(gs);
  let ch=false,extra='';
  // partida nueva → draft limpio, aunque la página estuviera cerrada cuando empezó
  if(drafting&&(s.match_id?s.match_id!==lastMatch:gs===SEL&&gsiLast!==SEL)){
    if(st.a.length+st.e.length+st.b.length)hist.push({op:'reset',st,own,auto});
    clearDraft();ch=true;if(view!=='draft')setView('draft');
  }
  if(drafting&&s.match_id)S.set('match',lastMatch=s.match_id);
  // la pantalla sigue a la partida; si tú cambias de pestaña, se respeta hasta el próximo momento
  const jugando=x=>x==='DOTA_GAMERULES_STATE_PRE_GAME'||x==='DOTA_GAMERULES_STATE_GAME_IN_PROGRESS';
  if(jugando(gs)&&(!jugando(gsiLast)||(!visto&&!conHash))&&view!=='avisos')setView('avisos');
  if(drafting&&!visto&&!conHash&&view==='inicio')setView('draft');
  visto=true;
  if(gs!==gsiLast){S.set('gs',gsiLast=gs);if(gs==='DOTA_GAMERULES_STATE_POST_GAME'){notaId='';setTimeout(()=>setView('historial'),3000);setTimeout(()=>importOD(true).then(ok=>{if(ok)loadHist()}),9e5)}}
  const sd=team==='radiant'?'1':team==='dire'?'-1':'';
  if(sd&&sd!==side){side=sd;$('side').value=sd;S.set('side',sd);ch=true}
  const h=H.find(h=>(s.hero_name&&h.name===s.hero_name)||(s.hero_id&&h.id===s.hero_id));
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
  const pk=s.picks;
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
      extra=`${faltan>0?` · ${faltan===1?'falta 1 héroe que no reconoció':`faltan ${faltan} héroes que no reconoció`}: toca su casilla`:''}${(pk.version||1)<LECTOR_NUEVO?' · hay un lector más nuevo':''}`;
    }
  }else if(drafting)extra=' · lector apagado';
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
  const n=st.a.length+st.e.length,listos=Object.keys(IT).length&&(!own||pop[own]),buy=st.e.length&&listos?counters(own).slice(0,6):[],d={match_id:s.match_id||'',avisos:[...AV.filter(avVe).map(x=>x[0]),...['tp','rosh','alijo','vari'].filter(k=>!av.no[k]),...(conWards()?['wards']:[])],recarga:av.no.cds?[]:recargando(),pct:n?Math.round(predict()*100):null,title:'',rows:[],icos:[],item:null,voz:muda()?'toca':'',flecha:!!av.flecha};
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
    gsiUlt=s;if(window.DOTA_OK!==!!s.connected){window.DOTA_OK=!!s.connected;dispatchEvent(new Event('dota'))}
    if(!s.connected){pill('Dota: sin conectar');reloj=null;if(live){live=null;renderVs()}}
    else if(H.length){if(applyState(s))wait=800;else if(reloj)wait=1000;publicar(s)}
    ovOn=!!s.overlay;
  }catch(e){if(e instanceof TypeError||e===0||e instanceof SyntaxError){gsiUlt=false;pill('Sin conexión con el receptor')}else console.error(e)}
  if(view==='estado')renderEstado();
  if(view==='inicio'&&H.length)renderAhora();
  if(!document.hidden)gsiTimer=setTimeout(pollGsi,wait); // en segundo plano lo llama el worker
}
document.addEventListener('visibilitychange',()=>{if(!document.hidden)pollGsi()});

async function init(){
  msg('Cargando héroes…');
  try{
    H=(await cached('hs2',`${API}/heroStats`,864e5,slimHeroes)).sort((a,b)=>a.localized_name.localeCompare(b.localized_name));
    by={};for(const h of H)by[h.id]=h;
    for(const k of ['a','e','b'])st[k]=(st[k]||[]).filter(id=>by[id]);
    if(acc===null){try{acc=(await(await fetch('config.json',{cache:'no-cache'})).json()).account||''}catch(e){acc=''}$('acc').value=acc}
    await Promise.all([loadModel(),loadThreats()]);loadHist().then(()=>{if(H.length)render()});importOD(fresh).then(ok=>{if(ok)loadHist().then(render)});
    if(['#draft','#estado','#items','#historial','#avisos','#ajustes'].includes(location.hash))setView(location.hash.slice(1));
    msg(status());render();await loadMe();await ensure();
  }catch(e){msg('No se pudo cargar OpenDota: '+e.message+' — revisa la conexión a internet del servidor y del navegador.');render()}
}
init().then(()=>{pollGsi();});
}
</script>
</body>
</html>
__DOTA_ARCHIVO_0__
cat > "$TMP/web/amenazas.json" <<'__DOTA_ARCHIVO_1__'
{"102":[["cura",1,"Borrowed Time"]],"73":[["ctrl",2,"Unstable Concoction"],["fis",3,"Chemical Rage"],["cura",3,"Chemical Rage"]],"68":[["ctrl",1,"Cold Feet"],["magia",3,"Ice Blast"]],"1":[["fis",2,"Mana Break"],["esc",3,"Blink"]],"113":[["fis",2,"Tempest Double"],["magia",1,"Spark Wraith"]],"2":[["pas",1,"Counter Helix"],["unit",1,"Battle Hunger"]],"3":[["ctrl",2,"Nightmare"],["unit",3,"Fiend's Grip"]],"65":[["unit",3,"Flaming Lasso"],["magia",2,"Firefly"]],"38":[["unit",3,"Primal Roar"],["ilu",2,"Summon Raptors"]],"150":[["magia",2,"The Howling Mass"]],"4":[["unit",2,"Rupture"],["dis",2,"Blood Rite"],["cura",2,"Thirst"],["fis",2,"Thirst"]],"62":[["inv",3,"Shadow Walk"],["fis",1,"Jinada"],["unit",1,"Track"]],"78":[["eva",2,"Drunken Brawler"],["magia",1,"Thunder Clap"]],"99":[["fis",2,"Quill Spray"],["pas",3,"Bristleback"]],"61":[["ilu",3,"Spawn Spiderlings"],["fis",2,"Insatiable Hunger"]],"96":[["ctrl",2,"Hoof Stomp"],["magia",2,"Double Edge"]],"81":[["ctrl",2,"Chaos Bolt"],["ilu",3,"Phantasm"],["fis",2,"Chaos Strike"],["cura",1,"Chaos Strike"]],"66":[["ilu",2,"Holy Persuasion"],["cura",3,"Hand of God"]],"56":[["inv",3,"Skeleton Walk"],["fis",3,"Searing Arrows"]],"51":[["ctrl",2,"Battery Assault"],["magia",1,"Rocket Flare"]],"5":[["dis",2,"Frostbite"],["magia",2,"Freezing Field"]],"55":[["magia",2,"Ion Shell"],["esc",1,"Surge"]],"119":[["ctrl",2,"Cursed Crown"],["dis",2,"Bramble Maze"],["magia",2,"Bedlam"]],"135":[["cura",2,"Solar Guardian"],["fis",1,"Starbreaker"]],"50":[["unit",1,"Poison Touch"],["cura",3,"Shadow Wave"]],"43":[["dis",2,"Silence"],["fis",2,"Exorcism"],["cura",1,"Spirit Siphon"]],"87":[["ctrl",2,"Static Storm"],["magia",1,"Thunder Strike"]],"69":[["unit",3,"Doom"],["ctrl",1,"Infernal Blade"]],"49":[["ctrl",2,"Dragon Tail"],["fis",2,"Elder Dragon Form"],["cura",1,"Dragon Blood"],["pas",1,"Dragon Blood"]],"6":[["fis",3,"Marksmanship"],["dis",2,"Gust"],["pas",2,"Marksmanship"]],"107":[["ctrl",2,"Rolling Boulder"],["dis",2,"Geomagnetic Grip"],["magia",1,"Magnetize"]],"7":[["ctrl",3,"Fissure"],["magia",3,"Echo Slam"]],"103":[["ctrl",2,"Echo Stomp"]],"106":[["magia",2,"Flame Guard"],["esc",3,"Fire Remnant"],["dis",1,"Searing Chains"]],"58":[["cura",2,"Nature's Attendants"],["pas",2,"Untouchable"],["ilu",1,"Enchant"]],"33":[["ctrl",2,"Malefice"],["ilu",1,"Demonic Summoning"]],"41":[["fis",3,"Time Lock"],["esc",2,"Time Walk"],["pas",1,"Time Lock"]],"121":[["ctrl",2,"Ink Swell"],["magia",1,"Stroke of Fate"]],"72":[["magia",2,"Rocket Barrage"],["fis",2,"Flak Cannon"],["ctrl",1,"Homing Missile"]],"123":[["ctrl",2,"Bushwhack"],["magia",2,"Sharpshooter"]],"59":[["magia",2,"Burning Spear"],["cura",2,"Berserker's Blood"],["pas",2,"Berserker's Blood"],["dis",1,"Inner Fire"]],"74":[["ctrl",2,"Tornado"],["magia",3,"Chaos Meteor"],["inv",1,"Ghost Walk"]],"91":[["cura",2,"Tether"]],"64":[["ctrl",2,"Ice Path"],["magia",2,"Macropyre"]],"8":[["fis",3,"Omnislash"],["cura",2,"Healing Ward"]],"90":[["magia",2,"Illuminate"]],"145":[["fis",3,"Echo Slash"],["inv",1,"Raven's Veil"],["esc",2,"Grappling Claw"],["cura",1,"Raptor Dance"]],"23":[["ctrl",2,"Torrent"],["fis",2,"Tidebringer"],["magia",1,"Ghostship"]],"155":[["ctrl",1,"Frogstomp"],["cura",2,"Island Elixir"]],"104":[["unit",3,"Duel"],["cura",1,"Press The Attack"],["fis",2,"Duel"]],"52":[["ctrl",2,"Split Earth"],["magia",3,"Pulse Nova"]],"31":[["magia",3,"Chain Frost"],["ctrl",1,"Sinister Gaze"],["unit",1,"Sinister Gaze"]],"54":[["fis",3,"Feast"],["cura",3,"Feast"]],"25":[["ctrl",2,"Light Strike Array"],["magia",3,"Laguna Blade"],["unit",2,"Laguna Blade"]],"26":[["ctrl",3,"Hex"],["magia",2,"Finger of Death"],["unit",2,"Finger of Death"]],"80":[["ilu",1,"Summon Spirit Bear"],["fis",2,"Summon Spirit Bear"]],"48":[["fis",3,"Moon Glaives"],["magia",2,"Eclipse"]],"77":[["ilu",2,"Summon Wolves"],["fis",3,"Shapeshift"]],"97":[["ctrl",1,"Horn Toss"],["magia",1,"Shockwave"],["fis",1,"Empower"]],"136":[["ctrl",2,"Rebound"],["fis",2,"Unleash"]],"129":[["ctrl",3,"Spear of Mars"],["fis",1,"God's Rebuke"]],"94":[["fis",3,"Split Shot"],["dis",1,"Gorgon's Grasp"]],"82":[["dis",2,"Earthbind"],["magia",2,"Poof"],["ilu",2,"Divided We Stand"]],"9":[["ctrl",2,"Sacred Arrow"],["inv",2,"Moonlight Shadow"],["magia",2,"Starstorm"],["esc",1,"Leap"]],"114":[["ctrl",2,"Boundless Strike"],["fis",3,"Jingu Mastery"],["cura",1,"Jingu Mastery"],["pas",1,"Jingu Mastery"],["esc",2,"Tree Dance"]],"10":[["magia",2,"Adaptive Strike"],["fis",2,"Attribute Shift (Agility Gain)"],["esc",2,"Waveform"]],"138":[["magia",2,"Pierce the Veil"],["fis",2,"Gunslinger"]],"89":[["ilu",3,"Mirror Image"],["dis",2,"Ensnare"],["eva",1,"Eelskin"]],"53":[["ilu",2,"Nature's Call"],["esc",2,"Teleportation"]],"36":[["magia",2,"Reaper's Scythe"],["cura",3,"Death Pulse"],["unit",3,"Reaper's Scythe"]],"60":[["ctrl",2,"Crippling Fear"],["fis",2,"Hunter in the Night"]],"88":[["ctrl",2,"Impale"],["inv",3,"Vendetta"],["magia",2,"Mind Flare"]],"84":[["ctrl",2,"Fireblast"],["magia",2,"Ignite"]],"57":[["cura",3,"Purification"]],"111":[["cura",3,"Purifying Flames"],["dis",1,"Fortune's End"]],"76":[["unit",1,"Astral Imprisonment"],["magia",2,"Sanity's Eclipse"]],"120":[["ctrl",2,"Rolling Thunder"],["fis",1,"Swashbuckle"]],"44":[["fis",3,"Coup de Grace"],["eva",3,"Immaterial"],["pas",2,"Immaterial"]],"12":[["ilu",3,"Juxtapose"],["fis",2,"Phantom Rush"]],"110":[["magia",3,"Fire Spirits"],["cura",1,"Sun Ray"]],"137":[["ctrl",2,"Onslaught"],["unit",2,"Pulverize"]],"13":[["dis",2,"Waning Rift"],["magia",2,"Dream Coil"],["esc",3,"Phase Shift"]],"14":[["magia",2,"Rot"],["cura",1,"Dismember"],["unit",2,"Dismember"]],"45":[["magia",3,"Nether Blast"],["cura",2,"Life Drain"]],"39":[["magia",3,"Scream Of Pain"],["esc",3,"Blink"]],"15":[["fis",2,"Static Link"],["magia",1,"Plasma Field"]],"32":[["inv",3,"Cloak and Dagger"],["fis",2,"Backstab"],["pas",2,"Cloak and Dagger"]],"131":[["ctrl",2,"Tame the Beasts"],["magia",2,"Impalement Arts"]],"86":[["ctrl",2,"Telekinesis"],["magia",1,"Fade Bolt"]],"16":[["ctrl",2,"Burrowstrike"],["magia",3,"Epicenter"],["inv",1,"Sand Storm"]],"79":[["magia",1,"Shadow Poison"],["unit",2,"Disruption"],["ilu",1,"Disruption"]],"11":[["magia",3,"Shadowraze"],["fis",2,"Necromastery"],["ctrl",1,"Requiem of Souls"]],"27":[["ctrl",3,"Shackles"],["unit",2,"Shackles"],["ilu",1,"Mass Serpent Ward"]],"75":[["dis",2,"Last Word"],["magia",1,"Arcane Curse"]],"101":[["magia",3,"Mystic Flare"],["dis",2,"Ancient Seal"]],"28":[["ctrl",2,"Slithereen Crush"],["fis",2,"Bash of the Deep"],["pas",1,"Bash of the Deep"]],"93":[["fis",3,"Essence Shift"],["pas",2,"Essence Shift"],["esc",2,"Pounce"],["cura",1,"Shadow Dance"]],"128":[["magia",3,"Mortimer Kisses"],["ctrl",1,"Firesnap Cookie"]],"35":[["fis",3,"Headshot"],["magia",1,"Shrapnel"]],"67":[["pas",3,"Dispersion"],["ilu",2,"Haunt"],["fis",2,"Desolate"]],"71":[["ctrl",2,"Charge of Darkness"],["pas",2,"Greater Bash"],["fis",1,"Greater Bash"]],"17":[["esc",3,"Ball Lightning"],["magia",2,"Static Remnant"],["unit",1,"Electric Vortex"]],"18":[["ctrl",2,"Storm Hammer"],["fis",3,"God's Strength"]],"105":[["magia",3,"Proximity Mines"],["ctrl",1,"Blast Off!"]],"46":[["fis",3,"Psi Blades"],["inv",2,"Meld"]],"109":[["ilu",3,"Conjure Image"],["fis",3,"Metamorphosis"]],"29":[["ctrl",3,"Ravage"]],"98":[["pas",2,"Reactive Armor"],["cura",1,"Reactive Armor"]],"34":[["magia",2,"March of the Machines"]],"19":[["ctrl",2,"Avalanche"],["magia",2,"Avalanche"],["fis",2,"Grow"]],"83":[["cura",1,"Living Armor"],["inv",1,"Nature's Guise"]],"95":[["fis",3,"Fervor"],["cura",1,"Battle Trance"]],"100":[["ctrl",2,"Snowball"],["fis",1,"Walrus PUNCH!"]],"108":[["dis",2,"Pit of Malice"],["magia",2,"Firestorm"]],"85":[["magia",1,"Decay"],["cura",1,"Soul Rip"],["ilu",2,"Tombstone"]],"70":[["fis",3,"Fury Swipes"],["pas",2,"Fury Swipes"]],"20":[["ctrl",2,"Magic Missile"],["unit",1,"Magic Missile"]],"40":[["magia",3,"Noxious Plague"],["ilu",1,"Plague Ward"]],"47":[["magia",3,"Viper Strike"],["pas",1,"Corrosive Skin"]],"92":[["ctrl",1,"Stone Form"],["magia",2,"Soul Assumption"],["ilu",1,"Summon Familiars"]],"126":[["magia",2,"Resonant Pulse"],["esc",3,"Astral Step"],["ctrl",1,"Aether Remnant"]],"37":[["cura",1,"Shadow Word"],["ilu",1,"Chaotic Offering"]],"63":[["inv",3,"Shukuchi"],["fis",3,"Geminate Attack"],["esc",2,"Shukuchi"]],"21":[["ctrl",2,"Shackleshot"],["eva",3,"Windrun"],["fis",2,"Focus Fire"],["magia",1,"Powershot"]],"112":[["magia",1,"Splinter Blast"],["cura",1,"Cold Embrace"]],"30":[["ctrl",2,"Paralyzing Cask"],["magia",2,"Maledict"],["cura",1,"Voodoo Restoration"]],"42":[["ctrl",2,"Wraithfire Blast"],["fis",2,"Mortal Strike"],["cura",1,"Vampiric Spirit"],["ilu",1,"Bone Guard"]],"22":[["magia",3,"Thundergod's Wrath"]]}
__DOTA_ARCHIVO_1__
cat > "$TMP/web/posiciones.json" <<'__DOTA_ARCHIVO_2__'
{"102":[3,5],"73":[1,2],"68":[5,4],"1":[1],"113":[2,1],"2":[3],"3":[5,4],"65":[4,2,3,5],"38":[3,2],"150":[5,4],"4":[1,2],"62":[4],"78":[3],"99":[3,1],"61":[2,3],"96":[3],"81":[1,3],"66":[5],"56":[1,4],"51":[4,5],"5":[5,4],"55":[3],"119":[4,5],"135":[3,4],"50":[5,4],"43":[3,2],"87":[5,4],"69":[3],"49":[2,3,1],"6":[1],"107":[2,4],"7":[4,5,2],"103":[4,5],"106":[2],"58":[5,4],"33":[3,4],"41":[1,3],"121":[5,4],"72":[1,4],"123":[4,5],"59":[2,1,3],"74":[2],"91":[5,4,2],"64":[5,4],"8":[1],"90":[4,5,2],"145":[1],"23":[2,3],"155":[4,3],"104":[3],"52":[2,4],"31":[5,4],"54":[1],"25":[2,4,1],"26":[4,5],"80":[1,3,2],"48":[1],"77":[3,1],"97":[3,4,2],"136":[4,2],"129":[3],"94":[1,2],"82":[2,1],"9":[4,5],"114":[1,2],"10":[1,2],"138":[1,4],"89":[1],"53":[4,3,1],"36":[3,2],"60":[3,4],"88":[4],"84":[5,4,3],"57":[3,5,4],"111":[5],"76":[2,1],"120":[2,3,4],"44":[1],"12":[1],"110":[5,4],"137":[3,2],"13":[2],"14":[4,3,5,2],"45":[5,4,2],"39":[2],"15":[3,1,2],"32":[4,2,1],"131":[5,4],"86":[4,5],"16":[3,2,4],"79":[4,5],"11":[2,1],"27":[5,4],"75":[5,4],"101":[4,5],"28":[3,2],"93":[1],"128":[4,5],"35":[2,1],"67":[1],"71":[4,3],"17":[2],"18":[1],"105":[5,4],"46":[2,1],"109":[1],"29":[3],"98":[3],"34":[2],"19":[4,2,1],"83":[5,4],"95":[1],"100":[4,5],"108":[3],"85":[5,4,3],"70":[1],"20":[5,4],"40":[5,4,3],"47":[2,3],"92":[3,2],"126":[2,1],"37":[5,4],"63":[4,1],"21":[3,4,2],"112":[5,4],"30":[5,4],"42":[1,3],"22":[2,4]}
__DOTA_ARCHIVO_2__
cat > "$TMP/entrenar.py" <<'__DOTA_ARCHIVO_3__'
#!/usr/bin/env python3
"""Descarga partidas de All Pick de tu rango desde OpenDota y entrena el modelo de draft.

Solo cuentan partidas All Pick (ranked y normales): eventos, Turbo, bots y demás modos
tienen otro balance y dañarían el modelo. Las partidas se acumulan en SQLite y el
resultado es model.json, que usa la página para el % de victoria y las sugerencias.

Uso:  python3 entrenar.py --account TU_ID --out /var/www/dota-draft/model.json
      --new 0 entrena con lo guardado, sin descargar.
"""
import argparse, json, os, sqlite3, sys, time, urllib.error, urllib.parse, urllib.request
from datetime import datetime, timezone

API = "https://api.opendota.com/api"
MODES, LOBBIES = {22}, {0, 7}   # 22 = All Pick actual; lobby 0 = normal, 7 = ranked
MIN_DURATION = 600              # menos de 10 min: abandono, no dice nada del draft
WINDOW = 250_000                # IDs de partida por consulta SQL
MIN_MATCHES = 3000


class SinRespuesta(Exception):
    pass


class Api:
    """Cliente con tope de llamadas por corrida y pausa entre llamadas (límite: 60 por minuto)."""

    def __init__(self, key, budget, delay):
        self.key, self.left, self.delay, self.last = key, budget, delay, 0.0

    def get(self, path, tries=4, timeout=40):
        url = API + path
        if self.key:
            url += ("&" if "?" in url else "?") + "api_key=" + self.key
        err = ""
        for i in range(tries):
            if self.left <= 0:
                raise SinRespuesta("se acabó el cupo de llamadas de esta corrida")
            time.sleep(max(0, self.last + self.delay - time.time()))
            self.left -= 1
            self.last = time.time()
            try:
                req = urllib.request.Request(url, headers={"User-Agent": "dota-draft/2"})
                with urllib.request.urlopen(req, timeout=timeout) as r:
                    return json.load(r)
            except urllib.error.HTTPError as e:
                err = f"HTTP {e.code}"
                if e.code != 429 and e.code < 500:
                    break
                wait = 65 if e.code == 429 else 5 * (i + 1)
            except (OSError, ValueError) as e:
                err, wait = str(e), 5 * (i + 1)
            if i + 1 < tries:
                print(f"  {err}; reintento en {wait}s", file=sys.stderr, flush=True)
                time.sleep(wait)
        raise SinRespuesta(f"OpenDota no respondió ({err})")


def team(v):
    if isinstance(v, str):
        v = v.strip("{}").split(",")
    return [int(x) for x in (v or []) if str(x).strip()]


def valid(a, d):
    """5 héroes por lado, con ID real y sin repetidos."""
    return len(a) == 5 and len(d) == 5 and min(a + d) > 0 and len(set(a + d)) == 10


def open_db(path):
    db = sqlite3.connect(path)
    old = db.execute("SELECT 1 FROM sqlite_master WHERE type='table' AND name='m'").fetchone()
    if old:  # versión 1: no guardaba el modo, y la mayoría eran partidas de evento o Turbo
        n = db.execute("SELECT COUNT(*) FROM m").fetchone()[0]
        db.execute("DROP TABLE m")
        db.commit()
        db.execute("VACUUM")
        print(f"Descartadas {n} partidas de la versión anterior: mezclaban eventos y Turbo con All Pick.")
    db.execute("CREATE TABLE IF NOT EXISTS partidas (id INTEGER PRIMARY KEY, t INTEGER, w INTEGER, r INTEGER, a TEXT, d TEXT)")
    db.execute("CREATE TABLE IF NOT EXISTS ventanas (k INTEGER, lo INTEGER, hi INTEGER, PRIMARY KEY (k, lo, hi))")
    db.execute("CREATE TABLE IF NOT EXISTS meta (k TEXT PRIMARY KEY, v TEXT)")
    return db


def meta(db, k, v=None):
    if v is None:
        r = db.execute("SELECT v FROM meta WHERE k=?", (k,)).fetchone()
        return json.loads(r[0]) if r else None
    db.execute("INSERT OR REPLACE INTO meta VALUES (?,?)", (k, json.dumps(v)))
    db.commit()


def store(db, rows, lo, hi):
    """Guarda solo All Pick válidas del rango pedido. Devuelve cuántas eran nuevas."""
    n = 0
    for r in rows:
        a, d, rank = team(r.get("radiant_team")), team(r.get("dire_team")), r.get("avg_rank_tier")
        if (r.get("game_mode") not in MODES or r.get("lobby_type") not in LOBBIES
                or r.get("radiant_win") is None or (r.get("duration") or 0) < MIN_DURATION
                or rank is None or not lo <= rank <= hi or not valid(a, d)):
            continue
        n += db.execute("INSERT OR IGNORE INTO partidas VALUES (?,?,?,?,?,?)",
                        (r["match_id"], r.get("start_time") or 0, int(r["radiant_win"]), rank,
                         ",".join(map(str, a)), ",".join(map(str, d)))).rowcount
    return n


def rank_range(api, db, account, spread, online):
    """Rango de medallas a usar. Si OpenDota no responde, usa el último conocido."""
    if not account:
        return 10, 89
    key, rt = f"rank_{account}", None
    if online:
        try:
            p = api.get(f"/players/{account}")
            rt = p.get("rank_tier")
            print(f"Cuenta {account} ({(p.get('profile') or {}).get('personaname')}): rank_tier {rt}.")
            if rt:
                meta(db, key, rt)
        except SinRespuesta as e:
            print(f"{e}; uso el último rango conocido.")
    rt = rt or meta(db, key)
    if not rt:
        print("Sin rango conocido: se usan todas las medallas.")
        return 10, 89
    medal = rt // 10
    lo, hi = max(1, medal - spread), min(8, medal + spread)
    print(f"Medallas {lo} a {hi}.")
    return lo * 10, hi * 10 + 9


def collect_sql(api, db, newest, lo, hi, want, days):
    """Por ventanas de IDs con el explorador SQL: 1 llamada trae cientos de partidas ya filtradas."""
    added, k, top = 0, newest // WINDOW, newest // WINDOW
    since = time.time() - days * 86400
    while added < want and top - k < 2000:
        if not db.execute("SELECT 1 FROM ventanas WHERE k=? AND lo=? AND hi=?", (k, lo, hi)).fetchone():
            sql = ("select match_id,start_time,duration,radiant_win,lobby_type,game_mode,avg_rank_tier,radiant_team,dire_team "
                   f"from public_matches where match_id>={k * WINDOW} and match_id<{(k + 1) * WINDOW} "
                   f"and game_mode=22 and avg_rank_tier between {lo} and {hi}")
            res = api.get("/explorer?sql=" + urllib.parse.quote(sql), tries=2)
            rows = res.get("rows") if isinstance(res, dict) else None
            if rows is None or res.get("err"):
                raise SinRespuesta(f"la consulta SQL falló ({str((res or {}).get('err'))[:120]})")
            added += store(db, rows, lo, hi)
            if k < top:  # la ventana más reciente todavía se está llenando
                db.execute("INSERT OR IGNORE INTO ventanas VALUES (?,?,?)", (k, lo, hi))
            db.commit()
            if (top - k) % 20 == 0:
                print(f"  {added} partidas nuevas", flush=True)
            if rows and max(r.get("start_time") or 0 for r in rows) < since:
                break
        k -= 1
    return added


def collect_pages(api, db, lo, hi, want):
    """Plan B: páginas de 100 partidas de todos los modos; se guardan solo las All Pick."""
    oldest, newest = db.execute("SELECT MIN(id), MAX(id) FROM partidas").fetchone()
    added, seen, before = 0, 0, None
    while added < want:
        q = f"/publicMatches?min_rank={lo}&max_rank={hi}" + (f"&less_than_match_id={before}" if before else "")
        rows = api.get(q)
        if not rows:
            break
        seen += len(rows)
        added += store(db, rows, lo, hi)
        db.commit()
        before = min(r["match_id"] for r in rows)
        if seen % 5000 == 0:
            print(f"  {added} All Pick nuevas de {seen} revisadas", flush=True)
        if newest and oldest < before <= newest:
            before = oldest  # lo de en medio ya está: sigue hacia atrás desde la más vieja
    return added


def collect(api, db, lo, hi, want, days):
    before = db.execute("SELECT COUNT(*) FROM partidas").fetchone()[0]
    try:
        newest = max(r["match_id"] for r in api.get("/publicMatches"))
        try:
            collect_sql(api, db, newest, lo, hi, want, days)
        except SinRespuesta as e:
            print(f"\n  {e}. Sigo por páginas (más lento).")
            collect_pages(api, db, lo, hi, want)
    except SinRespuesta as e:
        print(f"\n  {e}. Se entrena con lo guardado; la próxima corrida sigue descargando.")
    n = db.execute("SELECT COUNT(*) FROM partidas").fetchone()[0] - before
    print(f"\nDescargadas {n} partidas All Pick nuevas.")


def patch_start(api, db, online):
    if online:
        try:
            p = api.get("/constants/patch", tries=1)[-1]
            meta(db, "patch", [p["name"], int(datetime.fromisoformat(p["date"].replace("Z", "+00:00")).timestamp())])
        except (SinRespuesta, KeyError, IndexError, ValueError, TypeError):
            pass
    return meta(db, "patch") or ["", 0]


def features(rows, heroes, pair_scale, ally_scale=0):
    """Columnas: un peso por héroe (+Radiant, -Dire), uno por cada pareja enfrentada y uno por cada pareja de aliados."""
    import numpy as np
    from scipy.sparse import csr_matrix
    n = len(heroes)
    idx = np.zeros(max(heroes) + 1, dtype=np.int64)
    idx[heroes] = np.arange(n)
    A = idx[np.array([r[2] for r in rows])]
    D = idx[np.array([r[3] for r in rows])]
    m = len(rows)
    ro = np.arange(m)
    ri, ci = [np.repeat(ro, 5), np.repeat(ro, 5)], [A.ravel(), D.ravel()]
    va = [np.ones(5 * m), -np.ones(5 * m)]
    if pair_scale:
        x, z = np.repeat(A, 5, axis=1).ravel(), np.tile(D, (1, 5)).ravel()
        ri.append(np.repeat(ro, 25))
        ci.append(n + np.minimum(x, z) * n + np.maximum(x, z))
        va.append(np.where(x < z, pair_scale, -pair_scale))
    if ally_scale:
        i, j = np.triu_indices(5, 1)  # las 10 parejas de cada equipo
        for T, sg in ((A, ally_scale), (D, -ally_scale)):
            x, z = T[:, i].ravel(), T[:, j].ravel()
            ri.append(np.repeat(ro, 10))
            ci.append(n + n * n + np.minimum(x, z) * n + np.maximum(x, z))
            va.append(np.full(10 * m, float(sg)))
    return csr_matrix((np.concatenate(va), (np.concatenate(ri), np.concatenate(ci))), shape=(m, n + 2 * n * n))


def train(rows):
    """rows de vieja a nueva: 80% entrena, 10% elige la configuración, 10% mide sin haber sido usado."""
    import numpy as np
    from sklearn.linear_model import LogisticRegression
    from sklearn.metrics import log_loss

    heroes = sorted({h for r in rows for h in r[2] + r[3]})
    n = len(heroes)
    y = np.array([r[1] for r in rows])
    c1, c2 = int(len(rows) * .8), int(len(rows) * .9)
    # scikit-learn 1.10 cambió el nombre del parámetro: alpha = 1/C
    reg = (lambda C: {"alpha": 1 / C}) if "alpha" in LogisticRegression().get_params() else (lambda C: {"C": C})
    fit = lambda X, t, C: LogisticRegression(max_iter=1000, **reg(C)).fit(X, t)
    best = None
    for scale in (0, .15, .3, .5):
        X = features(rows, heroes, scale)
        for C in (.003, .01, .03, .1, .3):
            m = fit(X[:c1], y[:c1], C)
            loss = log_loss(y[c1:c2], m.predict_proba(X[c1:c2])[:, 1], labels=[0, 1])
            if best is None or loss < best[0]:
                best = (loss, scale, C)
    sin, scale, C = best
    # Aliados: solo se usan si así predice mejor las partidas apartadas para elegir
    ally = 0
    for s in (.15, .3, .5):
        X = features(rows, heroes, scale, s)
        for c in (C / 3, C, C * 3):
            loss = log_loss(y[c1:c2], fit(X[:c1], y[:c1], c).predict_proba(X[c1:c2])[:, 1], labels=[0, 1])
            if loss < min(best[0], sin - .0001):  # menos que eso es ruido
                best, ally = (loss, scale, c), s
    C = best[2]
    print(f"Parejas de aliados: ayudan a predecir (error {sin:.5f} sin ellas, {best[0]:.5f} con ellas)." if ally else
          "Parejas de aliados: con estas partidas no mejoran la predicción, así que no se usan.", flush=True)
    X = features(rows, heroes, scale, ally)
    p = fit(X[:c2], y[:c2], C).predict_proba(X[c2:])[:, 1]
    test, prior = y[c2:], y[:c2].mean()
    acc = float(((p > .5) == test).mean())
    base = float(((prior > .5) == test).mean())
    loss = float(log_loss(test, p, labels=[0, 1]))
    loss0 = float(log_loss(test, np.full(len(test), prior), labels=[0, 1]))
    m = fit(X, y, C)
    w = m.coef_[0]
    def parejas(start, sc):
        out = {}
        for i in range(n if sc else 0):
            for j in range(i + 1, n):
                v = float(w[start + i * n + j]) * sc
                if abs(v) >= .004:
                    out[f"{heroes[i]}_{heroes[j]}"] = round(v, 4)
        return out
    pair, amigos = parejas(n, scale), parejas(n + n * n, ally)
    return {"v": 2, "intercept": round(float(m.intercept_[0]), 4),
            "hero": {str(h): round(float(w[i]), 4) for i, h in enumerate(heroes)}, "pair": pair, "ally": amigos,
            "test_accuracy": round(acc, 4), "test_baseline": round(base, 4), "test_matches": len(test),
            "useful": loss < loss0, "C": C, "pair_scale": scale, "ally_scale": ally}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--account", default="", help="ID de cuenta de Dota (Steam32); vacío = todos los rangos")
    ap.add_argument("--out", default="model.json")
    ap.add_argument("--db", default="partidas.db")
    ap.add_argument("--new", type=int, default=60000, help="máximo de partidas nuevas por corrida (0 = no descargar)")
    ap.add_argument("--max-calls", type=int, default=600, help="máximo de llamadas a OpenDota por corrida")
    ap.add_argument("--days", type=int, default=45, help="hasta cuántos días atrás descargar")
    ap.add_argument("--keep", type=int, default=200000, help="partidas que se guardan en la base")
    ap.add_argument("--train-on", type=int, default=100000, help="entrena con las N partidas más recientes")
    ap.add_argument("--spread", type=int, default=1, help="medallas por encima y por debajo de la tuya")
    ap.add_argument("--key", default=os.environ.get("OPENDOTA_KEY"), help="API key opcional de OpenDota")
    ap.add_argument("--delay", type=float, default=1.1)
    a = ap.parse_args()

    db, online = open_db(a.db), a.new > 0
    api = Api(a.key, a.max_calls, a.delay)
    lo, hi = rank_range(api, db, a.account, a.spread, online)
    patch, since = patch_start(api, db, online)
    if online:
        collect(api, db, lo, hi, a.new, a.days)
        db.execute("DELETE FROM partidas WHERE id NOT IN (SELECT id FROM partidas ORDER BY id DESC LIMIT ?)", (a.keep,))
        db.commit()

    q = "SELECT id,w,a,d,t FROM partidas WHERE r BETWEEN ? AND ? ORDER BY id DESC LIMIT ?"
    rows = [(i, w, team(x), team(z), t) for i, w, x, z, t in db.execute(q, (lo, hi, a.train_on))][::-1]
    cur = [r for r in rows if r[4] >= since]
    only_patch = bool(since) and len(cur) >= 8000
    if only_patch:
        rows = cur
    if len(rows) < MIN_MATCHES:
        sys.exit(f"Hay {len(rows)} partidas All Pick y hacen falta {MIN_MATCHES}. Lo descargado queda guardado: "
                 "la próxima corrida sigue sumando. Mientras tanto la página usa los winrates de OpenDota.")
    print(f"Entrenando con {len(rows)} partidas" + (f" del parche {patch}" if only_patch else "") + "…", flush=True)
    model = train(rows)
    model.update(trained_at=datetime.now(timezone.utc).isoformat(timespec="minutes"), matches=len(rows),
                 min_rank=lo, max_rank=hi, patch=patch if only_patch else "")
    tmp = a.out + ".tmp"
    with open(tmp, "w") as f:
        json.dump(model, f, separators=(",", ":"))
    os.chmod(tmp, 0o644)
    os.replace(tmp, a.out)
    print(f"Listo: {a.out}. Acierto en {model['test_matches']} partidas no vistas: {model['test_accuracy']:.1%} "
          f"(sin mirar el draft: {model['test_baseline']:.1%}).")
    if not model["useful"]:
        print("Aviso: con estos datos el draft todavía no predice mejor que no mirarlo.")


if __name__ == "__main__":
    main()
__DOTA_ARCHIVO_3__
cat > "$TMP/habilidades.py" <<'__DOTA_ARCHIVO_4__'
#!/usr/bin/env python3
"""Aprende en qué orden sube la gente de tu rango las habilidades de cada héroe.

Toma partidas All Pick que entrenar.py ya encontró, le pide a OpenDota el detalle de algunas (una llamada por
partida, 10 jugadores en cada una) y escribe habilidades.json para la página. Escoge primero las partidas con los
héroes que menos ejemplos tienen. Lo recogido queda guardado: cada corrida suma.

Uso:  python3 habilidades.py --partidas partidas.db --db habilidades.db --out /var/www/dota-draft/habilidades.json
"""
import argparse, collections, json, os, re, sqlite3, statistics, sys
from entrenar import Api, SinRespuesta, team

NIVELES = [*range(1, 17), 18, 20]      # niveles en los que se recibe un punto (después solo quedan talentos)
MIN_HEROE, MIN_ROL, MIN_PASO = 30, 60, 25


def abrir(path):
    db = sqlite3.connect(path)
    db.execute("CREATE TABLE IF NOT EXISTS vistas (id INTEGER PRIMARY KEY)")
    db.execute("CREATE TABLE IF NOT EXISTS subidas (partida INTEGER, heroe INTEGER, t INTEGER, rol TEXT, orden TEXT, "
               "PRIMARY KEY (partida, heroe))")
    return db


def jugadores(m):
    """(héroe, rol, orden) de cada jugador. Core o support según el oro dentro de su equipo, como hace OpenDota."""
    out = []
    ps = [p for p in m.get("players") or [] if isinstance(p, dict) and p.get("hero_id")]
    for lado in (True, False):
        eq = sorted((p for p in ps if (p.get("player_slot", 0) < 128) == lado), key=lambda p: -(p.get("gold_per_min") or 0))
        for i, p in enumerate(eq):
            orden = [x for x in p.get("ability_upgrades_arr") or [] if type(x) is int]
            if len(orden) >= 6:
                out.append((p["hero_id"], "core" if i < 3 else "support", orden))
    return out


def elegir(cand, n, cuantas):
    """Las partidas que más ayudan ahora: las que tienen héroes con pocos ejemplos."""
    return sorted(cand, key=lambda c: -sum(1 / (1 + n[h]) for h in c[1]))[:cuantas]


def recoger(api, db, cand, tope):
    n = collections.Counter(dict(db.execute("SELECT heroe, COUNT(*) FROM subidas GROUP BY heroe")))
    hechas = {r[0] for r in db.execute("SELECT id FROM vistas")}
    cand, ok, mal = [c for c in cand if c[0] not in hechas], 0, 0
    while cand and ok < tope and mal < 5:
        lote = elegir(cand, n, min(50, tope - ok))
        usadas = {c[0] for c in lote}
        cand = [c for c in cand if c[0] not in usadas]
        for mid, _, t in lote:
            try:
                m = api.get(f"/matches/{mid}", tries=2)
                mal = 0
            except SinRespuesta as e:
                if "HTTP 404" not in str(e):
                    mal += 1
                    if api.left <= 0 or mal >= 5:
                        print(f"  {e}. Se sigue en la próxima corrida.")
                        return ok
                    continue
                m = {}
            db.execute("INSERT OR IGNORE INTO vistas VALUES (?)", (mid,))
            for h, rol, orden in jugadores(m if isinstance(m, dict) else {}):
                db.execute("INSERT OR IGNORE INTO subidas VALUES (?,?,?,?,?)", (mid, h, t, rol, ",".join(map(str, orden))))
                n[h] += 1
            ok += 1
        db.commit()
        if ok % 250 == 0:
            print(f"  {ok} partidas revisadas", flush=True)
    return ok


def camino(ordenes, puntos=len(NIVELES)):
    """El orden más común. En cada punto sigue a quienes van igual hasta ahí; si quedan pocos, usa el momento
    típico en que se sube cada habilidad. Nunca inventa más niveles de los que la gente sube."""
    sec, tengo, grupo = [], collections.Counter(), ordenes
    while len(sec) < puntos:
        i = len(sec)
        grupo = [o for o in grupo if len(o) > i]
        if len(grupo) < MIN_PASO:
            break
        sig = collections.Counter(o[i] for o in grupo).most_common(1)[0][0]
        sec.append(sig)
        tengo[sig] += 1
        # "ir igual" es tener los mismos puntos, aunque los haya puesto en otro orden
        grupo = [o for o in ordenes if len(o) > i and collections.Counter(o[:i + 1]) == tengo]
    donde = collections.defaultdict(list)
    for o in ordenes:
        c = collections.Counter()
        for i, x in enumerate(o[:puntos + 4]):
            c[x] += 1
            donde[x, c[x]].append(i)
    minimo = max(3, len(ordenes) * .3)
    resto = sorted((statistics.median(v), -len(v), x, k) for (x, k), v in donde.items() if k > tengo[x] and len(v) >= minimo)
    for _, _, x, k in resto:
        if len(sec) < puntos and k == tengo[x] + 1:
            sec.append(x)
            tengo[x] += 1
    return sec


def limpio(s):
    return re.sub(r"\s+", " ", re.sub(r"\{[^}]*\}", "", str(s or ""))).strip()


def resumir(filas, nombres, datos, talentos):
    """filas: (héroe, rol, orden). Devuelve lo que necesita la página, por héroe."""
    por = collections.defaultdict(list)
    es_talento = lambda x: nombres.get(str(x), "").startswith("special_bonus_")
    for h, rol, o in filas:
        por[h].append((rol, [x for x in o if str(x) in nombres and nombres[str(x)] != "special_bonus_attributes"]))
    out = {}
    for h, l in por.items():
        if len(l) < MIN_HEROE:
            continue
        usadas, d = [], {"n": len(l)}
        for rol in ("core", "support", "todos"):
            os_ = [o for r, o in l if rol in (r, "todos") and len(o) >= 6]
            if len(os_) < (MIN_HEROE if rol == "todos" else MIN_ROL):
                continue
            sec = []
            for x in camino(os_):
                if es_talento(x):
                    sec.append(-1)  # cuál talento va aparte
                else:
                    if x not in usadas:
                        usadas.append(x)
                    sec.append(usadas.index(x))
            d[rol] = {"n": len(os_), "o": sec}
        d["ab"] = [[limpio((datos.get(nombres[str(x)]) or {}).get("dname")) or nombres[str(x)],
                    (datos.get(nombres[str(x)]) or {}).get("img") or ""] for x in usadas]
        tal = []
        cuenta = collections.Counter(nombres[str(x)] for _, o in l for x in set(o) if es_talento(x))
        for nivel in (1, 2, 3, 4):
            par = [t["name"] for t in talentos.get(h, []) if t.get("level") == nivel]
            total = sum(cuenta[p] for p in par)
            tal.append([[limpio((datos.get(p) or {}).get("dname")), round(100 * cuenta[p] / total)] for p in par] if total >= 20 else [])
        d["tal"] = tal
        out[h] = d
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--partidas", default="partidas.db", help="base que llena entrenar.py")
    ap.add_argument("--db", default="habilidades.db")
    ap.add_argument("--out", default="habilidades.json")
    ap.add_argument("--new", type=int, default=900, help="partidas nuevas por corrida; cada una es una llamada a OpenDota")
    ap.add_argument("--key", default=os.environ.get("OPENDOTA_KEY"))
    ap.add_argument("--delay", type=float, default=1.2)
    a = ap.parse_args()
    if not os.path.exists(a.partidas):
        sys.exit("Todavía no hay partidas: primero tiene que correr entrenar.py.")
    src = sqlite3.connect(f"file:{os.path.abspath(a.partidas)}?mode=ro", uri=True, timeout=60)
    r = src.execute("SELECT v FROM meta WHERE k='patch'").fetchone()
    parche, desde = json.loads(r[0]) if r else ["", 0]
    db, api = abrir(a.db), Api(a.key, a.new + 60, a.delay)
    cand = [(i, team(x) + team(y), t) for i, x, y, t in
            src.execute("SELECT id, a, d, t FROM partidas WHERE t>=? ORDER BY id DESC LIMIT 40000", (desde,))]
    if a.new:
        print(f"Habilidades: buscando el orden en hasta {a.new} partidas de tu rango…", flush=True)
        print(f"  {recoger(api, db, cand, a.new)} partidas nuevas.")
    try:
        nombres, datos = api.get("/constants/ability_ids"), api.get("/constants/abilities")
        ha, heroes = api.get("/constants/hero_abilities"), api.get("/constants/heroes")
    except SinRespuesta as e:
        sys.exit(f"{e}. Lo recogido queda guardado; se publica en la próxima corrida.")
    talentos = {int(i): (ha.get(h.get("name")) or {}).get("talents") or [] for i, h in heroes.items()}
    db.execute("DELETE FROM subidas WHERE t<?", (desde,))
    db.commit()
    filas = [(h, rol, [int(x) for x in o.split(",")]) for h, rol, o in db.execute("SELECT heroe, rol, orden FROM subidas")]
    res = resumir(filas, nombres, datos, talentos)
    n = db.execute("SELECT COUNT(DISTINCT partida) FROM subidas").fetchone()[0]
    tmp = a.out + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump({"v": 1, "parche": parche, "partidas": n, "heroes": res}, f, ensure_ascii=False, separators=(",", ":"))
    os.chmod(tmp, 0o644)
    os.replace(tmp, a.out)
    print(f"Listo: orden de habilidades de {len(res)} héroes con {n} partidas.")


if __name__ == "__main__":
    main()
__DOTA_ARCHIVO_4__
cat > "$TMP/gsi_server.py" <<'__DOTA_ARCHIVO_5__'
#!/usr/bin/env python3
"""Receptor de Dota 2 (Game State Integration) y del lector de pantalla.

POST /gsi        Dota envía tu héroe, tu lado y la fase (Valve no manda nada de los demás).
POST /gsi/picks  lector.py envía los héroes de cada casilla y los bans.
GET  /gsi/state  la página y el lector leen el estado combinado.
POST /gsi/roshan la página o el overlay avisan que murió Roshan (o deshacen ese aviso).
POST /gsi/vista  la página manda lo que debe mostrar overlay.py.
GET  /gsi/history  historial de partidas; POST /gsi/draft, /gsi/result, /gsi/import y
                   /gsi/forget lo completan.
Solo usa la biblioteca estándar de Python.
"""
import argparse, hmac, json, os, re, sqlite3, threading, time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

SELECTION = "DOTA_GAMERULES_STATE_HERO_SELECTION"
LOCK = threading.Lock()
STATE, PICKS, VISTA = {}, {}, {}
OVERLAY_NUEVO = 16  # la versión de overlay.py que va con este servidor
RELOJ = {}
ROSHAN = {}  # n: veces que murió; t: cuándo; vence: cuándo se acaba el Aegis. Todo en segundos del reloj de la partida
VISTOS = set()  # eventos de Dota ya contados: llegan repetidos, y deshacer no debe revivirlos
ALIJO = {}   # desde: cuándo empezó a haber algo en el alijo
OVERLAY = [0.0]  # última vez que overlay.py preguntó
PRUEBA = [0.0]  # hasta cuándo el overlay muestra un ejemplo aunque no haya partida
TOKEN = ""
DB = None
DRAFTING = (SELECTION, "DOTA_GAMERULES_STATE_STRATEGY_TIME")
LIVE = "DOTA_GAMERULES_STATE_GAME_IN_PROGRESS"
POST = "DOTA_GAMERULES_STATE_POST_GAME"


class History:
    """Una fila por partida. Se llena sola con lo que manda Dota y el lector; la página agrega
    tus correcciones y el porcentaje que calculó. Solo se escribe cuando algo cambia."""
    COLS = ("t", "team", "own", "started", "win", "kills", "deaths", "assists", "dur", "lector", "web", "p", "od", "mode", "items",
            "gpm", "xpm", "lh", "dn", "hd", "td", "pos")  # rendimiento: hd y td (daño a héroes y a torres) solo los da OpenDota

    def __init__(self, path):
        self.db = sqlite3.connect(path, check_same_thread=False)
        self.db.execute("CREATE TABLE IF NOT EXISTS partidas (id TEXT PRIMARY KEY, t INTEGER, team TEXT, own INTEGER, "
                        "started INTEGER, win INTEGER, kills INTEGER, deaths INTEGER, assists INTEGER, dur INTEGER, "
                        "lector TEXT, web TEXT, p REAL)")
        have = {r[1] for r in self.db.execute("PRAGMA table_info(partidas)")}
        for c, kind in (("od", "TEXT"), ("mode", "INTEGER"), ("items", "TEXT"),
                        *((c, "INTEGER") for c in ("gpm", "xpm", "lh", "dn", "hd", "td", "pos"))):
            if c not in have:
                self.db.execute(f"ALTER TABLE partidas ADD COLUMN {c} {kind}")
        self.db.execute("CREATE TABLE IF NOT EXISTS borradas (id TEXT PRIMARY KEY)")
        self.db.commit()
        self.lock, self.last = threading.Lock(), {}

    def save(self, mid, now, **new):
        new = {k: v for k, v in new.items() if v not in (None, "")}
        with self.lock:
            if self.last.get("id") != mid:
                self.last = {"id": mid}
            if all(self.last.get(k) == v for k, v in new.items()):
                return
            self.last.update(new)
            self.db.execute("INSERT OR IGNORE INTO partidas (id, t) VALUES (?, ?)", (mid, int(now)))
            assert set(new) <= set(self.COLS)
            self.db.execute(f"UPDATE partidas SET {', '.join(k + '=?' for k in new)} WHERE id=?", (*new.values(), mid))
            self.db.commit()

    def set_result(self, mid, win):
        with self.lock:
            self.last = {}
            n = self.db.execute("UPDATE partidas SET win=?, started=1 WHERE id=?", (win, mid)).rowcount
            self.db.commit()
        return n

    def forget(self, mid):
        with self.lock:
            self.last = {}
            self.db.execute("DELETE FROM partidas WHERE id=?", (mid,))
            self.db.execute("INSERT OR IGNORE INTO borradas VALUES (?)", (mid,))
            self.db.commit()

    def load(self, rows):
        """Partidas de OpenDota: crea las que faltan y completa las que Dota ya había registrado."""
        n = 0
        with self.lock:
            self.last = {}
            gone = {r[0] for r in self.db.execute("SELECT id FROM borradas")}
            for r in rows:
                if r["id"] in gone:
                    continue
                n += self.db.execute("INSERT OR IGNORE INTO partidas (id, t) VALUES (?, ?)", (r["id"], r["t"])).rowcount
                keys = [k for k in r if k != "id" and r[k] is not None]
                self.db.execute(f"UPDATE partidas SET started=1, {', '.join(k + '=?' for k in keys)} WHERE id=?",
                                (*(r[k] for k in keys), r["id"]))
            self.db.commit()
        return n

    def list(self, limit=3000):
        with self.lock:
            rows = self.db.execute(f"SELECT id, {', '.join(self.COLS)} FROM partidas WHERE started=1 "
                                   "ORDER BY t DESC LIMIT ?", (limit,)).fetchall()
        out = []
        for r in rows:
            d = dict(zip(("id", *self.COLS), r))
            a, b, od = (json.loads(d.pop(k) or "{}") for k in ("web", "lector", "od"))
            size = lambda x: sum(v > 0 for k in ("radiant", "dire") for v in x.get(k, []))
            best = a if size(a) >= size(b) else b  # manda la página, salvo que estuviera cerrada
            d["items"] = json.loads(d["items"] or "[]")
            d["radiant"], d["dire"] = ([v for v in best.get(k, []) if v > 0] for k in ("radiant", "dire"))
            if od:  # OpenDota sabe con certeza quién jugó
                same = all(sorted(d[k]) == sorted(od[k]) for k in ("radiant", "dire"))
                d["radiant"], d["dire"] = od["radiant"], od["dire"]
            if best is not a or (od and not same):
                d["p"] = None  # ese porcentaje era de un draft incompleto o mal leído
            out.append(d)
        return out


def record(d, s, now):
    """Guarda lo que Dota dice de la partida en curso."""
    m, p = obj(d, "map"), obj(d, "player")
    if not DB or not s["match_id"] or not s["team"] or m.get("customgamename"):
        return
    num = lambda v: v if type(v) is int else None
    new = {}
    if s["game_state"] in (LIVE, POST):
        new.update(team=s["team"], own=s["hero_id"] or None, started=1)
        if m.get("win_team") in ("radiant", "dire"):
            new.update(win=int(m["win_team"] == s["team"]), kills=num(p.get("kills")), deaths=num(p.get("deaths")),
                       assists=num(p.get("assists")), dur=num(m.get("clock_time")), gpm=num(p.get("gpm")), xpm=num(p.get("xpm")),
                       lh=num(p.get("last_hits")), dn=num(p.get("denies")),
                       items=json.dumps(s["items"]) if s["items"] else None)
    if new:
        DB.save(s["match_id"], now, **new)


def obj(d, k):
    v = d.get(k)
    return v if isinstance(v, dict) else {}


def bag(d):
    """Tus items (inventario, mochila y alijo), o None si el .cfg es viejo y no los envía."""
    it = obj(d, "items")
    if not it:
        return None
    names = [obj(it, k).get("name") for k in sorted(it) if k.startswith(("slot", "stash"))]
    return [n[5:] for n in names if isinstance(n, str) and n.startswith("item_")]


def ulti(d):
    """[nombre, segundos que faltan] de tu ulti; None si no la has aprendido o es pasiva; False si el .cfg es viejo."""
    if not isinstance(d.get("abilities"), dict):
        return False
    for k in sorted(d["abilities"]):
        a = obj(d["abilities"], k)
        if a.get("ultimate") is True and a.get("passive") is not True and type(a.get("level")) is int and a["level"] > 0 \
                and isinstance(a.get("name"), str) and re.fullmatch(r"[a-z0-9_]{1,80}", a["name"]):
            cd = a.get("cooldown")
            return [a["name"], max(0, round(cd)) if type(cd) in (int, float) else 0]
    return None



NOMBRE = re.compile(r"[a-z0-9_]{1,80}")
entero = lambda v: v if type(v) is int and v >= 0 else None
segundos = lambda v: max(0, round(v)) if type(v) in (int, float) else 0


def ulti_ok(d):
    """Si Dota dice que tu ulti se puede lanzar ya (aprendida, sin recarga y con maná). None si no lo dice."""
    for a in obj(d, "abilities").values():
        if isinstance(a, dict) and a.get("ultimate") is True and a.get("passive") is not True and type(a.get("can_cast")) is bool:
            return a["can_cast"]
    return None


def habilidades(d):
    """[[nombre, nivel, es la ulti], ...] de lo que ya subiste, o None si el .cfg es viejo."""
    if not isinstance(d.get("abilities"), dict):
        return None
    l = [obj(d["abilities"], k) for k in sorted(d["abilities"])[:40]]
    return [[a["name"], a["level"], a.get("ultimate") is True] for a in l
            if isinstance(a.get("name"), str) and NOMBRE.fullmatch(a["name"]) and type(a.get("level")) is int and 0 < a["level"] < 10]


def poderes(d):
    """Los nombres de tus poderes, aprendidos o no, en el orden de Dota."""
    a = obj(d, "abilities")
    l = [obj(a, k).get("name") for k in sorted(a, key=lambda k: (len(k), k))[:12]]
    return [n for n in l if isinstance(n, str) and NOMBRE.fullmatch(n)]


def talentos(h):
    """Cuántos talentos llevas, o None si no lo dice."""
    l = [h[f"talent_{i}"] for i in range(1, 9) if type(h.get(f"talent_{i}")) is bool]
    return sum(l) if l else None


def alijo(d):
    """Lo que tienes en el alijo de la base, o None si el .cfg es viejo."""
    it = obj(d, "items")
    l = [obj(it, k).get("name") for k in sorted(it) if k.startswith("stash")]
    return [n[5:] for n in l if isinstance(n, str) and n.startswith("item_") and NOMBRE.fullmatch(n[5:])] if it else None


def varita(d):
    """Cargas de la vara o varita que llevas puesta y lista para usar; 0 si no hay."""
    for i in range(6):
        a = obj(obj(d, "items"), f"slot{i}")
        if a.get("name") in ("item_magic_stick", "item_magic_wand") and not segundos(a.get("cooldown")):
            n = entero(a.get("charges"))
            return (entero(a.get("item_charges")) if n is None else n) or 0
    return 0


# --- Roshan (parche 7.42): reaparece entre 8 y 11 minutos después; cada muerte quita un minuto, hasta 5 a 8 ---
def ventana(n):
    lo = max(5, 9 - n) * 60
    return lo, lo + 180


def roshan_muere(t, de_dota=False):
    """Apunta una muerte. Dos avisos seguidos son la misma; si uno viene de Dota, esa hora es la buena."""
    if ROSHAN and abs(t - ROSHAN["t"]) < 240:
        if de_dota and not ROSHAN["dota"]:
            ROSHAN.update(t=t, vence=t + 300, dota=True)
        return
    antes = dict(ROSHAN)  # con su propio «antes»: se puede deshacer más de una
    ROSHAN.update(n=ROSHAN.get("n", 0) + 1, t=t, vence=t + 300, dota=de_dota, antes=antes)


def eventos(d, clock):
    """Si Dota cuenta que murió Roshan o que alguien tomó el Aegis, no hace falta avisarlo a mano."""
    ev, juego = d.get("events"), obj(d, "map").get("game_time")
    ev = list(ev.values()) if isinstance(ev, dict) else ev
    if not isinstance(ev, list) or type(juego) is not int or clock is None:
        return
    ev = [e for e in ev if isinstance(e, dict) and type(e.get("game_time")) is int and e["game_time"] <= juego]
    for e in sorted(ev, key=lambda e: e["game_time"]):
        t, que = e["game_time"] - juego + clock, e.get("event_type")
        if que not in ("roshan_killed", "aegis_picked_up", "aegis_denied") or (que, e["game_time"]) in VISTOS:
            continue
        if que == "roshan_killed":
            if not ROSHAN or t > ROSHAN["t"] - 240:  # los de antes ya se contaron
                roshan_muere(t, True)
        elif ROSHAN and t > ROSHAN["t"] - 240:  # marcada a mano, la muerte puede quedar unos segundos tarde
            ROSHAN["vence"] = t + 300 if que == "aegis_picked_up" else None  # los cinco minutos corren desde que se toma
        else:
            continue  # el Aegis de una muerte que aún no se conoce: se mira otra vez cuando se repita
        VISTOS.add((que, e["game_time"]))


def on_roshan(d, now):
    with LOCK:
        c = STATE.get("clock")
        if STATE.get("game_state") != LIVE or c is None or now - STATE["t"] > 45 or d.get("match_id") != STATE.get("match_id"):
            return 400
        if d.get("que") == "deshacer":
            antes = ROSHAN.get("antes") or {}
            ROSHAN.clear()
            ROSHAN.update(antes)
        elif d.get("que") == "murio":
            roshan_muere(round(now + RELOJ["d"]) if RELOJ and now - STATE["t"] < 15 else c)
        else:
            return 400
    return 200


def recargas(d):
    """[[item, segundos que faltan], ...] de los items activos que llevas puestos."""
    out = []
    for i in range(6):
        a = obj(obj(d, "items"), f"slot{i}")
        n = a.get("name")
        if isinstance(n, str) and n.startswith("item_") and NOMBRE.fullmatch(n[5:]) and type(a.get("cooldown")) in (int, float):
            out.append([n[5:], segundos(a["cooldown"])])
    return out


def tp(d):
    """Cuántos TP llevas en su casilla, o None si no lo dice."""
    a = obj(obj(d, "items"), "teleport0")
    if not a:
        return None
    n = a.get("charges", a.get("item_charges"))
    return 0 if a.get("name") in (None, "", "empty") else n if type(n) is int else 1  # sin cargas: botas de viaje


def compact(d):
    m, p, h = obj(d, "map"), obj(d, "player"), obj(d, "hero")
    name, hid, team = h.get("name"), h.get("id"), p.get("team_name")
    match = str(m.get("matchid") or "")
    return {
        "game_state": str(m.get("game_state") or ""),
        "match_id": match if match != "0" else "",
        "team": team if team in ("radiant", "dire") else "",
        "hero_name": name if isinstance(name, str) and name.startswith("npc_dota_hero_") else "",
        "hero_id": hid if type(hid) is int and hid > 0 else 0,
        "player": str(p.get("name") or ""),
        "slot": p["team_slot"] % 5 if type(p.get("team_slot")) is int and p["team_slot"] >= 0 else None,
        "gold": p["gold"] if type(p.get("gold")) is int else None,
        "items": bag(d),
        "level": h["level"] if type(h.get("level")) is int else None,
        "clock": m["clock_time"] if type(m.get("clock_time")) is int else None,
        "paused": m.get("paused") is True,
        "ulti": ulti(d),
        "habs": habilidades(d),
        "poderes": poderes(d),
        "tals": talentos(h),
        "recargas": recargas(d),
        "alijo": alijo(d),
        "varita": varita(d),
        "tp": tp(d),
        "ulti_ok": ulti_ok(d),
        "vida": entero(h.get("health_percent")),
        "mana": entero(h.get("mana_percent")),
        "muertes": entero(p.get("deaths")),
        "inseguro": entero(p.get("gold_unreliable")),  # el oro que se puede perder al morir
        "vivo": h.get("alive") is not False,
        "wards": segundos(m["ward_purchase_cooldown"]) if type(m.get("ward_purchase_cooldown")) in (int, float) else None,
        "buyback": h["buyback_cost"] if type(h.get("buyback_cost")) is int else None,
        "buyback_cd": h["buyback_cooldown"] if type(h.get("buyback_cooldown")) is int else 0,
    }


def ids(v, size, low=1):
    return [x for x in v if type(x) is int and low <= x < 1000][:size] if isinstance(v, list) else []


def sincroniza(s, now):
    """Dota manda el reloj en segundos enteros y con algo de retraso. El dato que llega más adelantado es el que
    acaba de cambiar de segundo, así que ese marca la hora real; los demás no la atrasan."""
    if s["clock"] is None or s["paused"]:
        RELOJ.clear()
        return
    d, mid = s["clock"] - now, s["match_id"]
    if RELOJ.get("id") == mid and abs(d - RELOJ["d"]) < 1.7:
        d = max(d, RELOJ["d"] - .03 * min(10, max(0, now - RELOJ["t"])))  # cede de a poco, por si el juego va más lento
    RELOJ.update(id=mid, d=d, t=now)


def on_game(d, now):
    s = compact(d)
    with LOCK:
        new_match = s["match_id"] and s["match_id"] != STATE.get("match_id")
        if new_match or (s["game_state"] == SELECTION and STATE.get("game_state") != SELECTION):
            PICKS.clear()
            VISTA.clear()
            ROSHAN.clear()
            VISTOS.clear()
            ALIJO.clear()
        STATE.clear()
        STATE.update(s, t=now)
        sincroniza(s, now)
        if s["game_state"] == LIVE:
            eventos(d, s["clock"])
        if not s["alijo"] or s["clock"] is None:
            ALIJO.clear()
        elif s["clock"] < ALIJO.setdefault("desde", s["clock"]):
            ALIJO["desde"] = s["clock"]
    record(d, s, now)


def on_picks(d, now):
    with LOCK:
        PICKS.clear()
        # -1 = hay un héroe pero no se reconoció; 0 = casilla vacía
        PICKS.update(radiant=ids(d.get("radiant"), 5, -1), dire=ids(d.get("dire"), 5, -1), bans=ids(d.get("bans"), 30),
                     roles=[r if r <= 5 else 0 for r in ids(d.get("roles"), 5, 0)],
                     version=d.get("version") if type(d.get("version")) is int else 1, t=now)
        mid = STATE.get("match_id")
        slots = {k: PICKS[k] for k in ("radiant", "dire")}
        seen = STATE.get("game_state") in DRAFTING and str(d.get("match_id") or "") == mid
    if DB and mid and seen and any(v > 0 for v in slots["radiant"] + slots["dire"]):
        DB.save(mid, now, lector=json.dumps(slots))


MODES = {1, 2, 3, 4, 5, 16, 22, 23}  # con draft de verdad: ni eventos, ni arcade, ni Ability Draft


def from_opendota(m):
    """Una fila de /players/{id}/matches, o None si no sirve."""
    if not isinstance(m, dict):
        return None
    mid, t, slot, hero = m.get("match_id"), m.get("start_time"), m.get("player_slot"), m.get("hero_id")
    if not (type(mid) is int and type(t) is int and type(slot) is int and type(m.get("radiant_win")) is bool) \
            or m.get("game_mode") not in MODES:
        return None
    num = lambda k: m[k] if type(m.get(k)) is int else None
    side = {"radiant": [], "dire": []}
    for k, p in obj(m, "heroes").items():
        if k.isdigit() and isinstance(p, dict) and type(p.get("hero_id")) is int and p["hero_id"] > 0:
            side["radiant" if int(k) < 128 else "dire"].append(p["hero_id"])
            if int(k) == slot and not hero:
                hero = p["hero_id"]
    return {"id": str(mid), "t": t, "team": "radiant" if slot < 128 else "dire", "own": hero if type(hero) is int and hero > 0 else None,
            "win": int(m["radiant_win"] == (slot < 128)), "kills": num("kills"), "deaths": num("deaths"), "assists": num("assists"),
            "dur": num("duration"), "mode": m["game_mode"],
            "gpm": num("gold_per_min"), "xpm": num("xp_per_min"), "lh": num("last_hits"), "dn": num("denies"),
            "hd": num("hero_damage"), "td": num("tower_damage"),
            "od": json.dumps(side) if len(side["radiant"]) == len(side["dire"]) == 5 else None}


def on_vista(d, now):
    """Resumen para el overlay. Se guarda solo lo esperado y con largo limitado."""
    if d.get("prueba") is True:
        PRUEBA[0] = now + 12
        return 200
    txt = lambda v: v[:48] if isinstance(v, str) else ""
    num = lambda v, top: v if type(v) is int and 0 <= v <= top else None
    pair = lambda v: v if isinstance(v, list) and len(v) == 2 else ["", ""]
    ico = lambda v: v if isinstance(v, str) and re.fullmatch(r"(heroes|items|abilities)/[a-z0-9_]{1,80}", v) else ""
    fila = lambda r: [txt(r[0]), r[1][:80] if isinstance(r[1], str) else "", ico(r[2])] if isinstance(r, list) and len(r) == 3 and txt(r[0]) else None
    filas = lambda v, n: [f for f in map(fila, v[:n]) if f] if isinstance(v, list) else []
    td = obj(d, "tienda")
    grupos = [g for g in td["contra"][:3] if isinstance(g, dict)] if isinstance(td.get("contra"), list) else []
    panel = {"sug": filas(td.get("sug"), 4), "contra": [{"t": txt(g.get("t")), "h": [i for i in map(ico, g["h"][:3]) if i] if isinstance(g.get("h"), list) else [],
                                                       "its": filas(g.get("its"), 2)} for g in grupos]}
    icos = d["icos"] if isinstance(d.get("icos"), list) else []
    rows = [(txt(a), txt(b), ico(icos[i]) if i < len(icos) else "") for i, (a, b) in enumerate(map(pair, d["rows"][:4]))] if isinstance(d.get("rows"), list) else []
    name, left = pair(d.get("item"))
    tip = fila(d.get("tip"))
    with LOCK:
        if str(d.get("match_id") or "") != STATE.get("match_id", ""):
            return 400  # de otra partida
        VISTA.clear()
        VISTA.update(pct=num(d.get("pct"), 100), title=txt(d.get("title")), rows=[r[:2] for r in rows if r[0]],
                     icos=[r[2] for r in rows if r[0]],  # aparte: un overlay viejo espera filas de dos
                     item=[txt(name), num(left, 99999)] if txt(name) and num(left, 99999) is not None else None,
                     tienda=panel if panel["sug"] or panel["contra"] else None,
                     item_ico=ico(d.get("item_ico")), tip=tip,
                     voz="toca" if d.get("voz") == "toca" else "",
                     flecha=d.get("flecha") is True,
                     sube=txt(d.get("sube")), sube_ico=ico(d.get("sube_ico")), nivel=num(d.get("nivel"), 30),
                     recarga=[x for x in d["recarga"][:6] if isinstance(x, str) and NOMBRE.fullmatch(x)] if isinstance(d.get("recarga"), list) else [],
                     avisos=[txt(x) for x in d["avisos"][:40]] if isinstance(d.get("avisos"), list) else [], t=now)
    return 200


def on_web(path, d, now):
    """Lo que manda la página. Devuelve el código HTTP."""
    if path == "/gsi/vista":
        return on_vista(d, now)
    if path == "/gsi/roshan":
        return on_roshan(d, now)
    if path == "/gsi/import":
        if not DB or not isinstance(d.get("matches"), list):
            return 400
        DB.load([r for r in map(from_opendota, d["matches"][:3000]) if r])
        return 200
    mid = d.get("match_id")
    if not DB or not isinstance(mid, str) or not mid.isdigit() or len(mid) > 20:
        return 400
    if path == "/gsi/forget":
        DB.forget(mid)
    elif path == "/gsi/result":
        if type(d.get("win")) is not bool:
            return 400
        return 200 if DB.set_result(mid, int(d["win"])) else 404
    else:
        if d.get("team") not in ("radiant", "dire"):
            return 400
        p = d.get("p")
        DB.save(mid, now, team=d["team"], own=(ids([d.get("own")], 1) or [None])[0],
                pos=d.get("pos") if type(d.get("pos")) is int and 1 <= d["pos"] <= 5 else None,
                web=json.dumps({k: ids(d.get(k), 5) for k in ("radiant", "dire")}),
                p=round(float(p), 4) if type(p) in (int, float) and 0 < p < 1 else None)
    return 200


def snapshot(now):
    with LOCK:
        s, p, v, r, ro, al = dict(STATE), dict(PICKS), dict(VISTA), dict(RELOJ), dict(ROSHAN), dict(ALIJO)
    out = {"connected": False}
    if s:
        age = now - s.pop("t")
        out = {**s, "age": round(age, 1), "connected": age < 45}  # Dota manda señal cada 10-30 s
        if r and age < 15:
            out["hora"] = round(now + r["d"], 2)  # el reloj del juego en este instante
        if ro and out["game_state"] == LIVE:
            lo, hi = ventana(ro["n"])
            out["roshan"] = {"n": ro["n"], "desde": ro["t"] + lo, "hasta": ro["t"] + hi, "vence": ro["vence"]}
        out["alijo_s"] = out["clock"] - al["desde"] if al and out.get("clock") is not None else 0
    if p and now - p["t"] < 600:
        age = round(now - p.pop("t"), 1)
        out["picks"] = {**p, "age": age}
    if v:
        out["vista"] = {**v, "age": round(now - v.pop("t"), 1)}
        out["vista"].pop("t")
    out["prueba"] = max(0, round(PRUEBA[0] - now, 1))
    out["overlay"], out["overlay_v"] = now - OVERLAY[0] < 10, OVERLAY_NUEVO
    return out


class Handler(BaseHTTPRequestHandler):
    timeout = 15

    def reply(self, code, body):
        b = json.dumps(body).encode()
        self.send_response(code)
        self.send_header("Content-Type", "application/json")
        self.send_header("Cache-Control", "no-store")
        self.send_header("Content-Length", str(len(b)))
        self.end_headers()
        self.wfile.write(b)

    def do_POST(self):
        path = self.path.split("?")[0].rstrip("/")
        web = path in ("/gsi/draft", "/gsi/result", "/gsi/forget", "/gsi/import", "/gsi/vista", "/gsi/roshan")
        if path not in ("/gsi", "/gsi/picks") and not web:
            return self.reply(404, {"error": "ruta"})
        try:
            n = int(self.headers.get("Content-Length") or 0)
            if not 0 < n <= 2_000_000:
                return self.reply(413, {"error": "tamaño"})
            d = json.loads(self.rfile.read(n))
            if not isinstance(d, dict):
                raise ValueError
        except ValueError:
            return self.reply(400, {"error": "json"})
        if web:
            if "application/json" not in (self.headers.get("Content-Type") or ""):  # así otra web no puede escribir aquí
                return self.reply(415, {"error": "tipo"})
            code = on_web(path, d, time.time())
            return self.reply(code, {"ok": code == 200})
        token = d.get("token") if path == "/gsi/picks" else obj(d, "auth").get("token")
        if TOKEN and not hmac.compare_digest(str(token or "").encode(), TOKEN.encode()):
            return self.reply(403, {"error": "token"})
        (on_picks if path == "/gsi/picks" else on_game)(d, time.time())
        self.reply(200, {"ok": True})

    def do_GET(self):
        path = self.path.split("?")[0].rstrip("/")
        if path == "/gsi/history":
            return self.reply(200, DB.list() if DB else [])
        if path != "/gsi/state":
            return self.reply(404, {"error": "ruta"})
        if "overlay=1" in self.path:
            OVERLAY[0] = time.time()
        self.reply(200, snapshot(time.time()))

    def log_message(self, *a):
        pass


def backup(src, folder, keep=14):
    """Copia consistente del historial, aunque el receptor lo esté usando."""
    if not os.path.exists(src):
        return
    os.makedirs(folder, exist_ok=True)
    dst = os.path.join(folder, time.strftime("historial-%Y-%m-%d.db"))
    a, b = sqlite3.connect(src), sqlite3.connect(dst + ".tmp")
    a.backup(b)
    a.close(); b.close()
    os.replace(dst + ".tmp", dst)
    for old in sorted(f for f in os.listdir(folder) if f.startswith("historial-") and f.endswith(".db"))[:-keep]:
        os.remove(os.path.join(folder, old))
    print("Copia del historial:", dst)


def main():
    global TOKEN, DB
    ap = argparse.ArgumentParser()
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--port", type=int, default=3001)
    ap.add_argument("--token-file", default="")
    ap.add_argument("--db", default="", help="archivo del historial de partidas")
    ap.add_argument("--respaldar", metavar="CARPETA", help="copia --db a esa carpeta y termina")
    a = ap.parse_args()
    if a.respaldar:
        return backup(a.db, a.respaldar)
    if a.db:
        DB = History(a.db)
    if a.token_file:
        with open(a.token_file) as f:
            TOKEN = f.read().strip()
    print(f"Receptor en http://{a.host}:{a.port}/gsi (token: {'sí' if TOKEN else 'no'})", flush=True)
    ThreadingHTTPServer((a.host, a.port), Handler).serve_forever()


if __name__ == "__main__":
    main()
__DOTA_ARCHIVO_5__
cat > "$TMP/lector.py" <<'__DOTA_ARCHIVO_6__'
#!/usr/bin/env python3
"""Lector de pantalla para el asistente de draft de Dota 2 (corre en tu PC con Windows).

Solo mira la pantalla mientras Dota avisa (Game State Integration) que estás en la
selección de héroes. No toca el juego ni su memoria.

- Picks: la barra de arriba muestra el retrato del héroe en la casilla de cada jugador.
  Se compara con los retratos oficiales. Las 5 de la izquierda son Radiant y las 5 de
  la derecha, Dire.
- Posiciones: la etiqueta bajo el nombre de cada compañero (Off Lane, Support...).
- Bans: casillas apagadas y tachadas del panel de héroes que nadie tiene arriba.

Envía los IDs de los héroes a tu servidor (POST /gsi/picks).

Uso normal: doble clic en iniciar-lector.bat. Además:
  py -3 lector.py --calibrar           guarda diagnostico.png con lo que ve ahora mismo
  py -3 lector.py --imagen captura.png lo mismo, con una captura guardada
"""
import argparse, base64, json, os, sys, time, urllib.request
from datetime import datetime

import cv2
import numpy as np

VERSION = 3
APPDIR = os.path.dirname(os.path.abspath(__file__))  # todo queda junto a este archivo
LOG = os.path.join(APPDIR, "lector.log")
CDN = "https://cdn.cloudflare.steamstatic.com"

# --- Medidas a 1080 de alto. La X se cuenta desde el centro de la pantalla. ---
SLOTS = {"radiant": [-691, -567, -443, -319, -195], "dire": [192, 317, 443, 567, 691]}
PATCH_W, PATCH_H, PATCH_Y = 66, 46, 14          # centro de la casilla: evita bordes inclinados e insignias
WORK = 0.5                                      # se compara a media resolución: rápido y suficiente
PORTRAIT_H = (66, 70, 75, 80, 86)               # altos probados para el retrato completo
BLOCKS = [("str", 134, 6), ("agi", 455, 6), ("int", 776, 6), ("all", 1097, 4)]
PITCH_X, PITCH_Y, TILE_W, TILE_H, TOP = 51.2, 83.0, 44, 74, 210
MIN_SCORE, MIN_GAP = 0.62, 0.08                 # parecido mínimo y ventaja sobre el segundo héroe
BAN_STD, BAN_MAX, BAN_RED = 20.0, 115, 15.0      # casilla tachada: sin contraste, apagada y rojiza
SELECTION = {"DOTA_GAMERULES_STATE_HERO_SELECTION", "DOTA_GAMERULES_STATE_STRATEGY_TIME"}
EMPTY, UNKNOWN = 0, -1

# Etiquetas de posición tal como las dibuja Dota en inglés, recortadas de una captura a 1080p:
# 1 Safe Lane, 2 Mid Lane, 3 Off Lane, 4 Support, 5 Hard Support
ROLE_Y0, ROLE_Y1, ROLE_HALF, ROLE_MIN = 100, 128, 60, 0.72
ROLE_PNG = {
    1: (
        "iVBORw0KGgoAAAANSUhEUgAAAEcAAAAPCAAAAACT0I3CAAACjElEQVQ4EW3Bb0jcBQDG8e/T+Wecxxw5A4cEthfeBj/2Lk6zERGl"
        "FhhEo14EG+jc4CY7X9j2Il/IWPSXkJF7M64XeyGUEJgaLgZFavkmt92Kzdakm4baMcZu1sz59Dsr2ZGfjxICCRESIBAIUyBMyBgT"
        "MhgMBhswNmA1CIRM1yPQj1B0RRhR4KbHLv8MGGNCxoAx2IRsDFaDEMgHduVj9KO650v4YUr8oyGe+e2WAYPpvDxpMBiDMWBssBpB"
        "oH3P5JfrZsdEx/VvVHuLf72au4gpMKbjyhTGgDHYgDHGagQhH/9jYff6GcSxiRksiJdl1qluXf5xzlW1C0uAac98Z8zesksP2Pb4"
        "tdrtGXB1XXYeq0EkSz86nl/cvTQI6JWdX/0i056PxIZyz8ZXlz/fX5979MZFjDsyU5gj+UhscOmpxF2VrZ3Rc3t/r5odsRISKfLL"
        "dReuCgEvPXHla0C0RoZ5/ddvqw98vF5yNH3XqD0zCQa3RYYqjkxM0nHj6hvvr5d2D9xWQKgX+igw8GTzT5/SEq+ILJ4leXPkhUQe"
        "YqPTQM/MONAar4gsDlSmTq1x8K9cIg+x0WkFQG9fL31sMPDarg+bmoZm22rOkrw5sj9xHpgn1DMzDk83fTb7cs1AZerUGgfXsonz"
        "wDwKKDtBOttLHwXb66fpXE237vmAw+X9Ss59EU1d+J6WMUJvXvoSXtzznjrL+ytTp+9z6MFQ9/g0LWMo4C2ls/wn3hYpyaXvKbmD"
        "O9G3dWxu2EFzVNlzhE6Ww8q7XTu4Ez1d1fXOCof4JGiOKnsOBWwyBaUlf2KIrlDEbKq4Z0A8TAGbzAYB5n/MQ4woooCtmC2YTUYU"
        "UcBWTEimmAkJAxZF/gZ5gxjUiXWhnAAAAABJRU5ErkJggg=="),
    2: (
        "iVBORw0KGgoAAAANSUhEUgAAAEQAAAAPCAAAAAB45zbBAAACm0lEQVQ4EX3B70/UBQDH8fen05DgwIYysgeuLVBWrVTEO38Ut5U0"
        "YA61SMeSB07HUNcm/0ZkG4s1Nh+Ina7aam7Rsu2Yp0g/1Aed0jq1/HFoic1fqKDI99P3pFZzs9dLjUIIIYFESCCmmTxjCAAbYwwB"
        "GBMYYzUiCaFW+m8JWYiQMHnWy2O/GmMDxsYYm0AmwNhqQpsA71sT/ea69Or4MQGrxk+w7FKOkBKkDF7/y0nAxsbYGGxjW01tXDgs"
        "lkbKxo7dl14v+3ISZq/Ofc+C0etgqIkOYGjODmOMMTYG29gEVhNtfZKWLGQ/iIaS3HciMef3QZXdnoAnn70/r2gAQ3N2GFvzZ54J"
        "mFmem1t0znbpvCt/Blaj2vpEvOJA69AFUPNvC7++O3flpeJDbrh4ytUv3IyUXB0weG122PDWnUjRVzdfWnxHM6b2sazq2uxzaauR"
        "jUcuLy/rJ1HxKaLlh2cK06tHCsq/5c2Lw9GGgzeIPZUyeF32FDbmtSdSszYcz7D+/Nl1u4PI5r1jihF//o/neqFuSRfQ+UVuR6a6"
        "O1HZy5bT6VXVvdDwdJJQR2YQqKsqiozuibZ/MEXL5LXa21B8MKMYdI71AjtHPwHt7Lta/+LQ0IpXPmLL6XRtTQ80lSYJdWQGoWb5"
        "gfP1FXui7bse0PJgpPZz4AqKQSdw7+dFXZjyTT3jtCZZumIXW7PpyPbjRwvfnkoS2nbyMCQWfOx3C3YXt384SctUf0fqJ+oOoTgm"
        "NOO9Iz8ClWu6yFuceJ/2Mynm15cElyNJQjsK4G7P5lJuFXaXbO2e4B1/VvVGoUb2ozgPmcqzPGQwjzdrgpAJCTAhxZlmMc1g/kvm"
        "ESZP5BlQnEeZfxkEmP+lGOIfJiTyzDSLv5nH+gsVkS2eTnD4JAAAAABJRU5ErkJggg=="),
    3: (
        "iVBORw0KGgoAAAANSUhEUgAAAD8AAAAPCAAAAAB2TkiuAAACZklEQVQoFV3B20sUaADG4d+LDbqmSIJs1EVbFyl0lYO2jUQRHaS7"
        "DbID1Dgu2YktRQj/hgw6WdQSe+VetEREGBFhaZFF2YEdh2TZwpmytCy3AyKp8+6nRkTPo5hAQgIhBEgEEpgZBgwYG4whi7FRbE8e"
        "X9x+LATkZAXi55Le/mUlvf3GYAIbyAI2xjYo1shXJwVzVxUzlnwIlWWpoXllqaEXkEj2YDAG27LB2MaqaiA4zn6gVVpYnbzNopUD"
        "17TxXScb33UBjvc+MBiMMQYbY4yqGoA/hw8QtIpf/70FFG++Mrp+uG903XBfGhxP9YApjaSyzp3/dF7hE0PxgoFXoKoG4BjaOwta"
        "mf/L6ayAmpHxsvE3H0vH37Rj4qkeTN3HnMLzw5WVnxSZ/J1VZW+Ln161Yo3A4LnCOnh5gaWxUwKxIf/8lkw3WzLdAtem7hPYG3Iu"
        "zU7cvef4s76txycjv519r2ikCdqGmoAWWFBzWCC2/9ceT3exI91FUJ+8A6xYnJ/zuq2g/ugEm8ZHKj5BwdVHitIMhw4SHBIcSN4Q"
        "zKlr/6c23Uk83SmgPtkN5csvPV/zY9vsXUcm2TQxUPEXeBBFoZlpLYCWVN+/qYXVgxepzVxXPHODYHfqFqwsPcO23D8Kdh2dcM3k"
        "5T0dj1ndgaJAM0ELwuintUV8/rsLJTIdJDIdBPtyYfR0oogPP5wo2nlijM0+V7omXy/arChBpKnFAmEEeWMgEN/JG7MBAwYDtqIE"
        "QoCYIqYJEN+wyBKYwATGqFwEQiBmCAsQ3zFgphkwBpUjAiEQM4QRU8QXZoqZYmEwYP8PCjMSQHAjDuoAAAAASUVORK5CYII="),
    4: (
        "iVBORw0KGgoAAAANSUhEUgAAAD8AAAAPCAAAAAB2TkiuAAACa0lEQVQoFV3B/2vUdQDH8edruznnSTI9htCFMFYoGCbdQYE/KFFQ"
        "TrZbpRISmaA/hdAPvdd/MPCnIoL5BX9IJGu6z9RRSFDQYpGKGip9mojbLWHmLpvhpnX36vO5EXg9HuqVhOS+ESSQSAgwmISNMTY4"
        "gXECGydUkkBNvMlJCQStj1hkUk6AwcY1bJzAOKWSJNS2DU5KiI5ihvhXwIABG2ODsXEK2ziBVVKC7Qxtzp0S0quT11n5B3XGgI2N"
        "MTZOYBt709xlW31I4qkXh5r6Tkmo5+dbQMvKGeiYyayay9XKJrNqLlebMnZT/u59L+mY7JxZunl24pZVkoQotTDUJNCmFRdnROf6"
        "cwvZl06v2cCfahv/vXMj97Rs7I6f3vhXdmpsXWG+eim/5p+FkQWV6H7icyEhJEExf+Mama2jf2dfjtx7oey1XWd4/adJ1j0z3Nbz"
        "7W29cXHi7bEb1Hpv/2irQOBsN99deVhbNk/quVd+Ob10/0cLuT0DhChG4WAlRDEKB9c/+wlszxz/cLBi9pa/BhUInO0GbnZy6Ryp"
        "vtWf6oMjd3N7BghRTPu+A9UQxbTvO/DC8x/DztoX/YMVs3f6K1CBwLFdJH77TLC86zLvPDrO++e/71k7QLg62rqj+Sjh6mjrjuaj"
        "Lft/GH/yrZGJMFjB797/UlaBut1T34hEV3dzpnJsnuIW7rUfmg0Psi6fqBIeZF0+UXXX1rbq+Njy947cgQ2vVQ/PqkAjtzQ/BExd"
        "iGJSIYpJGGQepwKNLFKmLkQxqRDFJMz/qcgi08DU9Q/HpPqHY+pMIxVZZBqYuvw0dflp/mMe9y/K1jOUXz6WPQAAAABJRU5ErkJg"
        "gg=="),
    5: (
        "iVBORw0KGgoAAAANSUhEUgAAAF0AAAAPCAAAAACjXJzjAAADdElEQVQ4EVXB/3PPBQDH8efr88WXjx0mx4oopVFxhDupMxeNa4x1"
        "py6XVXei8+Xz8a8ov3BlN33TiiMf3VXOUtgmqt3c2PH5ZDYsh+0jDNvn/Wqf7SM8HnpDEiKEhBBCSEggAULkmBxjjDHGBmNjY2Pj"
        "AQEBDgiwyiSQUBBBQgghIYk+EsjA1FsXwJjoPWOMIcDG2BgTQEBgApPFAba1FKRBPSE/eVGIirOnERWN55EACZAF8ziGzeg5YVpa"
        "bGOwMTY2BNg4L3A/VIZCrL69V0iI8tRppOWNrRJCIECY6cPqMCxubabwum0wxhgbGxv/L7D9elc9KhOh4D2+EhJi2bkWoeWNrRoX"
        "bbMihVcf77xLdGzP2Fgd4GVNaXD4sQ5TdDk6KjMme8GOjs6MzaaxHZ74T8bRJ1LFF2OlV0+f1VJEaNwlUTHkG6Hyjjbglb9ay26H"
        "YodvPT3tTvbM5Wcn/xspuFaH8bwRJ67Yz0z/4U5B6e5JM+ki9tuVybPpVKy2gymzbxacPzRt7u3s7xMm9XTXqExIQlJvRKg83AvE"
        "/jgvmBM+rvKTl4gtPHyDGbGjMnjW+HNNRJbtvzdsybdeWX+Bqc/t8apjaaYV18RW/tSmdxua19WecfBO+y9o/iY4Vct9a5oaMBuO"
        "NL46ORa+sot4dYaXp+yA0sIaMPDCwpYfh6zbdqewcgvxZAolqjKJZAolqqa++CmUR/Zs3pGByrZaNH8T/T5ZNWorsKapAVh/RHOT"
        "7a+N2UW8OsNLs7bD4pE15Jiyos8U39lZWLmFeDLNiPe39iaSKUZ8sHXmzO1QEezbXNUFle2HUMlG4OOACW82/gqsOVUPrD9aULyD"
        "twbv1KbqDOF1J+uHVAQ1wLCJzbzds5sNJ+uXFG8h3nxw0IrQLieafx68IvR19KO6E0UrD/ydqMqYVTe/RyUbObgI6PzS9Fl76hiw"
        "vu7P1cO5MXTb0A+/uA7jFw0PLodrgIlLIuHr33UzYz6ZkdVd8e6YL+7NEu+OuX1fL0+VDg0ajsfWfn4NP784u1MlYLCQecTgu2By"
        "BJi8SPguJi9+IEVOPJk2iD5mgAWoBMwjBCbPgOhnHmL6xQ+kyIkn01jkmAEWoAUYzEMEmAEGRJ55wOQkkilyEvvTPGDu0wIwOSZP"
        "gBF9TB+L+8wDBoo6QJiiDh5m8v4DZL7CruHeUkkAAAAASUVORK5CYII="),
}
ROLE_TPL = {k: cv2.imdecode(np.frombuffer(base64.b64decode(v), np.uint8), cv2.IMREAD_GRAYSCALE) for k, v in ROLE_PNG.items()}


def log(*a):
    line = datetime.now().strftime("%H:%M:%S ") + " ".join(str(x) for x in a)
    try:
        print(line, flush=True)
    except UnicodeEncodeError:
        print(line.encode("ascii", "replace").decode(), flush=True)
    try:
        if os.path.exists(LOG) and os.path.getsize(LOG) > 1_000_000:
            os.replace(LOG, LOG + ".old")
        with open(LOG, "a", encoding="utf-8") as f:
            f.write(line + "\n")
    except OSError:
        pass


def http(url, data=None, timeout=4, raw=False):
    req = urllib.request.Request(url, data=json.dumps(data).encode() if data is not None else None,
                                 headers={"Content-Type": "application/json", "User-Agent": f"dota-draft-lector/{VERSION}"})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read() if raw else json.load(r)


# cv2.imread/imwrite fallan en Windows si la ruta tiene tildes; esto no.
def imread(path):
    try:
        return cv2.imdecode(np.fromfile(path, np.uint8), cv2.IMREAD_COLOR)
    except (OSError, cv2.error):
        return None


def imwrite(path, img):
    cv2.imencode(os.path.splitext(path)[1], img)[1].tofile(path)


def load_heroes():
    """Lista de héroes de OpenDota, guardada un día."""
    path = os.path.join(APPDIR, "heroes.json")
    try:
        with open(path, encoding="utf-8") as f:
            old = json.load(f)
        if not all("img" in h for h in old):
            old = []
    except (OSError, ValueError):
        old = []
    if old and time.time() - os.path.getmtime(path) < 86400:
        return old
    try:
        hs = [{"id": h["id"], "name": h["localized_name"], "attr": h["primary_attr"], "img": h["img"].split("?")[0]}
              for h in http("https://api.opendota.com/api/heroStats", timeout=30)]
        with open(path, "w", encoding="utf-8") as f:
            json.dump(hs, f)
        return hs
    except Exception as e:
        log("No se pudo actualizar la lista de héroes:", e)
        return old


def load_portraits(heroes):
    """Retratos oficiales de Steam; se descargan una sola vez a la subcarpeta retratos."""
    d = os.path.join(APPDIR, "retratos")
    os.makedirs(d, exist_ok=True)
    out, failed = {}, []
    for h in heroes:
        path = os.path.join(d, h["img"].rsplit("/", 1)[-1])
        img = imread(path)
        if img is None:
            if not failed and not out:
                log("Descargando los retratos de los héroes (solo la primera vez)...")
            try:
                data = http(CDN + h["img"], timeout=15, raw=True)
                with open(path, "wb") as f:
                    f.write(data)
                img = imread(path)
            except Exception:
                pass
        if img is None:
            failed.append(h["name"])
        else:
            extra = imread(os.path.join(d, f"skin_{h['id']}.png"))  # retrato aprendido (ver learn_own)
            out[h["id"]] = [img] if extra is None else [img, extra]
    if failed:
        log("Sin retrato (no se reconocerán):", ", ".join(failed))
    return out


def normalize(frame):
    """Quita bandas negras y lleva la imagen a 1080 de alto."""
    small = frame[::8, ::8].max(axis=2) > 24
    rows, cols = np.flatnonzero(small.mean(1) > .01), np.flatnonzero(small.mean(0) > .01)
    if len(rows) and len(cols):
        my = min(rows[0], small.shape[0] - 1 - rows[-1]) * 8
        mx = min(cols[0], small.shape[1] - 1 - cols[-1]) * 8
        frame = frame[my:frame.shape[0] - my, mx:frame.shape[1] - mx]
    h, w = frame.shape[:2]
    if h != 1080:
        frame = cv2.resize(frame, (round(w * 1080 / h), 1080), interpolation=cv2.INTER_AREA if h > 1080 else cv2.INTER_LINEAR)
    return frame


class Matcher:
    """Reconoce qué héroe hay en una casilla de la barra superior."""

    def __init__(self, portraits):
        self.tpl, self.cache = {}, {}
        for hid, imgs in portraits.items():
            for img in imgs:
                self.add(hid, img)

    def add(self, hid, img):
        self.tpl.setdefault(hid, []).extend(
            cv2.resize(img, (round(img.shape[1] * h / img.shape[0] * WORK), round(h * WORK)), interpolation=cv2.INTER_AREA)
            for h in PORTRAIT_H)
        self.cache.clear()

    def rank(self, patch):
        p = cv2.resize(patch, None, fx=WORK, fy=WORK, interpolation=cv2.INTER_AREA)
        key = (p // 12).tobytes()
        if key not in self.cache:
            if len(self.cache) > 300:
                self.cache.clear()
            self.cache[key] = sorted(((max(float(cv2.matchTemplate(t, p, cv2.TM_CCOEFF_NORMED).max()) for t in ts), hid)
                                      for hid, ts in self.tpl.items()), reverse=True)
        return self.cache[key]

    def read(self, frame):
        """{'radiant': [id|EMPTY|UNKNOWN x5], 'dire': [...]}, y los puntajes para el diagnóstico."""
        cx = frame.shape[1] // 2
        out, info, used = {}, {}, {}
        for team, xs in SLOTS.items():
            out[team], info[team] = [], []
            for i, dx in enumerate(xs):
                x = cx + dx - PATCH_W // 2
                patch = frame[PATCH_Y:PATCH_Y + PATCH_H, x:x + PATCH_W]
                r = self.rank(patch) if self.tpl else []
                s, hid = r[0] if r else (0, UNKNOWN)
                gap = s - r[1][0] if len(r) > 1 else 0
                if s < MIN_SCORE or gap < MIN_GAP:
                    hid = EMPTY if self.empty(frame, cx + dx) else UNKNOWN
                elif hid in used and used[hid][0] >= s:
                    hid = UNKNOWN  # un héroe solo puede estar en una casilla
                else:
                    if hid in used:
                        _, t, j = used[hid]
                        out[t][j] = UNKNOWN
                    used[hid] = (s, team, i)
                out[team].append(hid)
                info[team].append((s, gap))
        return out, info

    @staticmethod
    def empty(frame, x):
        """Sin pick, la casilla es un degradado oscuro (con la medalla en el centro)."""
        edge = np.concatenate([frame[14:44, x - 44:x - 28].reshape(-1, 3), frame[14:44, x + 28:x + 44].reshape(-1, 3)])
        return bool(edge.max(axis=1).mean() < 90 and edge.std(axis=0).mean() < 14)


def read_roles(frame, team):
    """Posición (1 a 5) de cada casilla de tu equipo; 0 si no hay etiqueta (solo salen con roles)."""
    out, cx = [], frame.shape[1] // 2
    for dx in SLOTS[team]:
        g = cv2.cvtColor(frame[ROLE_Y0:ROLE_Y1, cx + dx - ROLE_HALF:cx + dx + ROLE_HALF], cv2.COLOR_BGR2GRAY)
        r = sorted(((float(cv2.matchTemplate(g, t, cv2.TM_CCOEFF_NORMED).max()), k) for k, t in ROLE_TPL.items()), reverse=True)
        out.append(r[0][1] if r[0][0] >= ROLE_MIN and r[0][0] - r[1][0] >= .05 else 0)
    # en una partida con roles no se repite ninguno: si pasa, la lectura no es de fiar
    return [k if out.count(k) == 1 else 0 for k in out]


def layout(heroes):
    """Casilla de cada héroe en el panel: por atributo y en orden alfabético."""
    out = []
    for attr, x0, cols in BLOCKS:
        for i, h in enumerate(sorted((h for h in heroes if h["attr"] == attr), key=lambda h: h["name"].lower())):
            r, c = divmod(i, cols)
            out.append((h, round(x0 + c * PITCH_X), round(TOP + r * PITCH_Y)))
    return out


def is_banned(frame, x, y):
    """Retrato casi apagado, sin contraste y con la raya roja encima."""
    t = frame[y + 4:y + 58, x + 3:x + TILE_W - 3].astype(np.int16)
    g = t.mean(axis=2)
    if g.std() > BAN_STD or g.max() > BAN_MAX:
        return False
    return bool(np.percentile(t[..., 2] - (t[..., 0] + t[..., 1]) / 2, 95) >= BAN_RED)


def panel_visible(frame, tiles):
    """¿Está el panel de héroes en pantalla? Casi todas las casillas tienen retrato."""
    if frame.shape[1] != 1920 or not tiles:
        return False
    g = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
    ok = sum(g[y + 6:y + 58, x + 4:x + 40].std() > 25 and
             abs(float(g[y:y + 60, x + 2:x + 42].mean()) - float(g[y:y + 60, x + TILE_W + 1:x + TILE_W + 6].mean())) > 4
             for _, x, y in tiles)
    return ok >= len(tiles) * .45


class Draft:
    """Estado de una selección. Un cambio cuenta cuando dos capturas seguidas coinciden."""

    def __init__(self):
        self.slots = {"radiant": [EMPTY] * 5, "dire": [EMPTY] * 5}
        self.prev = None
        self.ban_seen = {}
        self.roles = [0] * 5

    def step(self, slots, bans):
        if self.prev:
            for t in slots:
                for i, now in enumerate(slots[t]):
                    if now != self.prev[t][i] or now == self.slots[t][i]:
                        continue
                    if now == UNKNOWN and self.slots[t][i] > 0:
                        continue  # una animación tapa el retrato: se queda lo que ya se sabía
                    self.slots[t][i] = now
        self.prev = slots
        for hid in bans:
            self.ban_seen[hid] = self.ban_seen.get(hid, 0) + 1

    def add_roles(self, roles):
        """Las etiquetas pueden taparse al elegir héroe: se queda la mejor lectura."""
        if sum(map(bool, roles)) > sum(map(bool, self.roles)):
            self.roles = roles

    def result(self):
        picked = {h for t in self.slots.values() for h in t if h > 0}
        return {"radiant": list(self.slots["radiant"]), "dire": list(self.slots["dire"]), "roles": list(self.roles),
                "bans": sorted(h for h, n in self.ban_seen.items() if n >= 2 and h not in picked)}


def learn_own(draft, matcher, frame, st, heroes):
    """Las skins especiales cambian el retrato. Dota sí nos dice cuál es tu héroe: si en tu equipo
    hay una sola casilla sin reconocer, es la tuya, y se guarda su retrato para la próxima vez."""
    team = draft.slots.get(st.get("team"))
    hid = next((h["id"] for h in heroes if h["id"] == st.get("hero_id")), 0)
    if not team or not hid or hid in team or team.count(UNKNOWN) != 1 or EMPTY in team:
        return
    i = team.index(UNKNOWN)
    team[i] = hid
    x = frame.shape[1] // 2 + SLOTS[st["team"]][i]
    crop = frame[5:71, x - 50:x + 50].copy()
    matcher.add(hid, crop)
    imwrite(os.path.join(APPDIR, "retratos", f"skin_{hid}.png"), crop)
    log("Aprendí el retrato de tu héroe con esa skin.")


class Screen:
    """Captura el monitor donde está Dota (lo busca solo)."""

    def __init__(self, monitor=0):
        import mss
        self.sct = getattr(mss, "MSS", mss.mss)()
        self.fixed, self.current = monitor, monitor

    def grab(self, i):
        return normalize(np.ascontiguousarray(np.asarray(self.sct.grab(self.sct.monitors[i]))[:, :, :3]))

    def frame(self, looks_ok):
        order = [self.current] if self.current else []
        if not self.fixed:
            order += [i for i in range(1, len(self.sct.monitors)) if i != self.current]
        for i in order:
            f = self.grab(i)
            if looks_ok(f):
                if i != self.current:
                    log(f"Dota está en el monitor {i}.")
                    self.current = i
                return f
        return None


def looks_like_draft(slots):
    """Barra de la selección: hay casillas vacías o reconocidas donde deben estar."""
    allv = slots["radiant"] + slots["dire"]
    return sum(v != UNKNOWN for v in allv) >= 3


def annotate(frame, tiles, matcher, names):
    slots, info = matcher.read(frame)
    panel = panel_visible(frame, tiles)
    img, cx = frame.copy(), frame.shape[1] // 2
    for team, xs in SLOTS.items():
        for i, dx in enumerate(xs):
            v = slots[team][i]
            color = (0, 220, 0) if v > 0 else (160, 160, 160) if v == EMPTY else (0, 0, 255)
            x = cx + dx
            cv2.rectangle(img, (x - PATCH_W // 2, PATCH_Y), (x + PATCH_W // 2, PATCH_Y + PATCH_H), color, 2)
            text = names.get(v, "vacia" if v == EMPTY else "?")
            cv2.rectangle(img, (x - 60, 122), (x + 60, 152), (0, 0, 0), -1)
            cv2.putText(img, text[:16], (x - 57, 134), cv2.FONT_HERSHEY_SIMPLEX, .4, color, 1, cv2.LINE_AA)
            cv2.putText(img, "%.2f  +%.2f" % info[team][i], (x - 57, 148), cv2.FONT_HERSHEY_SIMPLEX, .35, color, 1, cv2.LINE_AA)
    bans = [h["id"] for h, x, y in tiles if panel and is_banned(frame, x, y)]
    if panel:
        for h, x, y in tiles:
            color = (0, 0, 255) if h["id"] in bans else (0, 200, 200)
            cv2.rectangle(img, (x, y), (x + TILE_W, y + TILE_H), color, 1)
            cv2.putText(img, h["name"][:7], (x + 1, y + 10), cv2.FONT_HERSHEY_SIMPLEX, .32, (255, 255, 255), 1, cv2.LINE_AA)
    return img, slots, bans, panel


def describe(res, names):
    f = lambda ids: ", ".join("?" if v == UNKNOWN else names.get(v, str(v)) for v in ids if v != EMPTY) or "-"
    pos = [("Carry", "Mid", "Offlane", "Support", "Hard support")[r - 1] if r else "?" for r in res.get("roles", [])]
    extra = f" | Posiciones de tu equipo: {', '.join(pos)}" if any(r != "?" for r in pos) else ""
    return f"Radiant: {f(res['radiant'])} | Dire: {f(res['dire'])} | Bans: {f(res['bans'])}{extra}"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--server", default="http://localhost:8080", help="dirección de tu servidor (el .bat ya la trae)")
    ap.add_argument("--token", default="")
    ap.add_argument("--interval", type=float, default=0.7)
    ap.add_argument("--monitor", type=int, default=0, help="1, 2...; 0 = buscarlo solo")
    ap.add_argument("--calibrar", action="store_true", help="guarda diagnostico.png de lo que hay en pantalla")
    ap.add_argument("--imagen", help="como --calibrar, pero con una captura guardada")
    a = ap.parse_args()
    server = a.server.rstrip("/")

    heroes = load_heroes()
    if not heroes:
        sys.exit("No hay lista de héroes: revisa la conexión a internet y vuelve a abrir el lector.")
    names, tiles = {h["id"]: h["name"] for h in heroes}, layout(heroes)
    matcher = Matcher(load_portraits(heroes))
    diag = os.path.join(APPDIR, "diagnostico.png")

    if a.imagen or a.calibrar:
        if a.imagen:
            frame = imread(a.imagen)
            if frame is None:
                sys.exit(f"No se pudo abrir {a.imagen}")
            frame = normalize(frame)
        else:
            sc = Screen(a.monitor)
            frame = sc.frame(lambda f: looks_like_draft(matcher.read(f)[0]))
            if frame is None:
                log("No veo la selección de héroes; guardo el monitor principal.")
                frame = sc.grab(a.monitor or 1)
        img, slots, bans, panel = annotate(frame, tiles, matcher, names)
        imwrite(diag, img)
        roles = max((read_roles(frame, t) for t in SLOTS), key=lambda r: sum(map(bool, r)))
        log(describe({**slots, "bans": bans, "roles": roles}, names))
        log("Guardado en", diag)
        return

    log(f"Lector v{VERSION} listo: {len(heroes)} héroes, {len(matcher.tpl)} retratos. Servidor {server}")
    log("Solo mira la pantalla durante la selección de héroes. Para detenerlo, cierra esta ventana.")
    screen, draft, last, sent_at, match, last_frame, warned = Screen(a.monitor), None, None, 0, None, None, False
    offline = False
    while True:
        try:
            st = http(server + "/gsi/state")
            if offline:
                log("Conectado otra vez."); offline = False
        except Exception as e:
            if not offline:
                log("Sin conexión con el servidor:", e); offline = True
            time.sleep(5); continue

        if not (st.get("connected") and st.get("game_state") in SELECTION):
            if draft:
                log("Fin de la selección.", describe(draft.result(), names))
                if last_frame is not None:
                    imwrite(diag, annotate(last_frame, tiles, matcher, names)[0])
                    log("Diagnóstico guardado en", diag)
                draft = last = last_frame = None
            time.sleep(1.5); continue

        if draft is None or st.get("match_id") != match:
            draft, last, match, last_frame, warned = Draft(), None, st.get("match_id"), None, False
            log("Selección de héroes detectada.")
        t0 = time.time()
        frame = screen.frame(lambda f: looks_like_draft(matcher.read(f)[0]))
        if frame is None:
            if not warned:
                log("No veo la barra de la selección. ¿Dota está en 'Ventana sin bordes' y sin otra ventana encima?"); warned = True
            time.sleep(a.interval); continue
        last_frame = frame
        bans = [h["id"] for h, x, y in tiles if is_banned(frame, x, y)] if panel_visible(frame, tiles) else []
        draft.step(matcher.read(frame)[0], bans)
        if st.get("team") in SLOTS:
            draft.add_roles(read_roles(frame, st["team"]))
        learn_own(draft, matcher, frame, st, heroes)
        res = draft.result()
        if res != last or time.time() - sent_at > 5:  # reenvía cada 5 s: así la página sabe que sigue vivo
            try:
                http(server + "/gsi/picks", {"token": a.token, "version": VERSION, "match_id": match, **res})
                if res != last:
                    log(describe(res, names))
                last, sent_at = res, time.time()
            except Exception as e:
                log("No se pudo enviar:", e)
        time.sleep(max(.1, a.interval - (time.time() - t0)))


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
    except Exception as e:
        log("Error:", repr(e))
        raise
__DOTA_ARCHIVO_6__
cat > "$TMP/overlay.py" <<'__DOTA_ARCHIVO_7__'
#!/usr/bin/env python3
"""Overlay para Dota 2 en Windows: una franja pequeña encima del juego.

Muestra lo que dice tu servidor: en el draft, tu probabilidad y las sugerencias que calcula la página;
en partida, el reloj, tu recompra y tu próximo item. No mira la pantalla ni toca el juego: solo dibuja
una ventana que deja pasar los clics. Dota debe estar en ventana sin bordes.

  Ctrl+Alt+O  ocultar o mostrar
  Ctrl+Alt+P  mover: arrastra, usa la rueda para el tamaño, y otra vez Ctrl+Alt+P para fijarlo

Los retratos e iconos se descargan una vez de los servidores de Steam y quedan guardados. Si falta OpenCV
(lo instala iniciar-lector.bat), sale solo el texto.
"""
import argparse, json, math, os, re, sys, threading, time, urllib.request

try:
    import cv2
    import numpy as np
except ImportError:
    cv2 = None
try:
    import mss
except ImportError:
    mss = None

VERSION = 16
WIN = sys.platform == "win32"
APPDIR = os.path.join(os.environ.get("LOCALAPPDATA") or os.path.expanduser("~"), "DotaDraft")
CFG = os.path.join(APPDIR, "overlay.json")
CDN = "https://cdn.cloudflare.steamstatic.com/apps/dota2/images/dota_react/"
E = "DOTA_GAMERULES_STATE_"
DRAFT, LIVE = (E + "HERO_SELECTION", E + "STRATEGY_TIME"), E + "GAME_IN_PROGRESS"
BG, LINE, INK, MUT, WARN, OK = "#1B1622", "#463B54", "#F5F0E6", "#B8ADC4", "#FFD05B", "#5FE3B5"  # los de la página
TEXTO, NUMERO = "Bahnschrift SemiCondensed", "Georgia"
# id, nombre, primera vez, cada cuánto, última (segundos). Los mismos tiempos que AV en web/index.html
AVISOS = [("agua", "Runas de agua", 120, 120, 240), ("poder", "Runa de poder", 360, 120, 36000),
          ("oro", "Runas de oro", 240, 240, 36000), ("sab", "Sabiduría", 420, 420, 36000),
          ("stack", "Stack", 115, 60, 895), ("torm", "Tormentor", 900, 900, 900), ("loto", "Lotos", 180, 180, 1080),
          ("neu", "Neutrales nuevos", 900, 900, 1800), ("neu4", "Neutrales nuevos", 3000, 3000, 3000),
          ("cata", "Catapulta", 300, 300, 1500), ("cata2", "Catapulta", 1800, 150, 36000),
          ("noche", "Noche", 300, 600, 36000), ("dia", "Día", 600, 600, 36000)]
NORMAL = ["agua", "poder", "oro", "sab", "stack", "torm", "neu", "neu4", "cata", "cata2", "noche", "dia", "rosh", "alijo", "vari"]  # encendidos si la página no dice otra cosa

CERCA = {"stack": 20, "cata": 45, "cata2": 45, "neu": 120, "neu4": 120}  # estos solo salen cuando ya casi tocan
RUNAS = ("agua", "poder", "oro", "sab")  # estas salen siempre, aunque les quites la voz


def mmss(t):
    return f"{int(t) // 60}:{int(t) % 60:02d}"


def miles(n):
    return f"{n:,}".replace(",", ".")


def reloj(s, passed):
    """Segundos de partida ahora; sigue corriendo entre dos datos de Dota, salvo en pausa."""
    c = s.get("clock")
    if c is not None and not s.get("paused") and s.get("hora") is not None:
        return s["hora"] + min(15, passed)
    return None if c is None else c + (0 if s.get("paused") else min(15, (s.get("age") or 0) + passed))


EJEMPLO = [("Runa de poder", "0:18", WARN, "poder"), ("Sabiduría", "2:18", INK, "sab"), ("Recompra", "Lista", OK, "rec")]


def prueba(s, passed=0):
    """La página pidió ver dónde sale el overlay. Durante una partida no hace falta: ya se ve."""
    return (s.get("prueba") or 0) > passed and not (s.get("connected") and s.get("game_state") in (*DRAFT, LIVE))


def lineas(s, passed=0):
    """Qué mostrar: lista de (texto, valor, color, icono). Valor None es un título. Vacía = no se ve nada."""
    if prueba(s, passed):
        return [("Ejemplo de Draftor", None, MUT, "")] + EJEMPLO
    if not s.get("connected"):
        return []
    gs, v = s.get("game_state"), s.get("vista") or {}
    if v.get("age", 0) + passed > 30:
        v = {}  # la página se cerró: mejor nada que algo viejo
    callada = [("Sin voz: toca la página", None, WARN, "")] if v.get("voz") == "toca" else []
    if gs in DRAFT:
        if not v:
            return [("Abre la página del draft", None, MUT, "")]
        out = [("Descarga el overlay nuevo", None, WARN, "")] if (s.get("overlay_v") or 0) > VERSION else []
        out += callada
        if v.get("pct"):
            out.append(("Prob. de ganar", f"{v['pct']}%", OK if v["pct"] >= 50 else WARN, ""))
        if v.get("rows"):
            out.append((v.get("title") or "", None, MUT, ""))
            icos = v.get("icos") or []
            out += [(r[0], r[1], OK if r[1].startswith("+") else INK, icos[i] if i < len(icos) else "") for i, r in enumerate(v["rows"])]
        return out
    c = reloj(s, passed)
    if gs != LIVE or c is None:
        return []
    on = v["avisos"] if "avisos" in v else NORMAL
    # recién subiste de nivel: qué habilidad subir. La página la quita sola a los pocos segundos
    sube = [(v["sube"], f"Nivel {v['nivel']}", WARN, v.get("sube_ico") or "talento")] if v.get("sube") and v.get("nivel") else []
    if "vari" in on and s.get("vivo", True) and (s.get("varita") or 0) >= 8 and s.get("vida") is not None and s["vida"] <= 35:
        sube.insert(0, ("Usa la varita", f"{s['varita']} cargas", WARN, "items/magic_wand"))
    c, nxt = math.floor(c), []  # como el reloj del juego: si marca 1:40, para las 2:00 faltan 20
    for k, name, first, every, last in AVISOS:
        t = next((t for t in range(first, last + 1, every) if t >= c), None)
        if t is not None and (k in on or k in RUNAS) and t - c <= CERCA.get(k, 1e9):
            nxt.append((t - c, name, k))
    if len(cielo := [x for x in nxt if x[2] in ("noche", "dia")]) == 2:
        nxt.remove(max(cielo))  # solo el cambio que sigue
    out = callada + sube + [(n, mmss(d), WARN if d <= 30 else INK, k) for d, n, k in sorted(nxt)]
    ro = s.get("roshan") if "rosh" in on else None
    if ro:
        if ro.get("vence") and c < ro["vence"]:
            out.append(("Aegis", mmss(ro["vence"] - c), WARN if ro["vence"] - c <= 60 else MUT, "items/aegis"))
        if c < ro["desde"]:
            out.append(("Roshan", mmss(ro["desde"] - c), WARN if ro["desde"] - c <= 30 else INK, "rosh"))
        else:
            out.append(("Roshan quizá vivo", mmss(ro["hasta"] - c), INK, "rosh") if c < ro["hasta"] else ("Roshan", "Vivo", OK, "rosh"))
    if "alijo" in on and s.get("alijo") and (s.get("alijo_s") or 0) >= 45 and s.get("vivo", True):
        out.append(("En el alijo", f"{len(s['alijo'])} item" + ("s" if len(s["alijo"]) > 1 else ""), WARN, "items/" + s["alijo"][0]))
    if s.get("ulti"):
        name, cd = s["ulti"]
        cd = math.ceil(max(0, cd - (0 if s.get("paused") else (s.get("age") or 0) + passed)))
        out.append(("Tu ulti", mmss(cd) if cd else "Lista", MUT if cd else OK, "abilities/" + name))
    corre = 0 if s.get("paused") else (s.get("age") or 0) + passed
    puestas = [(k, cd - corre) for k, cd in s.get("recargas") or [] if k in (v.get("recarga") or []) and cd > corre]
    out += [(k.replace("_", " ").title(), mmss(math.ceil(cd)), MUT, "items/" + k) for k, cd in sorted(puestas, key=lambda x: x[1])[:2]]
    if s.get("tp") == 0 and s.get("vivo", True) and c >= 120 and "tp" in on:
        out.append(("TP", "No llevas", WARN, "items/tpscroll"))
    if s.get("wards") is not None and "wards" in on:
        w = math.ceil(max(0, s["wards"] - corre))
        out.append(("Wards", mmss(w) if w else "Hay", MUT if w else OK, "items/ward_observer"))
    cost, gold, cd = s.get("buyback"), s.get("gold"), s.get("buyback_cd") or 0
    if c >= 1200 and cost and gold is not None:
        out.append(("Recompra", mmss(cd), MUT, "rec") if cd > 0 else ("Recompra", "Lista", OK, "rec") if gold >= cost
                   else ("Recompra", f"Faltan {miles(cost - gold)}", WARN, "rec"))
    if v.get("item"):
        name, left = v["item"][:2]
        out.append((name, f"Faltan {miles(left)}" if left else "Te alcanza", INK if left else OK, v.get("item_ico") or ""))
    if v.get("tip"):  # un consejo corto: la página lo quita sola
        t, det, i = v["tip"]
        out += [(t, None, WARN, i)] + ([(det, None, INK, "")] if det else [])
    return out


class Datos(threading.Thread):
    """Pregunta el estado al servidor sin frenar la ventana."""
    def __init__(self, server):
        super().__init__(daemon=True)
        self.url, self.s, self.t, self.off = server.rstrip("/") + "/gsi/state?overlay=1", {}, 0, False
        self.open = urllib.request.build_opener(urllib.request.ProxyHandler({})).open

    def run(self):
        while True:
            try:
                with self.open(self.url, timeout=4) as r:
                    self.s, self.t = json.load(r), time.monotonic()
                if self.off:
                    print("Overlay: conectado otra vez.", flush=True)
                self.off = False
            except Exception as e:
                if not self.off:
                    print("Overlay: sin conexión con el servidor:", e, flush=True)
                self.off = True
            time.sleep(1 if self.s.get("game_state") in (*DRAFT, LIVE) else 3)

    def roshan(self):
        """Ctrl+Alt+R: acaba de morir Roshan. El servidor pone la hora."""
        try:
            d = json.dumps({"que": "murio", "match_id": self.s.get("match_id") or ""}).encode()
            with self.open(urllib.request.Request(self.url.split("/gsi/")[0] + "/gsi/roshan", data=d, headers={"Content-Type": "application/json"}), timeout=4):
                pass
        except Exception as e:
            print("Overlay: no se pudo avisar lo de Roshan:", e, flush=True)

    def vivo(self):
        return bool(self.t) and time.monotonic() - self.t < 20

    def prueba(self):
        return bool(self.t) and prueba(self.s, time.monotonic() - self.t)

    def lineas(self):
        passed = time.monotonic() - self.t
        return lineas(self.s, passed) if self.t and passed < 20 else []


def dibujo(k):
    """Símbolo propio de cada aviso, 128 x 128 con transparencia. None si no hay."""
    k, m = k.rstrip("24"), np.zeros((128, 128, 4), np.uint8)
    col = lambda h: (int(h[4:], 16), int(h[2:4], 16), int(h[:2], 16), 255)
    pol = lambda p, h: cv2.fillPoly(m, [np.array(p, np.int32)], col(h))
    cir = lambda x, y, r, h, g=-1: cv2.circle(m, (x, y), r, col(h), g)
    if k == "agua":
        pol([(64, 8), (96, 62), (32, 62)], "4FA9E8"); cir(64, 78, 37, "4FA9E8"); cir(51, 84, 11, "BFE4FF")
    elif k == "poder":
        pol([(64, 6), (110, 42), (96, 112), (32, 112), (18, 42)], "D9573F"); pol([(64, 26), (90, 62), (64, 98), (38, 62)], "FFD9A0")
    elif k == "oro":
        cir(64, 64, 54, "E9A92E"); cir(64, 64, 40, "FFE08A"); pol([(64, 38), (84, 64), (64, 90), (44, 64)], "B87514")
    elif k == "sab":
        pol([(64, 4), (80, 48), (124, 64), (80, 80), (64, 124), (48, 80), (4, 64), (48, 48)], "A98BF0"); cir(64, 64, 13, "F1EAFF")
    elif k == "stack":
        for y, h in ((92, "3E8F62"), (64, "5DB985"), (36, "A5E8BF")):
            pol([(64, y - 26), (116, y), (64, y + 26), (12, y)], h)
    elif k == "torm":
        pol([(64, 8), (112, 34), (64, 60), (16, 34)], "BDF3F0"); pol([(16, 34), (64, 60), (64, 120), (16, 92)], "2F9AA0")
        pol([(112, 34), (64, 60), (64, 120), (112, 92)], "58C7C9")
    elif k == "loto":
        for a, h in ((-68, "D9659A"), (68, "D9659A"), (-35, "EE8DB6"), (35, "EE8DB6"), (0, "FFC4DA")):
            t = np.deg2rad(a); cv2.ellipse(m, ((float(64 + 42 * np.sin(t)), float(104 - 42 * np.cos(t))), (34.0, 84.0), float(a)), col(h), -1)
    elif k == "noche":
        cir(60, 64, 50, "B9C4F5"); cv2.circle(m, (84, 50), 42, (0, 0, 0, 0), -1)
    elif k == "dia":
        for a in range(0, 360, 45):
            t = np.deg2rad(a); cv2.line(m, (64, 64), (round(64 + 56 * np.cos(t)), round(64 + 56 * np.sin(t))), col("FFC857"), 11)
        cir(64, 64, 33, "FFDF8E")
    elif k == "rec":
        cv2.ellipse(m, (64, 66), (42, 42), 0, -50, 215, col("7ED6A2"), 17); pol([(64, 2), (110, 26), (68, 62)], "7ED6A2")
    elif k == "neu":
        pol([(64, 6), (114, 35), (114, 93), (64, 122), (14, 93), (14, 35)], "2F7D4F"); pol([(64, 24), (98, 62), (64, 104), (30, 62)], "9BE28A")
        cv2.line(m, (64, 30), (64, 100), col("2F7D4F"), 7)
    elif k == "cata":
        cv2.line(m, (20, 96), (100, 30), col("D8A25E"), 14); cir(102, 28, 16, "C9D3DA"); pol([(14, 84), (114, 84), (106, 100), (22, 100)], "9A6A34")
        for x in (36, 92):
            cir(x, 104, 17, "E6BC80"); cir(x, 104, 7, "6B4720")
    elif k == "rosh":
        pol([(10, 10), (46, 40), (30, 62)], "E8D9B5"); pol([(118, 10), (82, 40), (98, 62)], "E8D9B5")
        pol([(36, 34), (92, 34), (104, 72), (80, 118), (48, 118), (24, 72)], "C4573B")
        pol([(36, 62), (58, 72), (40, 78)], "FFE08A"); pol([(92, 62), (70, 72), (88, 78)], "FFE08A"); pol([(50, 94), (78, 94), (64, 110)], "4A1A12")
    elif k == "talento":
        for a, b in (((64, 122), (64, 14)), ((64, 98), (24, 66)), ((64, 98), (104, 66)), ((64, 64), (34, 34)), ((64, 64), (94, 34))):
            cv2.line(m, a, b, col("E9C46A"), 12)
    else:
        return None
    return m


class Iconos(threading.Thread):
    """Retratos e iconos: los pide a Steam una sola vez, los guarda en el disco y no frena la ventana."""
    def __init__(self, carpeta=None, bajar=None):
        super().__init__(daemon=True)
        self.dir, self.bajar = carpeta or os.path.join(APPDIR, "img"), bajar or self.steam
        self.im, self.falta, self.luego, self.hay = {}, [], {}, threading.Event()

    @staticmethod
    def steam(k):
        with urllib.request.urlopen(urllib.request.Request(CDN + k + ".png", headers={"User-Agent": "dota-draft-overlay"}), timeout=10) as r:
            return r.read(3_000_000)

    def get(self, k):
        """La imagen, o None si no existe o todavía no llega."""
        if k not in self.im:
            if "/" not in k:
                self.im[k] = dibujo(k)
            elif not re.fullmatch(r"(heroes|items|abilities)/[a-z0-9_]{1,80}", k):
                self.im[k] = None
            elif k not in self.falta and time.monotonic() >= self.luego.get(k, 0):
                self.falta.append(k)
                self.hay.set()
        return self.im.get(k)

    def traer(self, k):
        ruta, leer = os.path.join(self.dir, k.replace("/", "_") + ".png"), lambda b: cv2.imdecode(np.frombuffer(b, np.uint8), cv2.IMREAD_UNCHANGED) if b else None
        m = None
        if os.path.exists(ruta):
            with open(ruta, "rb") as f:
                m = leer(f.read())
        if m is None:
            b = self.bajar(k)
            m = leer(b)
            if m is None:
                raise ValueError("no es una imagen")
            try:
                os.makedirs(self.dir, exist_ok=True)
                with open(ruta, "wb") as f:
                    f.write(b)
            except OSError:
                pass  # sin copia en disco: se vuelve a pedir la próxima vez
        if m.dtype == np.uint16:
            m = (m >> 8).astype(np.uint8)
        if m.ndim == 2:
            m = cv2.cvtColor(m, cv2.COLOR_GRAY2BGR)
        return m if m.shape[2] == 4 else cv2.cvtColor(m, cv2.COLOR_BGR2BGRA)

    def run(self):
        while True:
            self.hay.wait()
            self.hay.clear()
            while self.falta:
                k = self.falta[0]
                try:
                    self.im[k] = self.traer(k)
                except Exception:
                    self.luego[k] = time.monotonic() + 60  # sin internet: se intenta otra vez en un minuto
                self.falta.pop(0)

    @staticmethod
    def celda(m, w, h):
        """La imagen en una casilla de w x h sobre el fondo, en PNG. Lo cuadrado va entero; lo ancho llena la casilla."""
        ih, iw = m.shape[:2]
        k = min(w, h - 2) / max(iw, ih) if iw <= ih * 1.1 else max(w / iw, h / ih)
        W, H = max(1, round(iw * k)), max(1, round(ih * k))
        a = m[:, :, 3:].astype(np.float32) / 255
        m = np.dstack([m[:, :, :3] * a, a * 255]).astype(np.float32)  # sin bordes oscuros al reducir
        m = cv2.resize(m, (W, H), interpolation=cv2.INTER_AREA if k < 1 else cv2.INTER_LINEAR)
        x, y = max(0, (W - w) // 2), max(0, (H - h) // 2)
        m = m[y:y + h, x:x + w]
        out = np.empty((h, w, 3), np.float32)
        out[:] = [int(BG[i:i + 2], 16) for i in (5, 3, 1)]
        y, x = (h - m.shape[0]) // 2, (w - m.shape[1]) // 2
        s = out[y:y + m.shape[0], x:x + m.shape[1]]
        s[:] = s * (1 - m[:, :, 3:] / 255) + m[:, :, :3]
        return cv2.imencode(".png", np.clip(out + .5, 0, 255).astype(np.uint8))[1].tobytes()


def objetivo(s):
    """Qué señalar en la barra de poderes: (icono a buscar, si es el árbol de talentos). None si no hay punto por gastar."""
    v = s.get("vista") or {}
    if not v.get("flecha") or not s.get("connected") or s.get("game_state") != LIVE or not v.get("sube"):
        return None
    if v.get("sube_ico"):
        return v["sube_ico"], False
    return ("abilities/" + s["poderes"][0], True) if v["sube"].lower() == "un talento" and s.get("poderes") else None


def compara(g, icono, lados):
    """[(parecido, mapa, x0, y0, lado)] del icono en la imagen gris g. Usa solo la franja del centro: arriba va la
    tecla y abajo el maná. En gris, porque así salen los poderes no aprendidos."""
    t, out = cv2.cvtColor(icono[:, :, :3], cv2.COLOR_BGR2GRAY), []
    for lado in lados:
        x0, x1, y0, y1 = (round(lado * f) for f in (.06, .94, .28, .74))
        p = cv2.resize(t, (lado, lado), interpolation=cv2.INTER_AREA)[y0:y1, x0:x1]
        if p.shape[0] >= 8 and p.shape[0] <= g.shape[0] and p.shape[1] <= g.shape[1] and p.std() >= 2:
            m = np.nan_to_num(cv2.matchTemplate(g, p, cv2.TM_CCOEFF_NORMED), nan=-1, posinf=-1, neginf=-1)
            out.append((float(m.max()), m, x0, y0, lado))
    return out


def claro(barra, icono, k):
    """(x, y, lado) de un poder que se ve bien, o None. El tamaño cambia con la cantidad de poderes del héroe."""
    r = compara(cv2.cvtColor(barra, cv2.COLOR_BGR2GRAY), icono, sorted({round(n * k) for n in range(44, 79, 2)}))
    v, m, x0, y0, lado = max(r, key=lambda c: c[0], default=(0, None, 0, 0, 0))
    if v < .89:  # el correcto suele dar .92 o más; el que más se parece de otros héroes, .87
        return None
    y, x = np.unravel_index(m.argmax(), m.shape)
    return int(x) - x0, int(y) - y0, lado


def en_fila(barra, icono, guia, sentido, k):
    """Un poder oscuro o casi liso: se busca solo en la fila de otro que sí se ve, y tiene que ganar por mucho.
    Mira solo donde puede haber una casilla, a la derecha (1) o a la izquierda (-1) de la guía según el orden de Dota."""
    gx, gy, gl = guia
    d = max(3, round(6 * k))
    alto = max(0, gy + round(gl * .28) - d)  # solo la franja del centro, unos píxeles arriba o abajo
    g = cv2.cvtColor(barra[alto:gy + round(gl * .74) + 2 * d], cv2.COLOR_BGR2GRAY)
    r = compara(g, icono, range(max(8, gl - round(2 * k)), gl + round(6 * k) + 1))
    if not r:
        return None
    puntos, otro = [], -1
    for _, m, x0, y0, lado in r:
        col = m.max(axis=0)
        paso = sentido * (np.arange(len(col)) - x0 - gx) / gl  # distancia a la guía, en iconos
        n = np.maximum(1, np.round(paso / 1.25))
        col[(n > 6) | (paso < 1.15 * n) | (paso > 1.34 * n)] = -1
        x = int(col.argmax())
        puntos.append((float(col[x]), x - x0, int(m[:, x].argmax()) - y0 + alto, lado))
        col[max(0, x - lado * 2 // 3):x + lado * 2 // 3] = -1
        otro = max(otro, float(col.max()))
    v, x, y, lado = max(puntos)
    return (x, y, lado) if v >= .78 and v - otro >= .1 else None


def sigue(barra, icono, p, k):
    """¿El poder sigue donde estaba? Más tolerante que buscarlo: la flecha ya está dibujada al lado."""
    x, y, lado = p
    d = max(2, round(3 * k))
    y0, x0 = max(0, y + round(lado * .28) - d), max(0, x + round(lado * .06) - d)
    g = cv2.cvtColor(barra[y0:y + round(lado * .74) + d, x0:x + round(lado * .94) + d], cv2.COLOR_BGR2GRAY)
    r = compara(g, icono, [lado])
    return bool(r) and r[0][0] >= .7


def ubicar(barra, icono, otros, k):
    """(x, y, lado) del poder en la imagen de la barra, o None si no está claro.
    otros: [(icono, sentido)] de los demás poderes; sentido 1 si el que buscas va a su derecha, -1 si a la izquierda."""
    p = claro(barra, icono, k)
    if p:
        return p
    for o, sentido in otros:
        guia = claro(barra, o, k)
        if guia:
            return en_fila(barra, icono, guia, sentido, k)
    return None


class Flecha:
    """Marco y flecha sobre el poder que toca subir. Viene apagada: es lo único que mira la pantalla en partida
    (la barra de poderes, y solo con un punto sin gastar). Se enciende en los ajustes de la página."""
    NADA = "#010203"  # color que Windows deja transparente

    def __init__(self, raiz, win, iconos):
        import tkinter as tk
        self.win, self.ic, self.sct = win, iconos, None
        self.que, self.pos, self.luego, self.fallos, self.puesta, self.geo, self.visto = None, None, 0, 0, False, None, None
        self.t = t = tk.Toplevel(raiz)
        t.title("Flecha Draftor")
        t.overrideredirect(True)
        t.attributes("-topmost", True)
        t.attributes("-transparentcolor", self.NADA)
        self.cv = tk.Canvas(t, bg=self.NADA, highlightthickness=0)
        self.cv.pack(fill="both", expand=True)
        t.update_idletasks()
        win.show(t.winfo_id(), False)

    def busca(self, que, rect, poderes):
        x, y, w, h = rect
        k, m = h / 1080, self.ic.get(que[0])
        if m is None:
            return None
        self.sct = self.sct or getattr(mss, "MSS", mss.mss)()
        caja = {"left": x + round(w / 2 - 480 * k), "top": y + h - round(180 * k), "width": round(960 * k), "height": round(130 * k)}
        l = ["abilities/" + n for n in poderes]
        yo = l.index(que[0]) if que[0] in l else -1
        otros = [(self.ic.get(n), 1 if i < yo else -1) for i, n in enumerate(l) if i != yo and yo >= 0]
        otros = [o for o in otros if o[0] is not None]
        barra = np.ascontiguousarray(np.asarray(self.sct.grab(caja))[:, :, :3])
        p = self.visto if self.visto and sigue(barra, m, self.visto, k) else ubicar(barra, m, otros, k)
        self.visto = p
        if not p:
            return None
        px, py, lado = caja["left"] + p[0], caja["top"] + p[1], p[2]
        return (px - round(113 * k), py + lado // 2 - round(29 * k), round(58 * k), True) if que[1] else (px, py, lado, False)

    def paso(self, s, rect):
        """rect es la ventana de Dota si está al frente, o None."""
        que, ya = objetivo(s) if rect else None, time.monotonic()
        if s.get("game_state") == LIVE:
            for n in s.get("poderes") or []:
                self.ic.get("abilities/" + n)  # se descargan desde ya, para no esperar al subir de nivel
        if (que, rect) != self.que:
            self.que, self.pos, self.luego, self.fallos, self.visto = (que, rect), None, 0, 0, None
        if que and ya >= self.luego:
            p = self.busca(que, rect, s.get("poderes") or [])
            self.luego = ya + (1.5 if p else .7)
            self.fallos = 0 if p else self.fallos + 1
            if p or self.fallos >= 3:  # miraste otra unidad o algo tapa la barra
                self.pos = p
        ver = bool(que and self.pos)
        if ver != self.puesta:
            self.puesta, self.geo = ver, None
            self.win.show(self.t.winfo_id(), ver)
            self.t.update_idletasks()
        if ver:
            self.dibuja(rect[3] / 1080, int(ya * 2) % 2)
            self.win.style(self.t.winfo_id(), True)
            self.win.place(self.t.winfo_id(), *self.sitio)

    def dibuja(self, k, sube):
        x, y, lado, arbol = self.pos
        m, arriba = max(3, round(5 * k)), round(78 * k)  # sobre el poder queda libre el botón "+" de Dota
        W, H = lado + 2 * m, lado + m + arriba
        geo, self.sitio = f"{W}x{H}+{x - m}+{y - arriba}", (x - m, y - arriba)
        if (geo, sube) == self.geo:
            return
        if not self.geo or self.geo[0] != geo:
            self.t.geometry(geo)
        self.geo = (geo, sube)
        c, g = self.cv, max(2, round(3 * k))
        c.delete("all")
        (c.create_oval if arbol else c.create_rectangle)(g // 2 + 1, arriba - m + g // 2 + 1, W - g // 2 - 1, H - g // 2 - 1, outline=OK, width=g)
        cx, y0, a = W // 2, round((2 if sube else 7) * k), round(13 * k)
        c.create_polygon(cx - a // 2, y0, cx + a // 2, y0, cx + a // 2, y0 + a * 3 // 4, cx + a, y0 + a * 3 // 4, cx, y0 + a * 7 // 4,
                         cx - a, y0 + a * 3 // 4, cx - a // 2, y0 + a * 3 // 4, fill=OK, outline=BG, width=max(1, round(k)))


def compras(s):
    """Filas del panel de compras: [(nombre, valor, color, icono, caras de rivales)]. Lo que ya sale arriba no se repite."""
    v = s.get("vista") or {}
    t = v.get("tienda") or {}
    if not s.get("connected") or s.get("game_state") != LIVE:
        return []
    arriba = (v.get("item") or [""])[0]
    out = []
    for nombre, nota, ico in [r for r in t.get("sug") or [] if r[0] != arriba][:2]:
        nota = nota.split(",")[0]
        out.append((nombre, "Te alcanza" if nota == "Ya te alcanza" else nota, OK if nota == "Ya te alcanza" else INK, ico, []))
    for g in t.get("contra") or []:
        for nombre, _, ico in [r for r in g["its"] if r[0] != arriba][:1]:
            out.append((nombre, "", INK, ico, g["h"][:2]))
    return out


class Compras:
    """Qué comprar, pegado debajo del overlay y del mismo ancho. Se oculta y se muestra con Ctrl+Alt+I."""
    def __init__(self, raiz, win, iconos):
        import tkinter as tk
        self.win, self.ic, self.foto = win, iconos, tk.PhotoImage
        self.puesta, self.hecho, self.fotos, self.sitio = False, None, {}, (0, 0)
        self.t = t = tk.Toplevel(raiz)
        t.title("Compras Draftor")
        t.overrideredirect(True)
        t.attributes("-topmost", True)
        t.attributes("-alpha", .85)
        self.cv = tk.Canvas(t, bg=BG, highlightthickness=1, highlightbackground=LINE)
        self.cv.pack(fill="both", expand=True)
        t.update_idletasks()
        win.show(t.winfo_id(), False)

    def paso(self, filas, caja, rect):
        """caja: (x, y, ancho, alto, escala) del overlay de arriba, o None si no se está viendo."""
        ver = bool(filas and caja)
        if ver != self.puesta:
            self.puesta, self.hecho = ver, None
            self.win.show(self.t.winfo_id(), ver)
            self.t.update_idletasks()
        if ver:
            self.dibuja(filas, caja, rect)
            self.win.style(self.t.winfo_id(), True)
            self.win.place(self.t.winfo_id(), *self.sitio)

    def imagen(self, k, w, h):
        m = self.ic.get(k) if self.ic and k else None
        if m is None:
            return None
        if (k, w, h) not in self.fotos:
            self.fotos[k, w, h] = self.foto(master=self.t, data=self.ic.celda(m, w, h), format="png")
        return self.fotos[k, w, h]

    def dibuja(self, filas, caja, rect):
        X, Y, W, H0, k = caja
        px = lambda v: max(1, round(v * k))
        alto, iw = px(31), px(50) if self.ic else 0
        H, y = px(30) + alto * len(filas) + px(4), Y + H0 + px(6)
        if y + H > rect[1] + rect[3]:  # no cabe abajo: va encima, o al lado si tampoco cabe
            y = Y - H - px(6)
        self.sitio = (X, y) if y >= rect[1] else (X + W + px(6) if X + 2 * W < rect[0] + rect[2] else X - W - px(6), Y)
        listas = [bool(self.imagen(i, iw, alto)) for *_, i, _ in filas] if self.ic else []
        caras = [bool(self.imagen(i, px(40), px(23))) for *_, hs in filas for i in hs]
        clave = (filas, listas, caras, W, H, k)
        if clave == self.hecho:
            return
        self.hecho = clave
        if len(self.fotos) > 80:
            self.fotos.clear()
        self.t.geometry(f"{W}x{H}+{self.sitio[0]}+{self.sitio[1]}")
        c = self.cv
        c.delete("all")
        c.create_text(px(10), px(16), anchor="w", text="Qué comprar", fill=MUT, font=(TEXTO, -px(14)))
        yy = px(30)
        for nombre, val, col, ico, hs in filas:
            mid, fin = yy + alto // 2, W - px(10)
            f = self.imagen(ico, iw, alto) if iw else None
            if f:
                c.create_image(0, yy, anchor="nw", image=f)
            for i in hs:
                f = self.imagen(i, px(40), px(23))
                if f:
                    c.create_image(fin, mid, anchor="e", image=f)
                    fin -= px(43)
            if val:
                i = c.create_text(fin, mid, anchor="e", text=val, fill=col, font=(NUMERO, -px(15), "bold"))
                fin = c.bbox(i)[0]
            i = c.create_text(iw + px(8), mid, anchor="w", text=nombre, fill=INK, font=(TEXTO, -px(17)))
            while nombre and c.bbox(i)[2] > fin - px(6):
                nombre = nombre[:-1]
                c.itemconfigure(i, text=nombre.rstrip() + "…")
            yy += alto


class Windows:
    """Lo que tkinter no trae: dejar pasar los clics, atajos globales y saber si Dota está al frente."""
    TITLE = "Dota 2"

    def __init__(self):
        import ctypes
        from ctypes import wintypes as w
        self.c, self.w, self.u = ctypes, w, ctypes.WinDLL("user32", use_last_error=True)
        u, H = self.u, w.HWND
        for name, args, res in (("GetForegroundWindow", [], H), ("GetWindowTextW", [H, w.LPWSTR, ctypes.c_int], ctypes.c_int),
                                ("GetClientRect", [H, ctypes.POINTER(w.RECT)], w.BOOL), ("ClientToScreen", [H, ctypes.POINTER(w.POINT)], w.BOOL),
                                ("GetAncestor", [H, w.UINT], H), ("GetWindowLongW", [H, ctypes.c_int], w.LONG),
                                ("SetWindowLongW", [H, ctypes.c_int, w.LONG], w.LONG),
                                ("ShowWindow", [H, ctypes.c_int], w.BOOL),
                                ("SetWindowPos", [H, H, ctypes.c_int, ctypes.c_int, ctypes.c_int, ctypes.c_int, w.UINT], w.BOOL),
                                ("RegisterHotKey", [H, ctypes.c_int, w.UINT, w.UINT], w.BOOL),
                                ("GetMessageW", [ctypes.POINTER(w.MSG), H, w.UINT, w.UINT], w.BOOL)):
            f = getattr(u, name)
            f.argtypes, f.restype = args, res
        try:
            ctypes.windll.shcore.SetProcessDpiAwareness(2)
        except (AttributeError, OSError):
            u.SetProcessDPIAware()

    def dota(self):
        """(x, y, ancho, alto) de Dota si está al frente, o None."""
        h, buf = self.u.GetForegroundWindow(), self.c.create_unicode_buffer(64)
        self.u.GetWindowTextW(h, buf, 64)
        if buf.value != self.TITLE:
            return None
        r, p = self.w.RECT(), self.w.POINT(0, 0)
        if not self.u.GetClientRect(h, self.c.byref(r)) or r.bottom < 400 or not self.u.ClientToScreen(h, self.c.byref(p)):
            return None
        return p.x, p.y, r.right, r.bottom

    def show(self, wid, on):
        self.u.ShowWindow(self.u.GetAncestor(wid, 2), 4 if on else 0)  # 4 = mostrar sin activar

    def place(self, wid, x, y):
        """Posición exacta: la que se pide por tkinter a veces se pierde al mostrar la ventana."""
        self.u.SetWindowPos(self.u.GetAncestor(wid, 2), self.w.HWND(-1), x, y, 0, 0, 0x1 | 0x10)

    def style(self, wid, through):
        """Encima de todo, sin quitarle el foco a Dota, y transparente a los clics salvo al moverlo."""
        h = self.u.GetAncestor(wid, 2)
        old = self.u.GetWindowLongW(h, -20)
        new = (old | 0x80000 | 0x8000000 | 0x80 | 0x20) if through else (old | 0x80000 | 0x8000000 | 0x80) & ~0x20
        if new != old:
            self.u.SetWindowLongW(h, -20, new)
        self.u.SetWindowPos(h, self.w.HWND(-1), 0, 0, 0, 0, 0x1 | 0x2 | 0x10)

    def hotkeys(self, keys, call):
        def loop():
            for i, k in enumerate(keys, 1):
                if not self.u.RegisterHotKey(None, i, 0x4000 | 0x1 | 0x2, ord(k)):
                    print(f"Overlay: otro programa ya usa Ctrl+Alt+{k}.", flush=True)
            m = self.w.MSG()
            while self.u.GetMessageW(self.c.byref(m), None, 0, 0) > 0:
                if m.message == 0x312:
                    call(keys[m.wParam - 1])
        threading.Thread(target=loop, daemon=True).start()


class Overlay:
    # ancho y tamaño de letra a 1080p. En el draft va en la columna libre de la derecha: a la izquierda taparía
    # los retratos de los héroes, que además es donde lector.py ve los bans
    SIZE = {"": (270, 17), "d": (188, 14)}
    ICONO = {"": (50, 31), "d": (44, 27)}  # casilla del icono, y alto de su fila

    def __init__(self, datos, win, opacidad=.85, iconos=None):
        import tkinter as tk
        self.foto, self.fotos, self.ic = tk.PhotoImage, {}, iconos
        self.d, self.win = datos, win
        self.cfg = {"x": .015, "y": .19, "k": 1.0, "dx": .9, "dy": .17, "dk": 1.0, "compras": 1.0}  # fracción de la ventana de Dota; d = draft
        try:
            with open(CFG, encoding="utf-8") as f:
                self.cfg.update({k: float(v) for k, v in json.load(f).items() if k in self.cfg})
        except (OSError, ValueError, TypeError, AttributeError):
            pass
        self.m, self.error = "", ""
        self.hidden = self.move = self.shown = False
        self.keys, self.rect, self.drawn, self.grab = [], None, None, None
        self.tk = r = tk.Tk()
        r.title("Overlay Draftor")
        r.overrideredirect(True)
        r.attributes("-topmost", True)
        r.attributes("-alpha", opacidad)
        self.cv = tk.Canvas(r, bg=BG, highlightthickness=1, highlightbackground=LINE)
        self.cv.pack(fill="both", expand=True)
        self.cv.bind("<Button-1>", lambda e: setattr(self, "grab", (e.x, e.y)))
        self.cv.bind("<B1-Motion>", self.drag)
        self.cv.bind("<MouseWheel>", lambda e: self.zoom(1 if e.delta > 0 else -1))
        r.update_idletasks()
        win.show(r.winfo_id(), False)
        self.flecha = Flecha(r, win, iconos) if iconos and mss else None
        self.compras = Compras(r, win, iconos)
        self.caja = None
        win.hotkeys("OPIR", self.keys.append)

    def zoom(self, d):
        if self.move:
            self.cfg[self.m + "k"] = min(2.0, max(.6, self.cfg[self.m + "k"] + .05 * d))
            self.paso()

    def drag(self, e):
        if self.move and self.rect and self.grab:
            x, y, w, h = self.rect
            self.cfg[self.m + "x"] = (e.x_root - self.grab[0] - x) / w
            self.cfg[self.m + "y"] = (e.y_root - self.grab[1] - y) / h
            self.paso()

    def save(self):
        try:
            os.makedirs(APPDIR, exist_ok=True)
            with open(CFG, "w", encoding="utf-8") as f:
                json.dump(self.cfg, f)
        except OSError as e:
            print("Overlay: no se pudo guardar la posición:", e, flush=True)

    def tick(self):
        """Cuatro veces por segundo. Si algo falla se avisa y se sigue: nunca queda una imagen congelada."""
        try:
            self.paso()
        except Exception as e:
            if repr(e) != self.error:
                self.error = repr(e)
                print("Overlay: algo falló y lo reintento:", self.error, flush=True)
            self.drawn, self.shown = None, False
            self.win.show(self.tk.winfo_id(), False)
        self.tk.after(250, self.tick)

    def paso(self):
        while self.keys:
            tecla = self.keys.pop(0)
            if tecla == "O":
                self.hidden = not self.hidden
            elif tecla == "R":
                threading.Thread(target=self.d.roshan, daemon=True).start()
            elif tecla == "I":
                self.cfg["compras"] = 0.0 if self.cfg["compras"] else 1.0
                self.save()
            else:
                self.move = not self.move
                if self.move:
                    self.hidden = False
                else:
                    self.save()
        front = self.win.dota()
        if front:
            self.rect = front
        if self.flecha:
            self.flecha.paso(self.d.s, front if not self.hidden and self.d.vivo() else None)
        ls = self.d.lineas()
        self.m = "d" if self.d.s.get("game_state") in DRAFT else ""
        if self.move:
            ls = (ls or EJEMPLO) + \
                 [("Ctrl+Alt+P para fijar", None, MUT, "")]
        ver = self.d.prueba()
        if ver and not self.rect:  # Dota todavía no se ha visto: se usa la pantalla entera
            self.rect = (0, 0, self.tk.winfo_screenwidth(), self.tk.winfo_screenheight())
        show = bool(ls) and self.rect and (ver or not self.hidden and (front or self.move))
        if bool(show) != self.shown:
            self.shown, self.drawn = bool(show), None
            self.win.show(self.tk.winfo_id(), self.shown)
            self.tk.update_idletasks()  # la posición que se pide con la ventana escondida se pierde
        if show:
            self.draw(ls)
            self.win.style(self.tk.winfo_id(), not self.move)
            self.win.place(self.tk.winfo_id(), *self.caja[:2])
        self.compras.paso(compras(self.d.s) if show and self.cfg["compras"] and self.d.vivo() else [], self.caja if show else None, self.rect)

    @staticmethod
    def destacada(ls):
        """La fila que va en dorado: tu mejor pick, la habilidad que toca o lo que falta menos de 30 segundos."""
        return next((i for i, (_, v, col, _) in enumerate(ls) if v and (v.startswith(("+", "Nivel")) or (col == WARN and v[0].isdigit() and (":" in v or v.endswith("cargas"))))), None)

    def icono(self, k, w, h):
        if (k, w, h) not in self.fotos:
            self.fotos[k, w, h] = self.foto(master=self.tk, data=self.ic.celda(self.ic.get(k), w, h), format="png")
        return self.fotos[k, w, h]

    def draw(self, ls):
        x, y, w, h = self.rect
        k = h / 1080 * self.cfg[self.m + "k"]
        px = lambda v: max(1, round(v * k))
        wide, letra = self.SIZE[self.m]
        iw, ih = self.ICONO[self.m] if self.ic else (0, 27)
        alto = [px(24 if v is None else ih if i else 27) for _, v, _, i in ls]
        W, H = px(wide + iw - (20 if iw else 0)), px(16) + sum(alto)
        pics = [self.ic.get(i) is not None if self.ic and i else False for *_, i in ls]
        # dentro de la pantalla y debajo de la barra de héroes, que es lo que lee lector.py
        self.cfg[self.m + "x"] = min(max(self.cfg[self.m + "x"], 0), 1 - W / w)
        self.cfg[self.m + "y"] = min(max(self.cfg[self.m + "y"], .14), 1 - H / h)
        X, Y = x + round(self.cfg[self.m + "x"] * w), y + round(self.cfg[self.m + "y"] * h)
        self.caja = (X, Y, W, H, k)
        geo = f"{W}x{H}+{X}+{Y}"
        if (geo, ls, pics) == self.drawn:
            return
        self.drawn = (geo, ls, pics)
        self.tk.geometry(geo)
        c, yy = self.cv, px(8)
        c.delete("all")
        if len(self.fotos) > 80:
            self.fotos.clear()
        c.create_rectangle(0, 0, W, px(4), fill=WARN, width=0)
        oro = self.destacada(ls)
        for n, (text, val, col, ico) in enumerate(ls):
            row, left = alto[n], px(10)
            if n == oro:
                c.create_rectangle(0, yy, W, yy + row, fill=WARN, width=0)
                col = BG
            if iw and ico:
                left = px(iw) + px(8)
                if pics[n]:
                    c.create_image(0, yy, anchor="nw", image=self.icono(ico, px(iw), row))
            mid, size = yy + row // 2, -px(13 if val is None and self.m else 14 if val is None else letra)
            right = 0
            if val is not None:
                i = c.create_text(W - px(10), mid, anchor="e", text=val, fill=col, font=(NUMERO, size, "bold"))
                right = W - c.bbox(i)[0] + px(8)
            i = c.create_text(left, mid, anchor="w", text=text, fill=col if col in (WARN, MUT, BG) else INK, font=(TEXTO, size))
            while text and c.bbox(i)[2] > W - (right or px(6)):  # nombres largos: se recortan
                text = text[:-1]
                c.itemconfigure(i, text=text.rstrip() + "…")
            yy += row


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--server", default="http://localhost:8080", help="dirección de tu servidor (el .bat ya la trae)")
    ap.add_argument("--opacidad", type=float, default=.85, help="de 0.3 a 1")
    a = ap.parse_args()
    if not WIN:
        sys.exit("El overlay es para Windows.")
    try:
        import tkinter  # noqa: F401
    except ImportError:
        sys.exit("Overlay: a tu Python le falta tkinter. Instálalo desde python.org con la opción tcl/tk. El lector sigue igual.")
    win, d = Windows(), Datos(a.server)
    d.start()
    ic = Iconos() if cv2 else None
    if ic:
        ic.start()
    else:
        print("Overlay: sin iconos porque falta OpenCV. Abre iniciar-lector.bat, que lo instala.", flush=True)
    o = Overlay(d, win, min(1, max(.3, a.opacidad)), ic)
    print("Overlay listo. Ctrl+Alt+O lo oculta o muestra; Ctrl+Alt+P permite arrastrarlo y cambiar su tamaño con la rueda; Ctrl+Alt+I oculta o muestra qué comprar.", flush=True)
    o.tick()
    o.tk.mainloop()


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
__DOTA_ARCHIVO_7__
cat > "$TMP/iniciar-lector.bat" <<'__DOTA_ARCHIVO_8__'
@echo off
title Lector y overlay de Dota 2 (cierra esta ventana para detenerlo)
cd /d "%~dp0"
where py >nul 2>nul || (echo Falta Python 3. Instalalo desde python.org y vuelve a abrir este archivo. & pause & exit /b 1)
py -3 -c "import mss, cv2, numpy" 2>nul || py -3 -m pip install --user mss opencv-python numpy
if exist overlay.py start "" /b py -3 overlay.py --server __SERVER__
py -3 lector.py --server __SERVER__ --token __TOKEN__ %*
pause
__DOTA_ARCHIVO_8__
cat > "$TMP/requirements.txt" <<'__DOTA_ARCHIVO_9__'
numpy
scipy
scikit-learn
__DOTA_ARCHIVO_9__
cat > "$TMP/actualizar.sh" <<'__DOTA_ARCHIVO_10__'
#!/usr/bin/env bash
# Mantiene este servidor al día con el repositorio. Si es público entra directo; si es privado, con una llave.
# El instalador lo deja como el comando:  dota-draft-actualizar
#   dota-draft-actualizar             descarga la última versión y la instala
#   dota-draft-actualizar --forzar    reinstala aunque no haya cambios
#   dota-draft-actualizar --conectar  solo conecta con GitHub (lo usa el instalador)
set -euo pipefail
APP="${APP:-/opt/dota-draft}"
SLUG=wfgongora-git/dota-draft
PUBLIC="${PUBLIC_URL:-https://github.com/$SLUG.git}"
URL="${REPO_URL:-git@github.com:$SLUG.git}"
REPO="$APP/repo"
KEY="$APP/github_key"
HOSTS="$APP/github_hosts"

[ "$(id -u)" -eq 0 ] || { echo "Corre esto como root."; exit 1; }
if ! command -v git >/dev/null || ! command -v ssh-keygen >/dev/null; then
  apt-get update -qq
  DEBIAN_FRONTEND=noninteractive apt-get install -y -qq git openssh-client >/dev/null
fi
mkdir -p "$APP"
# Llave propia de este LXC. Solo sirve para leer este repositorio.
[ -s "$KEY" ] || ssh-keygen -q -t ed25519 -N "" -C "lxc-dota-draft" -f "$KEY"
# Identidad pública de GitHub: evita conectarse a un impostor
echo "github.com ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl" > "$HOSTS"
export GIT_SSH_COMMAND="ssh -i $KEY -o IdentitiesOnly=yes -o BatchMode=yes -o ConnectTimeout=15 -o UserKnownHostsFile=$HOSTS -o StrictHostKeyChecking=yes"

can_read() { ERR="$(git ls-remote "$URL" refs/heads/master 2>&1 >/dev/null)"; }

connect() {
  if GIT_TERMINAL_PROMPT=0 git -c credential.helper= ls-remote "$PUBLIC" refs/heads/master >/dev/null 2>&1; then URL="$PUBLIC"; return 0; fi
  can_read && return 0
  if [ ! -t 0 ]; then
    echo "Falta conectar con GitHub. Corre a mano: dota-draft-actualizar"
    return 1
  fi
  cat <<TXT

--- Conectar con GitHub (una sola vez) ---
1. Abre  https://github.com/$SLUG/settings/keys/new
2. En "Title" escribe:  LXC Dota
3. En "Key" pega esta línea completa:

$(cat "$KEY.pub")

4. NO marques "Allow write access" y toca "Add key".

TXT
  while true; do
    read -r -p "Cuando esté lista presiona Enter (o escribe s para saltar): " ans || return 1
    [ "$ans" = "s" ] && return 1
    can_read && { echo "Conectado con GitHub."; return 0; }
    echo "Todavía no hay acceso. GitHub respondió: $(echo "$ERR" | head -n 1)"
  done
}

connect || { echo "Sin conexión con GitHub: la página sigue funcionando igual. Puedes hacerlo después con: dota-draft-actualizar"; exit 2; }

old=""
if [ -d "$REPO/.git" ]; then
  old="$(git -C "$REPO" rev-parse HEAD)"
  git -C "$REPO" remote set-url origin "$URL"
  git -C "$REPO" fetch -q origin master
  git -C "$REPO" reset -q --hard origin/master   # copia de solo lectura: siempre igual a GitHub
else
  rm -rf "$REPO"
  git clone -q --branch master "$URL" "$REPO"
fi
[ "${1:-}" = "--conectar" ] && exit 0

new="$(git -C "$REPO" rev-parse HEAD)"
installed="$(cat "$APP/version" 2>/dev/null || true)"
if [ "$new" = "$installed" ] && [ "${1:-}" != "--forzar" ]; then
  echo "Ya tienes la última versión ($(git -C "$REPO" log -1 --format='%h, %cs'))."
  exit 0
fi
if [ -n "$installed" ] && git -C "$REPO" cat-file -e "$installed" 2>/dev/null; then
  echo "Novedades:"
  git -C "$REPO" log --no-merges --format='  - %s' "$installed..$new"
  # Reentrenar tarda: solo si cambió el entrenamiento o todavía no hay modelo
  if [ -s "${WEB:-/var/www/dota-draft}/model.json" ] && git -C "$REPO" diff --quiet "$installed" "$new" -- entrenar.py requirements.txt; then
    export SKIP_TRAIN=1
  fi
fi
exec bash "$REPO/instalar.sh"
__DOTA_ARCHIVO_10__
cat > "$TMP/instalar.sh" <<'__DOTA_ARCHIVO_11__'
#!/usr/bin/env bash
# Instala o actualiza el asistente de draft en un LXC Debian/Ubuntu (como root):
#   bash instalar.sh
# Después, para actualizar desde GitHub:   dota-draft-actualizar
# Opcional:  PORT=8090 ACCOUNT=tu_id TRAIN_TZ=America/Lima SKIP_TRAIN=1 bash instalar.sh
set -euo pipefail
CONF=/opt/dota-draft/config
saved() { sed -n "s/^$1=//p" "$CONF" 2>/dev/null || true; }   # lo que elegiste la vez anterior
PORT="${PORT:-$(saved PORT)}"; PORT="${PORT:-8080}"
ACCOUNT="${ACCOUNT:-$(saved ACCOUNT)}"
TRAIN_TZ="${TRAIN_TZ:-$(saved TRAIN_TZ)}"; TRAIN_TZ="${TRAIN_TZ:-$(readlink -f /etc/localtime | sed -n "s#.*/zoneinfo/##p")}"; TRAIN_TZ="${TRAIN_TZ:-UTC}"   # la del servidor
GSI_HOST="${GSI_HOST:-$(saved GSI_HOST)}"
SRC="$(cd "$(dirname "$0")" && pwd)"
WEB=/var/www/dota-draft
APP=/opt/dota-draft
LOG=/var/log/dota-draft.log
IP="${GSI_HOST:-$(hostname -I | awk '{print $1}')}"

[ "$(id -u)" -eq 0 ] || { echo "Corre este script como root."; exit 1; }

if [ -z "$ACCOUNT" ] && [ ! -f "$CONF" ] && [ -t 0 ]; then
  echo "Tu ID de cuenta de Dota (el número de tu perfil en el juego, o el de tu página en opendota.com/players/...)."
  echo "Sirve para usar partidas de tu rango y tu historial. Presiona Enter si prefieres ponerlo después."
  read -r -p "ID: " ACCOUNT || true
fi
ACCOUNT="$(printf %s "$ACCOUNT" | tr -cd 0-9)"
# Si pegaron el SteamID64, se convierte al ID de Dota
if [ "${#ACCOUNT}" -eq 17 ]; then ACCOUNT=$((ACCOUNT - 76561197960265728)); fi

echo "==> Paquetes"
apt-get update -qq
DEBIAN_FRONTEND=noninteractive apt-get install -y -qq nginx python3 python3-venv ca-certificates curl tzdata cron >/dev/null

echo "==> Archivos"
mkdir -p "$WEB" "$APP"
install -m 644 "$SRC/web/index.html" "$SRC/web/amenazas.json" "$SRC/web/posiciones.json" "$WEB/"
install -m 644 "$SRC/lector.py" "$SRC/overlay.py" "$WEB/"
install -m 755 "$SRC/entrenar.py" "$SRC/habilidades.py" "$SRC/gsi_server.py" "$APP/"
install -m 755 "$SRC/actualizar.sh" /usr/local/bin/dota-draft-actualizar
printf 'PORT=%s\nACCOUNT=%s\nTRAIN_TZ=%s\nGSI_HOST=%s\n' "$PORT" "$ACCOUNT" "$TRAIN_TZ" "$GSI_HOST" > "$CONF"
rm -f "$WEB/instalar-lector.ps1" "$APP/instalar-lector.ps1" "$APP/lector.py" "$APP/iniciar-lector.bat"

printf '{"account":"%s"}\n' "$ACCOUNT" > "$WEB/config.json"

# Clave para que el receptor solo acepte datos de tu Dota. Se conserva al actualizar.
[ -s "$APP/gsi_token" ] || od -An -N18 -tx1 /dev/urandom | tr -d ' \n' > "$APP/gsi_token"
chown root:www-data "$APP/gsi_token"; chmod 640 "$APP/gsi_token"
TOKEN="$(cat "$APP/gsi_token")"

cat > "$WEB/gamestate_integration_draft.cfg" <<CFG
"dota-draft"
{
    "uri"           "http://${IP}:${PORT}/gsi"
    "timeout"       "5.0"
    "buffer"        "0.1"
    "throttle"      "0.5"
    "heartbeat"     "10.0"
    "data"
    {
        "provider"  "1"
        "map"       "1"
        "player"    "1"
        "hero"      "1"
        "items"     "1"
        "abilities" "1"
        "events"    "1"
    }
    "auth"
    {
        "token"     "${TOKEN}"
    }
}
CFG
sed -e "s#__SERVER__#http://${IP}:${PORT}#" -e "s#__TOKEN__#${TOKEN}#" -e 's/$/\r/' "$SRC/iniciar-lector.bat" > "$WEB/iniciar-lector.bat"
chmod 644 "$WEB"/*

echo "==> Receptor de Dota"
cat > /etc/systemd/system/dota-draft-gsi.service <<UNIT
[Unit]
Description=Receptor de Dota 2 para el asistente de draft
After=network.target

[Service]
User=www-data
ExecStart=/usr/bin/python3 $APP/gsi_server.py --port 3001 --token-file $APP/gsi_token --db /var/lib/dota-draft/historial.db
StateDirectory=dota-draft
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable -q dota-draft-gsi
systemctl restart dota-draft-gsi

echo "==> nginx en el puerto $PORT"
cat > /etc/nginx/sites-available/dota-draft <<NGINX
server {
    listen ${PORT};
    root ${WEB};
    index index.html;
    access_log off;
    gzip on;
    gzip_types application/json application/javascript text/css;
    add_header Cache-Control "no-cache";
    location /gsi {
        proxy_pass http://127.0.0.1:3001;
        client_max_body_size 2m;
    }
    location ~ \.(cfg|bat|py)\$ {
        default_type application/octet-stream;
        types { }
        add_header Cache-Control "no-cache";
        add_header Content-Disposition "attachment";
    }
}
NGINX
ln -sf /etc/nginx/sites-available/dota-draft /etc/nginx/sites-enabled/dota-draft
nginx -t -q
systemctl enable -q nginx
systemctl restart nginx

echo "==> Entorno de Python"
[ -x "$APP/venv/bin/python" ] || python3 -m venv "$APP/venv"
"$APP/venv/bin/pip" install --quiet --disable-pip-version-check --upgrade -r "$SRC/requirements.txt"

cat > "$APP/reentrenar.sh" <<RETRAIN
#!/usr/bin/env bash
# flock evita que dos entrenamientos corran a la vez
cd $APP && exec flock -n $APP/.lock $APP/venv/bin/python -u entrenar.py --account "$ACCOUNT" --db $APP/partidas.db --out $WEB/model.json "\$@"
RETRAIN
chmod +x "$APP/reentrenar.sh"
cat > "$APP/habilidades.sh" <<HAB
#!/usr/bin/env bash
# Orden de habilidades de tu rango: unas 900 llamadas a OpenDota por corrida (el tope gratis es de 3.000 al día)
cd $APP && exec flock -n $APP/.lock-hab $APP/venv/bin/python -u habilidades.py --partidas $APP/partidas.db --db $APP/habilidades.db --out $WEB/habilidades.json "\$@"
HAB
chmod +x "$APP/habilidades.sh"

# Todos los días a las 5:20 a. m. de TRAIN_TZ, convertido a la hora del LXC
T=$(TZ="$TRAIN_TZ" date -d "05:20" +%s)
echo "$(date -d "@$T" +%-M) $(date -d "@$T" +%-H) * * * root $APP/reentrenar.sh >> $LOG 2>&1" > /etc/cron.d/dota-draft
T=$((T + 3000))  # 50 minutos después, cuando ya terminó el modelo
echo "$(date -d "@$T" +%-M) $(date -d "@$T" +%-H) * * * root $APP/habilidades.sh >> $LOG 2>&1" >> /etc/cron.d/dota-draft
echo "10 4 * * * www-data /usr/bin/python3 $APP/gsi_server.py --db /var/lib/dota-draft/historial.db --respaldar /var/lib/dota-draft/copias >/dev/null 2>&1" > /etc/cron.d/dota-draft-copia
cat > /etc/logrotate.d/dota-draft <<ROT
$LOG {
    monthly
    rotate 3
    compress
    missingok
    notifempty
}
ROT

echo "==> Comprobación"
sleep 1
curl -fsS -o /dev/null "http://127.0.0.1:${PORT}/" && echo "    página: bien" || echo "    página: NO responde (revisa: systemctl status nginx)"
curl -fsS "http://127.0.0.1:${PORT}/gsi/state" >/dev/null && echo "    receptor: bien" || echo "    receptor: NO responde (revisa: systemctl status dota-draft-gsi)"

echo
echo "Página lista: http://${IP}:${PORT}"

# Qué versión quedó instalada, y conexión con GitHub para las próximas
if [ -d "$SRC/.git" ]; then
  git -c safe.directory="$SRC" -C "$SRC" rev-parse HEAD > "$APP/version"
else
  rm -f "$APP/version"
  dota-draft-actualizar --conectar || true
fi
if [ "${SKIP_TRAIN:-0}" = "1" ]; then
  echo "Se conserva el modelo actual. Para reentrenar ya: $APP/reentrenar.sh"
else
  echo "==> Descargando partidas All Pick de tu rango y entrenando (hasta unos 15 minutos)."
  echo "    La página ya funciona mientras tanto. Si ves HTTP 429, espera: reintenta solo."
  "$APP/reentrenar.sh" 2>&1 | tee -a "$LOG" || echo "No se pudo entrenar todavía; se vuelve a intentar cada día a las 5:20 a. m."
fi
if [ ! -s "$WEB/habilidades.json" ] && [ -s "$APP/partidas.db" ]; then
  echo "==> Orden de habilidades: se recoge en segundo plano (unos 25 minutos). Puedes cerrar esta ventana."
  systemd-run --quiet --collect --unit=dota-draft-habilidades /bin/bash -c "$APP/habilidades.sh >> $LOG 2>&1" || echo "    Se recogerá esta madrugada."
fi
cat <<FIN

En tu PC con Windows:
  1. Dota (solo la primera vez): copia http://${IP}:${PORT}/gamestate_integration_draft.cfg en
     ...\\steamapps\\common\\dota 2 beta\\game\\dota\\cfg\\gamestate_integration\\
     y agrega -gamestateintegration a las opciones de lanzamiento.
  2. Lector y overlay: descarga en una misma carpeta (reemplaza los anteriores)
     http://${IP}:${PORT}/lector.py
     http://${IP}:${PORT}/overlay.py   (opcional: la franja encima del juego)
     http://${IP}:${PORT}/iniciar-lector.bat
     y abre iniciar-lector.bat antes de jugar.

Para actualizar cuando haya cambios en GitHub, en este LXC:   dota-draft-actualizar
Registro del entrenamiento: $LOG
Historial de tus partidas (se conserva al actualizar): /var/lib/dota-draft/historial.db
Copias diarias del historial (las últimas 14): /var/lib/dota-draft/copias
FIN
__DOTA_ARCHIVO_11__
bash "$TMP/instalar.sh"
