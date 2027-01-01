#!/usr/bin/env bash
# Asistente de draft Dota 2 - instalador completo, todo en un archivo.
# Uso, dentro del LXC como root:   bash instalar-completo.sh
# Generado por tools/build_installer.py: no lo edites a mano.
set -euo pipefail
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/web/js"
cat > "$TMP/web/index.html" <<'__DOTA_ARCHIVO_0__'
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="theme-color" content="#0A0D13">
<title>Draftor</title>
<link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 40 40'%3E%3Crect width='40' height='40' rx='8' fill='%23121720'/%3E%3Cpath transform='translate(5 5) scale(.75)' fill='%23FFCE70' d='M2 3h24l13 17-13 17H2l12-17L8 12h10l6 8-6 9h4l7-9-8-11H6Z'/%3E%3C/svg%3E">
<link rel="stylesheet" href="estilo.css">
</head>
<body data-v="inicio">
<nav id="nav" class="tabs" aria-label="Pantallas">
  <div class="marca"><svg viewBox="0 0 40 40" aria-hidden="true"><path fill="currentColor" d="M2 3h24l13 17-13 17H2l12-17L8 12h10l6 8-6 9h4l7-9-8-11H6Z"/></svg><span>Draftor</span></div>
  <div class="rot">Juego</div>
  <button data-v="inicio" data-ico="plan"><span>Plan</span></button>
  <button data-v="draft" data-ico="draft"><span>Draft</span></button>
  <button data-v="avisos" data-ico="partida"><span>Partida</span></button>
  <hr>
  <div class="rot">Análisis</div>
  <button data-v="historial" data-ico="progreso"><span>Progreso</span></button>
  <button data-v="items" data-ico="heroes"><span>Héroes</span></button>
  <div class="aire"></div>
  <hr>
  <button data-v="estado" data-ico="conexion"><span>Conexión</span></button>
  <button data-v="ajustes" data-ico="ajustes"><span>Ajustes</span></button>
  <div class="rot pie" id="ver"></div>
</nav>
<div id="app">
<header>
  <h1 id="titulo">Draftor</h1>
  <span id="st" aria-live="polite">Cargando héroes…</span>
  <div class="aire"></div>
  <button id="buscar" class="llano" data-ico="buscar"><span>Buscar héroe</span><kbd>Ctrl K</kbd></button>
  <button id="cel" class="llano" data-ico="celular" hidden><span>Ver en el celular</span></button>
  <button id="gsi" class="pill" title="Ver la conexión">Dota: sin conectar</button>
  <button id="voz" class="llano solo-ico" data-voz role="switch" aria-checked="false" aria-label="Avisos por voz"></button>
  <button id="ovb" class="llano solo-ico" data-ovp data-ico="overlay" title="Probar el overlay en la pantalla" aria-label="Probar el overlay en la pantalla"></button>
</header>
<button id="muda" hidden>La voz está en silencio. Toca aquí para que pueda sonar.</button>
<main>

<div id="vInicio">
  <section class="tiraA" id="inS" hidden></section>
  <section class="banner" id="inBan" aria-label="Héroe recomendado"></section>
  <div class="trio">
    <section class="panel"><div class="tit"><h2>Para banear</h2><button class="lnk" data-ir="bans">Draft</button></div><div id="inB"></div></section>
    <section class="panel"><div class="tit"><h2>Tu rendimiento</h2><button class="lnk" data-ir="historial">Progreso</button></div><div id="inR"></div></section>
    <section class="panel"><div class="tit"><h2>Fuertes ahora</h2><button class="lnk" data-ir="tiers">Tier list</button></div><div id="inF"></div></section>
  </div>
</div>

<div id="vDraft" hidden>
  <section class="panel equipos">
    <div class="teams">
      <div class="team" style="--c:var(--al)"><h2 id="aT">Tu equipo</h2><div class="slots" id="aS"></div></div>
      <div class="medio"><div class="est"><b id="pct" title="Tu equipo">50%</b><span id="pctR" title="Rivales">50%</span></div><div class="prob" aria-hidden="true"><i id="pb"></i></div><div id="pnote"></div><div id="pfase"></div></div>
      <div class="team" style="--c:var(--en)"><h2 id="eT">Enemigos</h2><div class="slots" id="eS"></div></div>
    </div>
    <div class="fila dbar"><div class="bans" id="bS"></div><div class="ctl"><select id="side" aria-label="Tu lado"><option value="0">Lado automático</option><option value="1">Radiant</option><option value="-1">Dire</option></select><button id="undo" class="llano" data-ico="deshacer"><span>Deshacer</span></button><button id="reset" class="llano oro">Nuevo draft</button></div></div>
  </section>
  <div class="dbusca">
    <div class="ctl" id="dT" role="group" aria-label="A dónde va el héroe que escribas"><button data-k="e">+ Enemigo</button><button data-k="a">+ Mi equipo</button><button data-k="b">+ Ban</button></div>
    <div class="caja"><input id="dQ" class="campo" type="search" placeholder="Buscar héroe: axe, cm, invo…" autocomplete="off" spellcheck="false" role="combobox" aria-expanded="false" aria-controls="dR" aria-label="Buscar héroe para el draft"><kbd class="barra">/</kbd><div id="dR" role="listbox" aria-label="Resultados" hidden></div></div>
    <button id="dTodos" title="Ver los 128 héroes y elegir con el ratón">Ver todos</button>
    <span class="teclas"><kbd>Enter</kbd> selección <kbd>⇧ Enter</kbd> aliado <kbd>Ctrl Enter</kbd> ban</span>
    <div id="dE" role="alert"></div>
  </div>
  <div class="fila filtros">
    <h2 id="sugT">Mejores picks</h2>
    <select id="posc" aria-label="Tu posición en esta partida"></select><span id="roles" class="ctl"></span>
    <div class="aire"></div>
    <div class="seg" id="dSeg" role="group" aria-label="Qué toca ahora"><button data-dv="ban">Banear</button><button data-dv="pick">Elegir</button></div>
  </div>
  <div id="bans"></div>
  <div id="sugVs" class="vsl"></div>
  <div id="sugC">
    <div class="panel lista"><ol id="sug"><li class="nada">Las sugerencias aparecen cuando cargan los datos.</li></ol><div class="fila pieL"><div id="warn"></div><button id="mas" aria-expanded="false">Ver más</button></div></div>
    <div class="panel det" id="pickDetail" hidden></div>
  </div>
</div>

<div id="vAvisos" hidden>
  <div class="pcab"><span id="avF0" class="chip"></span><b id="avC" class="reloj">--:--</b><span id="avT"></span><div class="aire"></div><button data-ovp data-ico="overlay"><span>Overlay</span></button><button id="avOn" aria-pressed="false">Activar avisos</button></div>
  <div class="jg">
    <div class="jb">
      <section class="panel" id="avH"></section>
      <section class="panel" id="avI"></section>
      <section class="panel" id="avR"></section>
      <section class="panel vsl" id="avVs"></section>
      <section class="panel" id="avL"></section>
    </div>
    <div class="jb">
      <section class="panel" id="avEsp"></section>
      <section class="panel aviso" id="avK" aria-live="polite"></section>
      <section class="panel" id="avMapa"><div class="tit"><h2>En el mapa</h2><button class="lnk" data-ajv>Elegir avisos</button></div><div id="avG"></div><div class="nx" id="avN"></div>
        <div id="avRo" class="nxf"><span id="roI"></span><div><b>Roshan</b><span id="roT"></span></div><button id="roD" hidden>Deshacer</button><button id="roM">Murió</button></div></section>
      <section class="panel" id="avS"></section>
      <section class="panel" id="avU" hidden></section>
      <section class="panel nx" id="avX"></section>
    </div>
  </div>
  <section class="panel" id="avPl"><div class="tit"><h2 id="avPt"></h2><div class="ctl"><select id="inH" aria-label="Héroe"></select><button class="lnk" data-ir="ruta">Ver ficha</button></div></div><div class="tira" id="inL"></div></section>
</div>

<div id="vHist" hidden></div>

<div id="vItems" hidden>
  <div id="gal">
    <div class="gtop"><input id="hq" class="campo" type="search" placeholder="Nombre, ID o apodo: axe, 18, cm, invo…" autocomplete="off" spellcheck="false" aria-label="Buscar héroe">
      <select id="gPos" aria-label="Posición"></select><select id="gRol" aria-label="Tipo de héroe"></select><select id="gTier" aria-label="Tier"></select><select id="gOrd" aria-label="Orden"><option value="tier">Por tier</option><option value="az">De la A a la Z</option></select>
      <button id="gPool" aria-pressed="false"></button></div>
    <div id="iQuick" class="ctl"></div>
    <div id="tiers"></div>
  </div>
  <div id="ficha" hidden>
    <div class="fcab"><button id="fVolver" data-ico="volver"><span></span></button><div class="aire"></div><button id="fDraft" class="pri">Ver en el draft</button></div>
    <div id="iHead"></div>
    <div id="iVs"></div>
    <div id="iBody"></div>
  </div>
</div>

<div id="vEstado" hidden>
  <section class="panel senal"><div><h2 id="esR"></h2><p id="esD"></p></div><div class="aire"></div><div class="ctl"><button id="esO" class="pri" data-ico="deshacer"><span>Comprobar otra vez</span></button><button id="esV">Probar voz</button><button data-ovp>Probar overlay</button></div></section>
  <div class="dos">
    <section class="panel"><div class="tit"><h2>Estado de los servicios</h2></div><ul id="esL"></ul></section>
    <div class="col">
    <section class="panel" id="gsiHelp"><h2>Para dejarlo listo</h2>
      <ol>
        <li>Descarga <a id="cfgLink" href="gamestate_integration_draft.cfg" download>gamestate_integration_draft.cfg</a>.</li>
        <li>Cópialo en <code>Steam\steamapps\common\dota 2 beta\game\dota\cfg\gamestate_integration\</code> (crea la carpeta si no existe).</li>
        <li>En Steam: clic derecho en Dota 2 → Propiedades → Opciones de lanzamiento → agrega <code>-gamestateintegration</code>.</li>
        <li>Reinicia Dota. Cuando entres a una partida, arriba debe decir <b>Dota: conectado</b>.</li>
      </ol>
      <div class="note">Con eso la página borra el draft al empezar la selección, pone tu lado y agrega tu héroe. Valve no envía los héroes de los demás.</div>
      <h3>Overlay: lo importante encima del juego</h3>
      <div class="note">Descarga <a href="overlay.py" download>overlay.py</a> en la misma carpeta del lector: se abre con el mismo .bat. Deja esta página abierta, porque es la que calcula las sugerencias.</div>
      <h3>Lector de pantalla: aliados, enemigos y bans</h3>
      <div class="note">En tu PC con Python 3, descarga en una misma carpeta <a href="lector.py" download>lector.py</a> e <a href="iniciar-lector.bat" download>iniciar-lector.bat</a>, y abre el .bat antes de jugar. Lee los retratos de la barra de arriba de Dota (en ventana sin bordes). Si no reconoce a alguien, casi siempre es por una skin que cambia el retrato: escríbelo a mano. Lo que corrijas a mano se respeta.</div>
    </section>
    <section class="panel"><h2>¿Falta un héroe o salió otro?</h2><p>Abre el draft, pulsa el retrato equivocado y busca el correcto. Lo que corriges a mano manda sobre el lector hasta que lo deshagas o empiece otro draft.</p><button data-ir="corregir" data-ico="draft"><span>Corregir héroes</span></button></section>
    <section class="panel"><h2>Atajos del overlay</h2><dl class="atajos"></dl></section>
    </div>
  </div>
</div>

<div id="vAjustes" hidden>
  <div class="aj">
    <nav class="ajn" aria-label="Secciones de Ajustes"><button data-sec="ajVoz">Avisos por voz</button><button data-sec="ajOv">Overlay</button><button data-sec="ajCu">Cuenta y medalla</button><button data-sec="ajHe">Mi pool</button><button data-sec="ajIn">Interfaz</button><button data-sec="ajIm">Datos</button></nav>
    <div class="ajc">
      <section id="ajVoz" class="panel"><div class="tit"><h2>Avisos por voz</h2><button class="lnk" data-rest="voz">Restaurar</button></div>
        <div class="vol"><button class="sw" id="ajV" data-voz role="switch" aria-checked="false" aria-label="Avisos por voz"></button><label for="avV">Volumen</label><input id="avV" type="range" min="10" max="100" step="5"><output id="avVn"></output><button id="avP">Probar voz</button></div>
        <div class="vol" id="avZl" hidden><label for="avZ">Voz</label><select id="avZ"></select></div>
        <div class="note" id="avZ0" hidden>Este PC no tiene voces en español instaladas. Mientras tanto, cada aviso suena como un tono. En Windows se agregan en Configuración, Hora e idioma, Voz.</div>
        <div class="note" id="avZn" hidden>Este navegador solo tiene voces robóticas o básicas. Para una voz natural, abre esta página en Microsoft Edge.</div>
        <h3>Cuánto quieres que te hable</h3>
        <div class="tres" id="avPre" role="group" aria-label="Cuánto quieres que te hable"></div>
        <details id="avD"><summary>Elegir uno por uno</summary><div id="avO"></div>
          <div class="note">Tiempos del parche 7.42. Dota no avisa si es Turbo: ahí el Tormentor, Roshan, el Aegis (4 minutos) y los neutrales van más rápido.</div></details>
        <div class="note">Deja Draftor abierto mientras juegas. Puede quedar detrás de Dota, pero no minimizado.</div>
      </section>
      <section id="ajOv" class="panel"><div class="tit"><h2>Overlay</h2><button class="lnk" data-rest="overlay">Restaurar</button></div>
        <p>Un recuadro pequeño encima de Dota con lo próximo del mapa, tu recompra y qué comprar. Solo en Windows, con Dota en ventana sin bordes.</p>
        <div class="ovfila"><div id="ovPrev" aria-label="Vista previa del overlay"></div>
        <div><div class="vol" id="ovOpL" hidden><label for="ovOp">Opacidad</label><input id="ovOp" type="range" min="30" max="100" step="5"><output id="ovOpN"></output></div>
        <div class="note" id="ovOpT" hidden>Al cambiarla, el overlay se cierra y se abre solo en unos segundos.</div>
        <div class="ctl" style="margin-top:12px"><button class="pri" data-ovp>Probarlo en la pantalla</button></div>
        <dl class="atajos"></dl></div></div>
        <div class="op"><label><input type="checkbox" id="avF"><span>Flecha sobre el poder que toca subir<small>Encendida, mira la barra de poderes mientras tengas un punto sin gastar. Apagada, no mira la pantalla.</small></span></label></div>
      </section>
      <section id="ajCu" class="panel"><div class="tit"><h2>Cuenta y medalla</h2><button class="lnk" data-rest="cuenta">Restaurar medalla</button></div>
        <div class="dosc"><label>ID de cuenta de Dota<input id="acc" class="campo" inputmode="numeric" placeholder="ID de cuenta"></label>
        <label>Medalla para comparar<select id="br">
          <option value="1">Herald</option><option value="2">Guardian</option><option value="3">Crusader</option><option value="4">Archon</option><option value="5">Legend</option><option value="6">Ancient</option><option value="7">Divine</option><option value="8">Immortal</option>
        </select></label></div>
        <div id="me" class="note"></div>
      </section>
      <section id="ajHe" class="panel"><h2>Mi pool</h2>
        <p>Con tu pool, Draftor te dice a quién banear y puede sugerirte solo héroes que juegas.</p>
        <div id="ajP" class="pila"></div><div class="ctl"><button data-dpool>Editar mi pool</button></div>
      </section>
      <section id="ajIn" class="panel"><div class="tit"><h2>Interfaz</h2><button class="lnk" data-rest="interfaz">Restaurar</button></div>
        <div class="op una"><label><input type="checkbox" id="mov"><span>Efectos de movimiento<small>Si Windows tiene las animaciones apagadas, Draftor tampoco anima.</small></span></label>
        <label><input type="checkbox" id="comp"><span>Modo compacto<small>Menú solo con iconos y paneles más apretados.</small></span></label>
        <label><input type="checkbox" id="arte"><span>Mostrar imágenes<small>Apagado, los héroes, items y habilidades salen con sus iniciales, también en el overlay. Al cambiarlo, la pantalla se recarga.</small></span></label></div>
      </section>
      <section id="ajIm" class="panel"><h2>Datos</h2>
        <div class="ctl"><button id="refresh" title="Ignora lo guardado y vuelve a descargar">Actualizar datos</button><span class="note" id="ajD" style="margin:0"></span></div>
        <div id="how" class="note"></div>
      </section>
    </div>
  </div>
</div>
</main>
<footer id="pie"><span id="pieT"></span></footer>
</div>
<dialog id="dSlot" aria-labelledby="dsT">
  <div class="dpc"><h2 id="dsT"></h2><div class="ctl"><button id="dsD" hidden>Quitar</button><button class="pri" id="dsX">Listo</button></div></div>
  <div class="ctl"><div class="seg" id="dsS" role="group" aria-label="Dónde va"><button data-k="a">Mi equipo</button><button data-k="e">Enemigos</button><button data-k="b">Bans</button></div><input id="dsQ" class="campo" type="search" placeholder="Escribe: am, pa, cm, invo… y pulsa Enter" autocomplete="off" spellcheck="false" aria-label="Buscar héroe"></div>
  <div class="grid" id="dsG"></div>
</dialog>
<dialog id="dPool" aria-labelledby="dpT">
  <div class="dpc"><div><h2 id="dpT">Mi pool</h2><div class="note" id="dpN" style="margin:0" aria-live="polite"></div></div><button class="pri" id="dpX">Listo</button></div>
  <div class="ctl"><input id="dpQ" class="campo" type="search" placeholder="Busca y pulsa Enter para marcarlo" autocomplete="off" spellcheck="false" aria-label="Buscar héroe"><button id="dpF">Marcar los más jugados</button><button id="dpB">Quitar todos</button><button id="dpD" hidden>Deshacer</button></div>
  <div class="grid" id="dpG"></div>
</dialog>
<div id="menu" role="menu" hidden></div>
<div id="tostada" role="status" hidden><span></span><button hidden>Deshacer</button></div>
<script src="js/nucleo.js"></script>
<script src="js/componentes.js"></script>
<script src="js/draft.js"></script>
<script src="js/ajustes.js"></script>
<script src="js/objetos.js"></script>
<script src="js/progreso.js"></script>
<script src="js/heroes.js"></script>
<script src="js/navegacion.js"></script>
<script src="js/partida.js"></script>
<script src="js/plan.js"></script>
<script src="js/conexion.js"></script>
<script src="js/gsi.js"></script>
</body>
</html>
__DOTA_ARCHIVO_0__
cat > "$TMP/web/estilo.css" <<'__DOTA_ARCHIVO_1__'
/* Draftor 2.0. Un solo juego de medidas, colores y componentes para todas las pantallas */
:root{color-scheme:dark;--bg:#0A0D13;--pan:#121720;--pan2:#171D28;--line:#252D39;--mut:#9CAABC;--ink:#F5F6FA;--acc:#FFCE70;--al:#62E4C0;--en:#FF8179;
  --hondo:#0C1018;--osc:#19150E;--neu:#7E8DA3;--mio:var(--al);--suyo:var(--en);
  --e1:4px;--e2:8px;--e3:12px;--e4:16px;--e5:24px;--e6:32px;--e7:48px;--r1:7px;--r2:14px;--rail:204px;--alto:40px}
*{box-sizing:border-box}
[hidden]{display:none!important}
html,body{height:100%}
body{margin:0;background:radial-gradient(ellipse at 70% 0,#15202E,transparent 55%) var(--bg);color:var(--ink);font:14px/1.45 'Segoe UI',system-ui,Arial,sans-serif;font-variant-numeric:tabular-nums;display:grid;grid-template-columns:var(--rail) minmax(0,1fr);overflow:hidden}
h1,h2,h3,h4,p{margin:0}h1{font-size:20px;letter-spacing:-.3px}h2{font-size:17px;letter-spacing:-.3px;line-height:1.25}h3{font-size:14px;margin:var(--e4) 0 var(--e2)}h4{font-size:12px;color:var(--mut);font-weight:600;margin:0 0 var(--e1)}
p{color:#C9D3E0}small{font-size:12px;color:var(--mut)}a{color:var(--acc)}code{background:var(--hondo);border:1px solid var(--line);border-radius:4px;padding:1px 5px;font:12px Consolas,monospace;overflow-wrap:anywhere}
img{display:block;background:var(--hondo)}b{font-weight:650}
.nom{font-style:italic;font-weight:900;text-transform:uppercase;letter-spacing:-.04em;line-height:1;overflow-wrap:anywhere}
.w{color:var(--al)}.x{color:var(--en)}.o{color:var(--acc)}.note{font-size:12px;color:var(--mut)}
.ic{width:18px;height:18px;flex:none;fill:none;stroke:currentColor;stroke-width:1.8;stroke-linecap:round;stroke-linejoin:round}
.sb{width:22px;height:22px;flex:none;object-fit:contain;background:none}.sb.li{fill:none;stroke:var(--mut);stroke-width:1.8}
img.sb{object-fit:cover;border-radius:4px}
.pt{display:inline-block;width:8px;height:8px;border-radius:50%;background:var(--c,var(--neu));flex:none}.pt.ok{background:var(--al)}.pt.ojo{background:var(--acc)}.pt.mal{background:var(--en)}

/* Controles */
button,select,input,.campo{font:inherit;color:inherit;min-height:var(--alto);border:1px solid var(--line);border-radius:var(--r1);background:#191F2A;padding:0 14px}
button,select{cursor:pointer}button{display:inline-flex;align-items:center;justify-content:center;gap:var(--e2);font-weight:600;transition:background .16s,border-color .16s,transform .16s}
button:hover{background:#263244;border-color:#46556B}button:active{transform:scale(.98)}button:disabled{opacity:.5;cursor:default;transform:none}
button[aria-pressed=true]{color:var(--acc);border-color:#FFCE7059;background:#FFCE7017}
:focus-visible{outline:2px solid var(--acc);outline-offset:2px}
.pri{background:linear-gradient(110deg,#FFE099,#FFBB4B);color:var(--osc);border-color:transparent}.pri:hover{background:var(--acc);border-color:transparent}
.fant{background:#0D131FD9;border-color:#FFFFFF35}
.llano,.lnk{background:none;border-color:transparent}.lnk{color:var(--acc);min-height:28px;padding:0 6px;font-size:13px}.oro{color:var(--acc)}
.sw::before{content:'';width:30px;height:16px;border-radius:9px;background:radial-gradient(circle at 8px 50%,var(--ink) 5.5px,transparent 6.5px) #3A4659}.sw[aria-checked=true]::before{background:radial-gradient(circle at 22px 50%,var(--osc) 5.5px,transparent 6.5px) var(--al)}
select{padding-right:30px;appearance:none;background:#191F2A url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 12 8' fill='none' stroke='%239CAABC' stroke-width='1.8'%3E%3Cpath d='m1 1.5 5 5 5-5'/%3E%3C/svg%3E") no-repeat right 11px center/10px;max-width:100%;text-overflow:ellipsis}
input::placeholder{color:#8793A5}input[type=search]::-webkit-search-cancel-button{display:none}
input[type=range],input[type=checkbox]{accent-color:var(--acc)}input[type=range]{padding:0;min-height:28px;border:0;background:none;flex:1;min-width:120px}input[type=checkbox]{width:18px;height:18px;min-height:0;margin:2px 0 0;flex:none}
kbd{font:11px Consolas,monospace;color:var(--mut);border:1px solid var(--line);border-radius:4px;padding:1px 5px;white-space:nowrap}
.ctl,.fila{display:flex;align-items:center;gap:var(--e2)}.ctl{flex-wrap:wrap}.fila{gap:var(--e3)}.aire{flex:1}
.seg{display:inline-flex;border:1px solid var(--line);border-radius:var(--r1);background:var(--hondo);padding:3px;gap:3px}.seg button{min-height:32px;border-color:transparent;background:none;color:var(--mut)}.seg button[aria-pressed=true]{background:#FFCE7017;color:var(--acc)}
.chip{font-size:12px;padding:3px 9px;border:1px solid #FFFFFF26;border-radius:5px;color:var(--mut);white-space:nowrap}.chip.on{color:var(--al);border-color:#62E4C055}
.panel{border:1px solid var(--line);border-radius:var(--r2);background:linear-gradient(140deg,#151B26,#10151D);padding:var(--e4) 20px;min-width:0}.panel:empty{display:none}
.tit{display:flex;align-items:center;gap:var(--e3);justify-content:space-between;margin-bottom:var(--e1)}.tit>span{display:inline-flex;align-items:center;gap:4px;font-size:13px;font-weight:600}.tit .ic{width:14px;height:14px}
.dos,.trio{display:grid;gap:var(--e4);grid-template-columns:repeat(2,minmax(0,1fr));align-items:start}.trio{grid-template-columns:repeat(3,minmax(0,1fr));align-items:stretch}.dos:empty{display:none}.dos>:only-child{grid-column:1/-1}.col{display:grid;gap:var(--e4);min-width:0}
.vacia{display:grid;justify-items:start;gap:var(--e3);padding:var(--e3) 0}.vacia p{color:var(--mut)}
.bar{height:5px;border-radius:3px;background:#2B3442;overflow:hidden}.bar i{display:block;height:100%;background:var(--b,var(--al));border-radius:3px}
.tb{width:100%;border-collapse:collapse;font-size:13px;margin:var(--e2) 0}.tb th,.tb td{text-align:left;padding:7px 8px 7px 0;border-bottom:1px solid #FFFFFF0E;font-weight:500}.tb thead th{color:var(--mut);font-size:12px}.tb td:last-child,.tb thead th:last-child{text-align:right;padding-right:0}.tb .yo{outline:0;background:#FFCE700D}.tb .yo th{color:var(--acc)}
.fil{width:100%;justify-content:flex-start;border:0;border-bottom:1px solid #FFFFFF0E;border-radius:0;background:none;padding:7px 0;gap:var(--e3);text-align:left;min-height:52px}.fil:last-of-type{border-bottom:0}.fil:hover{background:#FFFFFF08;border-color:#FFFFFF0E}.fil img{width:64px;height:34px;object-fit:cover;border-radius:5px;flex:none}.fil span{flex:1;min-width:0}.fil small{display:block;font-weight:400}.fil>b{white-space:nowrap}
.cifras{display:flex;align-items:baseline;gap:var(--e2);margin:var(--e1) 0;color:var(--mut)}.cifras strong{font-size:34px;line-height:1;letter-spacing:-1.5px;color:var(--ink)}.cifras b{color:var(--ink)}

/* Marco: menú, cabecera y pie */
#nav{display:flex;flex-direction:column;padding:0 14px var(--e4);background:var(--hondo);border-right:1px solid var(--line);overflow-y:auto;height:100vh;gap:3px}
.marca{display:flex;align-items:center;gap:10px;height:68px;margin:0 8px var(--e2);font:700 22px Arial,sans-serif;letter-spacing:-1px;flex:none}.marca svg{width:30px;color:var(--acc);flex:none}
#nav .rot{font-size:11px;font-weight:700;letter-spacing:1.4px;text-transform:uppercase;color:var(--mut);margin:6px 12px}#nav hr{border:0;border-top:1px solid var(--line);margin:var(--e3) 6px;width:auto;flex:none}
#nav button{justify-content:flex-start;gap:14px;min-height:46px;color:var(--mut);background:none;border-color:transparent;font-weight:500;flex:none}#nav button:hover{background:#FFFFFF0A;color:var(--ink)}
#nav button[aria-current]{color:var(--acc);background:linear-gradient(100deg,#FFBD4921,#FFBD4908);border-color:#FFCB6638;box-shadow:inset 3px 0 var(--acc)}
#app{display:grid;grid-template-rows:auto auto minmax(0,1fr) auto;height:100vh;min-width:0}
#app>header{grid-row:1}#muda{grid-row:2}main{grid-row:3}#pie{grid-row:4}
#app>header{display:flex;align-items:center;gap:var(--e2);height:62px;padding:0 var(--pad);min-width:0}:root{--pad:clamp(16px,2.4vw,48px)}
#st{font-size:12px;color:var(--mut);overflow:hidden;text-overflow:ellipsis;white-space:nowrap;margin-left:var(--e2);min-width:0}#st.listo{visibility:hidden}
#buscar kbd{margin-left:2px}#buscar,.solo-ico{color:var(--mut)}#buscar,#cel{flex:none;white-space:nowrap}.solo-ico{width:40px;padding:0;flex:none}.solo-ico span:empty{display:none}
.pill{border-color:transparent;background:none;color:var(--mut);font-size:13px;max-width:min(46vw,520px);overflow:hidden;display:block;text-overflow:ellipsis;white-space:nowrap}.pill::before{content:'';display:inline-block;width:7px;height:7px;border-radius:50%;background:var(--neu);margin-right:8px}.pill.on{color:var(--al)}.pill.on::before{background:var(--al);box-shadow:0 0 10px var(--al)}
#voz[aria-checked=true]{color:var(--al)}
#muda{margin:0 var(--pad) var(--e2);border-color:var(--acc);color:var(--acc);background:#FFCE7014}
main{overflow-y:auto;overflow-x:hidden;padding:2px var(--pad) var(--e5);scrollbar-color:#3A4659 transparent;scrollbar-width:thin}
main>div:not([hidden]){display:grid;gap:var(--e4);grid-template-columns:minmax(0,1fr);max-width:1680px;margin:0 auto}
#pie{border-top:1px solid var(--line);padding:5px var(--pad);font-size:12px;color:var(--mut);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-height:28px}

/* Plan */
.tiraA{display:flex;align-items:center;gap:var(--e3);padding:var(--e2) var(--e2) var(--e2) var(--e4);border:1px solid var(--line);border-radius:var(--r2);background:var(--pan)}.tiraA .pt{background:var(--t)}.tiraA span{color:var(--mut)}
.banner{position:relative;isolation:isolate;overflow:hidden;border:1px solid var(--line);border-radius:var(--r2);background:#0C1119;min-height:clamp(320px,46vh,520px);display:flex;align-items:center;padding:var(--e5) clamp(24px,3vw,48px)}
.escs{position:absolute;inset:0;z-index:-3}.escs .esc{position:absolute;inset:-8px;width:calc(100% + 16px);height:calc(100% + 16px);object-fit:cover;object-position:center 40%;translate:var(--mx,0) var(--my,0);transition:translate .6s ease-out}.escs .cov{object-position:right 30%}
.banner::before{content:'';position:absolute;inset:0;z-index:-2;background:linear-gradient(90deg,#080C14 0%,#080E18E8 20%,#0A0D1580 48%,transparent 72%),linear-gradient(0deg,#050A13BB,transparent 30%)}
.brs{position:absolute;inset:0;z-index:-1;pointer-events:none}.brs i{position:absolute;width:3px;height:3px;border-radius:50%;background:#FFD689;box-shadow:0 0 6px #FF9A2B;opacity:0;animation:sube 6s linear infinite}
@keyframes sube{0%{opacity:0;transform:translateY(40px)}40%{opacity:.8}100%{opacity:0;transform:translate(40px,-140px)}}
.btx{display:grid;gap:var(--e3);max-width:min(560px,56%);justify-items:start}.btx>small{color:var(--acc);font-weight:700;letter-spacing:1.2px;text-transform:uppercase;display:flex;align-items:center;gap:10px}.btx>small::before{content:'';width:28px;height:2px;background:currentColor}
.btx .nom{font-size:clamp(40px,5.2vw,92px);font-family:'Arial Black','Segoe UI',Arial,sans-serif}.btx p{color:#D1DBE6}.btx .cifra{font-size:13px;color:var(--mut)}.btx select{background-color:#0D131FD9;border-color:#FFFFFF30}
.cambia{position:absolute;right:20px;bottom:16px;display:flex;align-items:center;gap:var(--e2)}.cambia button{width:44px;padding:0}.cambia span{margin-right:6px;color:var(--mut)}.cambia b{color:var(--ink)}
.trio .panel{display:flex;flex-direction:column}

/* Gráfica */
.gr{position:relative;margin:var(--e2) 0 0;border-radius:6px}.gr svg{width:100%;display:block;overflow:visible}.gr polyline{fill:none;stroke:var(--al);stroke-width:2;vector-effect:non-scaling-stroke;stroke-linejoin:round}.gr line{stroke:#56647A;stroke-dasharray:3 4;vector-effect:non-scaling-stroke}.gr .gar{fill:#62E4C01C}
.g50{position:absolute;right:0;transform:translateY(-100%);font:11px 'Segoe UI',Arial,sans-serif;color:var(--mut)}.gp{position:absolute;width:10px;height:10px;margin:-5px;border-radius:50%;background:var(--al);box-shadow:0 0 0 2px var(--pan);pointer-events:none}
.tip{position:absolute;transform:translate(-50%,calc(-100% - 12px));background:#05080D;border:1px solid #394252;border-radius:6px;padding:5px 9px;font-size:12px;white-space:nowrap;pointer-events:none;z-index:3}.tip.bajo{transform:translate(-50%,14px)}
.gpie{display:flex;justify-content:space-between;font-size:12px;color:var(--mut);margin:var(--e1) 0}
.tabla{margin-top:var(--e2);font-size:13px}.tabla>div{max-height:260px;overflow:auto}summary{cursor:pointer;color:var(--mut);padding:6px 0}

/* Draft */
main>#vDraft:not([hidden]){display:flex;flex-direction:column;gap:10px;height:100%}body[data-v=draft] main{padding-bottom:var(--e3)}
.equipos{padding:var(--e3) var(--e4)}.teams{display:grid;grid-template-columns:minmax(0,1fr) 168px minmax(0,1fr);gap:var(--e5);align-items:center}
.team h2{font-size:13px;color:var(--c);display:flex;justify-content:space-between;margin-bottom:6px}.team h2 small{letter-spacing:.5px}
.slots{display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:7px}
.slot{position:relative;overflow:hidden;padding:0;height:clamp(64px,10.5vh,104px);border-radius:8px;background:var(--hondo)}.slot.vacio,.slot.tu{border:1px dashed #415166;color:var(--mut);font-size:12px}.slot.tu{border-color:var(--acc);color:var(--acc)}
.slot img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover}.slot span{position:absolute;inset:auto 0 0;padding:16px 6px 5px;background:linear-gradient(transparent,#070B12F2 55%);font-size:12px;line-height:1.1;text-align:left}
.slot .de{position:absolute;top:4px;left:4px;font:600 10px/1 'Segoe UI',Arial,sans-serif;color:var(--al);background:#070B12E0;padding:3px 5px;border-radius:4px;max-width:calc(100% - 8px);overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.slot .de.m{color:var(--mut)}.slot.own{border-color:var(--acc);box-shadow:0 0 0 1px var(--acc)}.slot.own .de{color:var(--acc)}
.slot.nuevo{animation:luz .9s ease-out}@keyframes luz{0%{box-shadow:0 0 0 2px var(--c),0 0 26px var(--c);filter:brightness(1.7)}100%{box-shadow:0 0 0 0 transparent;filter:none}}
.medio{text-align:center}.est{display:flex;justify-content:space-between;align-items:baseline}.est b{font-size:28px;letter-spacing:-1px;color:var(--al)}.est span{font-size:18px;color:var(--en)}.prob{height:6px;border-radius:3px;background:var(--en);overflow:hidden;margin:6px 0}.prob i{display:block;height:100%;width:50%;background:var(--al);box-shadow:2px 0 0 var(--pan);transition:width .2s}
#pnote,#pfase{font-size:12px;color:var(--mut);line-height:1.3}#pnote{color:var(--ink)}
.dbar{margin-top:10px;justify-content:space-between;flex-wrap:wrap}.dbar button,.dbar select{min-height:34px}.bans{display:flex;align-items:center;gap:6px;flex-wrap:wrap;min-width:0}.bans>span{font-size:12px;color:var(--mut);margin-right:4px}.bans em{font-style:normal;color:var(--mut);font-size:13px}.bans button{padding:0 8px 0 4px;min-height:30px;font-size:12px;gap:6px}.bans img{width:22px;height:22px;border-radius:4px;object-fit:cover;filter:grayscale(.7)}.bans .ic{width:11px;height:11px;color:var(--mut)}
.dbusca{display:flex;align-items:center;gap:var(--e2);flex-wrap:wrap}.dbusca .caja{position:relative;flex:1;min-width:200px}.caja .campo{width:100%;padding-left:34px}.barra{position:absolute;left:10px;top:11px}.teclas{font-size:12px;color:var(--mut)}#dE{flex-basis:100%;color:var(--en);font-size:13px}#dE:empty{display:none}
#dR{position:absolute;inset:calc(100% + 4px) 0 auto;z-index:6;background:#111721;border:1px solid #394252;border-radius:10px;padding:5px;box-shadow:0 14px 40px #000A;max-height:min(400px,50vh);overflow:auto}#dR>div{display:flex;align-items:center;gap:var(--e3);padding:5px 8px;border-radius:6px;cursor:pointer;min-height:42px}#dR>div:hover{background:#FFFFFF0A}#dR>div[aria-selected=true]{background:#FFCE7017;box-shadow:inset 2px 0 var(--acc)}#dR [aria-disabled]{opacity:.6}#dR img{width:56px;height:30px;object-fit:cover;border-radius:4px}#dR small{margin-left:auto}#dR p{padding:8px}
.filtros{flex-wrap:wrap;gap:var(--e2)}.filtros h2{margin-right:var(--e2)}.filtros select,.filtros button{min-height:36px}.filtros .seg button{min-height:30px}
#sugC{display:grid;grid-template-columns:minmax(300px,.8fr) minmax(0,1.35fr);grid-template-rows:minmax(0,1fr);gap:var(--e4);flex:1 1 0;min-height:260px}
.lista{display:flex;flex-direction:column;padding:var(--e2);overflow:hidden;min-height:0}#sug{list-style:none;margin:0;padding:0;overflow-y:auto;flex:1 1 0;min-height:180px;scrollbar-width:thin;scrollbar-color:#3A4659 transparent}
#sug li{display:flex;align-items:center;gap:var(--e3);padding:6px 10px 6px 8px;border-radius:8px;cursor:pointer;transition:background .12s;min-height:56px}#sug li:hover{background:#FFFFFF0A}#sug li[aria-current]{background:#FFCE7014;box-shadow:inset 3px 0 var(--acc)}#sug li.nada{display:block;cursor:default;color:var(--mut)}#sug img{width:80px;height:42px;object-fit:cover;border-radius:6px;flex:none}#sug li>div{flex:1;min-width:0}#sug small{display:block}.sc{font-weight:700;font-size:16px;color:var(--al)}.sc.n{color:var(--en)}.estrella{color:var(--acc)}
.pieL{padding:4px 8px 0;justify-content:space-between;font-size:12px;color:var(--mut)}.pieL button{min-height:30px;font-size:13px}
.det{position:relative;isolation:isolate;padding:0;overflow:hidden;min-height:0}.det::after{content:'';position:absolute;inset:0;z-index:-1;background:linear-gradient(0deg,#0C1119 6%,#0C1119D9 46%,#0C111940 100%)}.det .cara{position:absolute;inset:0;z-index:-2}.det .cara img{width:100%;height:100%;object-fit:cover;object-position:center 25%}
.det{display:flex;flex-direction:column;overflow-y:auto;scrollbar-width:thin;scrollbar-color:#3A4659 transparent}.dtop{padding:clamp(24px,7vh,110px) 20px 0;margin-top:auto}.dcab{display:flex;align-items:end;gap:var(--e4);justify-content:space-between}.dcab h3{margin:0;font-size:clamp(24px,2.6vw,42px);font-style:italic;font-weight:900;text-transform:uppercase;letter-spacing:-.04em;line-height:1}.dcab span{font-size:13px;color:#D1DBE6}.pts{text-align:right}.pts b{font-size:28px;color:var(--al);display:block;line-height:1}.pts b.x{color:var(--en)}
#porque{border-left:2px solid var(--acc);padding-left:var(--e3);margin:var(--e3) 0}.dcu{padding:0 20px var(--e4)}.acc{display:flex;flex-wrap:wrap;gap:var(--e2)}
.fx{display:grid;grid-template-columns:auto minmax(80px,1fr) auto;gap:6px var(--e3);align-items:center;font-size:13px;margin:var(--e1) 0 var(--e3)}.div{position:relative;height:6px;border-radius:3px;background:#2B3442}.div::after{content:'';position:absolute;left:50%;top:-3px;bottom:-3px;width:1px;background:#56647A}.div i{position:absolute;height:100%;border-radius:3px;background:var(--b)}
.cx{display:grid;grid-template-columns:repeat(auto-fit,minmax(170px,1fr));gap:var(--e4)}.mini{width:100%;justify-content:flex-start;padding:3px 6px 3px 0;min-height:36px;background:none;border-color:transparent;gap:var(--e2);font-weight:500;font-size:13px}.mini img{width:44px;height:25px;object-fit:cover;border-radius:4px}.mini span{flex:1;text-align:left;min-width:0}
.its{display:grid;grid-template-columns:repeat(auto-fill,minmax(230px,1fr));gap:var(--e2) var(--e4);margin:var(--e2) 0}.its.una{grid-template-columns:minmax(0,1fr)}.it{display:flex;gap:var(--e3);align-items:flex-start;padding:var(--e2);border:1px solid #FFFFFF0E;border-radius:8px;background:#FFFFFF05;text-align:left;justify-content:flex-start;min-width:0;font-weight:400}.una .it{border:0;background:none;padding:4px 0}.it img{width:48px;height:35px;object-fit:cover;border-radius:5px;flex:none}button.it img{width:84px;height:46px}.it>div,.it>span{min-width:0;flex:1}.it small{display:block;line-height:1.35}.it em{font-style:normal}.it .bar{margin-top:5px}.it.have{opacity:.55}
#bans:empty,#sugVs:empty{display:none}#bans .its{grid-template-columns:repeat(auto-fit,minmax(210px,1fr))}#bans .it{align-items:center}body.baneo #sugC,body.baneo #roles,body.baneo #posc,body.baneo #sugT{display:none}#sugVs{flex:1}

/* Partida */
.pcab{display:flex;align-items:center;gap:var(--e3);flex-wrap:wrap}.reloj{font-size:30px;letter-spacing:-1px;line-height:1}#avT{font-size:13px;color:var(--mut)}body.viejo .reloj{color:var(--acc)}
.jg{display:grid;grid-template-columns:minmax(0,1.5fr) minmax(0,1fr);gap:var(--e4);align-items:start}.jb{display:grid;gap:var(--e4);min-width:0}
.heroe{display:flex;align-items:center;gap:var(--e4)}.heroe>img{width:150px;height:78px;object-fit:cover;border-radius:8px;flex:none}.heroe>div:nth-of-type(1){flex:1;min-width:0;display:grid;gap:5px;justify-items:start}.heroe .nom{font-size:26px}.heroe span{display:flex;align-items:center;gap:6px;font-size:13px;font-weight:600}.heroe .falta{color:var(--acc)}.heroe .sb{width:18px;height:18px}.dato{text-align:right}.dato b{font-size:26px;color:var(--acc);display:block;line-height:1.1}
.sig{display:flex;gap:var(--e3);align-items:center}.sig>img{width:52px;height:40px;object-fit:cover;border-radius:6px;flex:none}.sig.grande>img{width:78px;height:57px}.sig>div{min-width:0}.sig small{display:block}.sig b{font-size:16px}.grande b{font-size:20px}
.oro3{display:flex;height:7px;border-radius:4px;overflow:hidden;background:#2B3442;gap:2px;margin:var(--e3) 0 6px}.oro3 i{background:var(--neu)}.oro3 i+i{background:var(--acc)}.ley{display:flex;gap:var(--e4);font-size:12px;color:var(--mut);flex-wrap:wrap}.ley span::before{content:'';display:inline-block;width:8px;height:8px;border-radius:2px;background:var(--c);margin-right:5px}
#avG{display:flex;align-items:center;gap:var(--e4);margin:var(--e1) 0 var(--e2)}#avG strong{font-size:30px;letter-spacing:-1px;line-height:1}#avG.urge strong{color:var(--acc)}.junta{display:flex;flex-wrap:wrap;gap:4px 14px}.junta span{display:flex;align-items:center;gap:6px;font-weight:600}
.nx>div:not(.nxf){display:flex;align-items:center;gap:var(--e3);padding:6px 0;border-top:1px solid #FFFFFF0E}.nx>div>span{flex:1}.nx .y b{color:var(--acc)}.nxf{display:flex;align-items:center;gap:var(--e3);border-top:1px solid var(--line);padding-top:var(--e3);margin-top:var(--e1)}.nxf>div{flex:1;display:grid;font-size:13px}.nxf button{min-height:34px}.nxf .sb{width:28px;height:28px}
.aviso{border-color:#FFCE7059}.urge.panel{border-color:var(--acc)}
.rt{display:grid;grid-template-columns:repeat(auto-fill,minmax(210px,1fr));gap:var(--e2)}.rt>div{display:flex;gap:var(--e3);align-items:center;padding:var(--e2);border-radius:8px;border:1px solid #FFFFFF0E}.rt img{width:52px;height:38px;border-radius:5px;object-fit:cover;flex:none}.rt p{font-size:12px;color:var(--mut);line-height:1.35}.rt b{display:block;color:var(--ink);font-size:14px}.rt .ya{opacity:.6}.rt .sig{border-color:#FFCE7059;background:#FFCE700D}.rt+.note,.its+.note,.cx+.note,.tls+.note{margin-top:var(--e3)}#vItems h2,.jb h2{margin-bottom:var(--e2)}
.hb{display:flex;flex-wrap:wrap;gap:5px}.hb span{display:grid;justify-items:center;gap:2px;font-size:11px;color:var(--mut);padding:3px;border-radius:6px;border:1px solid transparent}.hb img,.hb i{width:34px;height:34px;border-radius:5px;display:grid;place-items:center;background:#2B3442;font-style:normal;font-weight:700}.hb .hecho{opacity:.4}.hb .toca{border-color:var(--acc);color:var(--acc);background:#FFCE7017}
.tls{display:grid;gap:4px;margin-top:var(--e3);font-size:13px}.tls>div{display:grid;grid-template-columns:28px minmax(0,1fr) 42px minmax(0,1fr) 42px;gap:var(--e2);align-items:center;padding:4px 0;border-top:1px solid #FFFFFF0E}.tls strong{color:var(--acc)}.tls .no{color:var(--mut)}
.espera{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:var(--e4);margin-top:var(--e4)}.espera>div{display:flex;align-items:center;gap:var(--e3);padding:var(--e3);border:1px solid #FFFFFF0E;border-radius:8px}.espera span{flex:1;min-width:0}.espera small{display:block}.espera button{min-height:34px}
.sin .jg,.sin .jb:last-child{display:block}.sin .jb:first-child,.sin .jb:last-child>:not(#avEsp){display:none}.sin #avT:empty{display:none}
.tira{position:relative;margin-top:var(--e2)}.tira .fl{display:grid;grid-template-columns:130px minmax(0,1fr);gap:var(--e3);align-items:center;min-height:27px;font-size:13px}.fl>div{position:relative;height:24px;margin-right:12px}.fl>span{overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.fl.tit{display:flex;margin:6px 0 0}.fl.tit h3{margin:0}.fl .co{position:absolute;top:9px;height:6px;border-radius:3px;background:#FFCE7066}.fl .co i{position:absolute;top:-3px;width:12px;height:12px;margin-left:-6px;border-radius:50%;background:var(--acc)}.fl em{position:absolute;top:2px;font-style:normal;font-size:12px;color:var(--mut);white-space:nowrap}.fl em.izq{transform:translateX(-100%)}.fl.min b{position:absolute;transform:translateX(-50%);color:var(--mut);font-weight:500}.fl .sb{width:20px;height:20px;margin-left:-10px}.noches{position:absolute;inset:0 12px 0 142px;pointer-events:none}.noches i{position:absolute;top:24px;bottom:0;width:16.66%;background:#8F9EE80A}

/* Progreso */
.sub:not([hidden]){display:grid;gap:var(--e4);grid-template-columns:minmax(0,1fr)}.p21{display:grid;grid-template-columns:minmax(0,1.9fr) minmax(250px,1fr);gap:var(--e4)}
.aro{position:relative;width:150px;margin:var(--e3) auto}.aro circle{fill:none;stroke:#313847;stroke-width:9}.aro .v{stroke:var(--acc);transform:rotate(-90deg);transform-origin:center}.aro strong{position:absolute;inset:0;display:grid;place-items:center;font-size:30px;letter-spacing:-1px}.vic{display:flex;flex-direction:column}.vic .aro{margin:auto}.vic .fila{font-weight:600;font-size:13px}.vic .note{margin-top:var(--e2)}
.rank{border-left:2px solid var(--acc);padding-left:var(--e4);display:grid;gap:var(--e1)}.rank small{color:var(--acc);font-weight:700}
.hz{list-style:none;padding:0;margin:var(--e2) 0;display:grid;gap:var(--e2)}.hz li{border-left:2px solid var(--b);padding-left:var(--e3)}.hz small{display:block}.nums{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:var(--e4);margin:var(--e3) 0}.nums b{font-size:24px;display:block;letter-spacing:-.5px}
main #vHist .p12:not([hidden]){grid-template-columns:minmax(330px,1fr) minmax(0,1.3fr);align-items:start}#notaBox{position:sticky;top:0;display:grid;grid-template-columns:minmax(0,1fr);gap:var(--e3)}.eqs>div{min-width:0}#notaBox .cifras strong{font-size:48px}
.ncab{display:flex;gap:var(--e4);align-items:center}.ncab img{width:128px;height:66px;object-fit:cover;border-radius:8px}.ncab .nom{font-size:24px}.ncab div{display:grid;gap:3px}
.mt{display:grid;grid-template-columns:auto minmax(70px,1fr) auto;gap:8px var(--e3);align-items:center;font-size:13px}.mt em{font-style:normal;color:var(--mut)}.mt>span:nth-child(3n){text-align:right}
.eqs{display:grid;grid-template-columns:1fr 1fr;gap:var(--e4)}.eqs span{display:flex;gap:4px;border-top:2px solid var(--c);padding-top:5px;margin-top:3px}.eqs img{flex:1;min-width:0;aspect-ratio:1.5;object-fit:cover;border-radius:4px}.yo{outline:2px solid var(--acc);outline-offset:-2px}
#lista{display:grid;gap:3px;margin-top:var(--e2)}.g{display:grid;grid-template-columns:72px minmax(0,1fr) auto;gap:4px var(--e3);align-items:center;padding:var(--e2);border-radius:8px;cursor:pointer;border:1px solid transparent}.g:hover{background:#FFFFFF08}.g[aria-current]{background:#FFCE700F;border-color:#FFCE7040}.g>img{width:72px;height:40px;object-fit:cover;border-radius:5px;grid-row:span 2}.g .l{display:flex;flex-wrap:wrap;gap:2px 10px;font-size:12px;color:var(--mut);align-items:center}.g .l b{font-size:13px}.g .l:last-child{grid-column:3;grid-row:1/span 2}.g .l button{min-height:30px;font-size:12px;padding:0 9px}.g .r{display:flex;gap:10px;grid-column:2}.g .r span{display:flex;gap:2px;border-bottom:2px solid var(--c)}.g .r img{width:25px;height:16px;object-fit:cover;border-radius:2px}.g .r~.r{display:none}

/* Héroes */
main>#vItems:not([hidden]){display:block}#gal:not([hidden]),#ficha:not([hidden]),#iBody{display:grid;gap:var(--e4);grid-template-columns:minmax(0,1fr)}
.gtop{display:flex;flex-wrap:wrap;gap:var(--e2);position:sticky;top:-2px;z-index:4;background:#0B0F16F2;padding:2px 0 var(--e2)}.gtop .campo{flex:1 1 240px}#iQuick:empty{display:none}#iQuick button{min-height:30px;font-size:13px}#gal{gap:var(--e2)!important}
.reja{display:grid;grid-template-columns:repeat(auto-fill,minmax(168px,1fr));gap:var(--e3)}.tn{display:flex;align-items:baseline;gap:10px;font-size:13px;color:var(--mut);margin:var(--e4) 0 var(--e2)!important;font-weight:500}.tn b{font-size:20px;color:var(--acc);font-style:italic}#tiers>.tn:first-child{margin-top:0!important}#tiers>.note{margin-top:var(--e4)}
.tarj{position:relative;aspect-ratio:2}.ab{position:absolute;inset:0;width:100%;height:100%;padding:0;overflow:hidden;border-radius:9px;background:var(--hondo)}.ab img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;transition:transform .24s}.ab:hover img{transform:scale(1.06)}.ab:hover{border-color:var(--acc)}.ab span{position:absolute;inset:auto 0 0;padding:24px 10px 7px;text-align:left;font-size:13px;line-height:1.15;background:linear-gradient(transparent,#070B12F5 62%);padding-right:72px}.ab small{position:absolute;right:9px;bottom:7px;font-weight:600;color:var(--ink)}.ab small b{color:var(--acc)}
.str{position:absolute;right:4px;top:4px;width:34px;min-height:34px;padding:0;background:#070B12B8;border-color:transparent;font-size:17px;color:#D5DDE8}.str[aria-pressed=true]{color:var(--acc);background:#070B12D9}
.fcab{display:flex}.iH,#iHead{position:relative;isolation:isolate;border:1px solid var(--line);border-radius:var(--r2);overflow:hidden;min-height:clamp(210px,32vh,330px);display:flex;align-items:flex-end;padding:var(--e5)}#iHead>img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover;object-position:center 25%;z-index:-2}#iHead::after{content:'';position:absolute;inset:0;z-index:-1;background:linear-gradient(0deg,#090E17F2,#090E1799 45%,transparent 90%)}.ht{display:grid;gap:10px}#vItems #iHead .nom{font-size:clamp(34px,4vw,64px);margin:0}#iHead .chip{background:#0A0D13CC;color:var(--ink)}#iVs:empty{display:none}

/* Conexión y Ajustes */
.senal{display:flex;align-items:center;gap:var(--e4);flex-wrap:wrap}.senal h2{display:flex;align-items:center;gap:10px;font-size:22px}.senal h2 .pt{width:10px;height:10px}.senal h2.ok{color:var(--al)}.senal h2.ojo{color:var(--acc)}.senal h2.mal{color:var(--en)}
#vEstado .dos{grid-template-columns:minmax(0,1.3fr) minmax(0,1fr)}#vEstado .col .panel{display:grid;gap:var(--e3);justify-items:start}#gsiHelp>*{width:100%}
#esL{list-style:none;margin:0;padding:0}#esL li{display:grid;grid-template-columns:minmax(0,1fr) auto;gap:4px var(--e4);align-items:center;padding:10px 0;border-bottom:1px solid #FFFFFF0E}#esL li:last-child{border:0}#esL small{display:block}.es{display:inline-flex;align-items:center;gap:8px;font-weight:600;font-size:13px;justify-self:end;text-align:right}.es.ok{color:var(--al)}.es.ojo{color:var(--acc)}.es.mal{color:var(--en)}#esL button{grid-column:2;justify-self:end;min-height:32px;font-size:13px}
.atajos{display:grid;grid-template-columns:auto minmax(0,1fr);gap:7px var(--e3);margin:0;font-size:13px;color:var(--mut)}.atajos dd{margin:0}
.aj{display:grid;grid-template-columns:180px minmax(0,1fr);gap:var(--e5);align-items:start}.ajn{position:sticky;top:0;display:grid;gap:3px}.ajn button{justify-content:flex-start;background:none;border-color:transparent;color:var(--mut)}.ajn button[aria-current]{color:var(--acc);background:#FFCE7012}.ajc{display:grid;gap:var(--e4);max-width:940px}
.vol{display:flex;align-items:center;gap:var(--e3);margin-top:var(--e3);flex-wrap:wrap}.vol input[type=range]{max-width:280px}.vol output{min-width:42px}#ajVoz .note,#ajOv .note{margin-top:var(--e2)}
.tres{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:var(--e2)}.tres button{flex-direction:column;align-items:flex-start;justify-content:flex-start;text-align:left;padding:var(--e3);gap:3px}.tres small{font-weight:400}
.op{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:2px var(--e5)}.op.una{grid-template-columns:minmax(0,1fr)}.op label{display:flex;gap:var(--e3);padding:9px 0;border-bottom:1px solid #FFFFFF0E;cursor:pointer}.op small{display:block}#avO h4{margin-top:var(--e4)}#ajOv .op{margin-top:var(--e3)}
.ovfila{display:grid;grid-template-columns:minmax(230px,290px) minmax(0,1fr);gap:var(--e5);margin-top:var(--e4);align-items:start}.ovfila .atajos{margin-top:var(--e4)}#ovPrev{padding:var(--e4);border-radius:10px;background:linear-gradient(135deg,#31442E,#5A5B37 55%,#26394A)}.hud{border:1px solid var(--line);border-radius:4px;padding:6px 10px}.hud h4{margin:3px 0}.hud div{display:flex;align-items:center;gap:9px;min-height:29px;font-size:14px}.hud span{flex:1;min-width:0;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.hud img{width:36px}
.dosc{display:grid;grid-template-columns:repeat(2,minmax(0,280px));gap:var(--e4);margin:var(--e3) 0}.dosc label{display:grid;gap:5px;font-size:13px;color:var(--mut)}.dosc input,.dosc select{color:var(--ink);width:100%}.pila{display:flex;flex-wrap:wrap;gap:6px;margin:var(--e3) 0}.pila>span:not(.note){border:1px solid var(--line);border-radius:5px;padding:3px 9px;font-size:13px}#ajIm .note{margin-top:var(--e2)}

/* Diálogos, menú y avisos */
dialog{color:inherit;background:#111721;border:1px solid #394252;border-radius:16px;width:min(980px,94vw);max-height:88vh;padding:20px}dialog[open]{display:flex;flex-direction:column;gap:var(--e3)}dialog::backdrop{background:#03060BBD}
.dpc{display:flex;justify-content:space-between;align-items:center;gap:var(--e4)}dialog .campo{flex:1;min-width:200px}.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(112px,1fr));gap:var(--e2);overflow:auto;padding:3px;height:60vh;align-content:start;scrollbar-width:thin;scrollbar-color:#3A4659 transparent}
.h{position:relative;padding:0;aspect-ratio:1.75;overflow:hidden;background:var(--hondo)}.h img{position:absolute;inset:0;width:100%;height:100%;object-fit:cover}.h span{position:absolute;inset:auto 0 0;padding:16px 6px 5px;background:linear-gradient(transparent,#070B12F2 60%);font-size:12px;line-height:1.1;text-align:left}.h:disabled{opacity:.3}.h.aqui,.h[aria-pressed=true]{border-color:var(--acc);box-shadow:0 0 0 1px var(--acc)}.h[aria-pressed=true]::after{content:'★';position:absolute;right:6px;top:2px;color:var(--acc);text-shadow:0 1px 4px #000}
#menu{position:fixed;z-index:40;background:#111721;border:1px solid #394252;border-radius:10px;padding:5px;box-shadow:0 14px 40px #000A;min-width:210px;display:grid}#menu b{padding:6px 10px;color:var(--mut);font-size:12px}#menu button{justify-content:flex-start;min-height:34px;background:none;border-color:transparent;font-weight:500}#menu button:hover,#menu button:focus{background:#FFFFFF10}#menu hr{border:0;border-top:1px solid var(--line);margin:4px 0;width:100%}
#tostada{position:fixed;right:24px;bottom:42px;z-index:30;display:flex;align-items:center;gap:var(--e4);padding:10px 12px 10px 18px;min-height:52px;max-width:min(520px,90vw);border:1px solid #46556B;border-radius:9px;background:#182230;box-shadow:0 10px 40px #000A}#tostada button{color:var(--acc);min-height:32px;background:none}

/* Tamaños */
@media(max-height:800px) and (min-width:801px){#app>header{height:54px}.marca{height:56px}#nav button{min-height:42px}#nav hr{margin:8px 6px}.banner{min-height:300px;padding-block:var(--e4)}.btx .nom{font-size:clamp(38px,4.6vw,72px)}.slot{height:66px}.dbusca button,.dbusca .campo{min-height:36px}.barra{top:9px}#sug li{min-height:50px;padding-block:4px}#sug img{width:70px;height:38px}}
body.compacta{--rail:78px}body.compacta #nav{padding-inline:10px}body.compacta #nav span,body.compacta #nav .rot{display:none}body.compacta #nav button{justify-content:center;padding:0}body.compacta .marca{justify-content:center;margin-inline:0}
body.compacta{--e4:12px;--e5:18px;--alto:36px}body.compacta .panel{padding:12px 16px}
@media(max-width:1180px){body{--rail:78px}#nav{padding-inline:10px}#nav span,#nav .rot{display:none}#nav button{justify-content:center;padding:0}.marca{justify-content:center;margin-inline:0}.teclas{display:none}.teams{grid-template-columns:minmax(0,1fr) 140px minmax(0,1fr);gap:var(--e4)}}
@media(min-width:801px) and (max-width:1180px){.trio{grid-template-columns:1fr 1fr}.trio>:last-child{grid-column:1/-1}.jg,#vEstado .dos{grid-template-columns:minmax(0,1fr)}}
@media(max-width:900px){body[data-v=draft] #vDraft{height:auto!important}#sugC{grid-template-columns:minmax(0,1fr);grid-template-rows:none;flex:none}#sug{flex:none;max-height:none;overflow:visible}.det{overflow:visible}.jg,.dos,#vEstado .dos,.p21,main #vHist .p12:not([hidden]),.aj{grid-template-columns:minmax(0,1fr)}#notaBox{position:static;grid-row:1}.ajn{position:static;display:flex;flex-wrap:wrap}.espera{grid-template-columns:minmax(0,1fr)}.teams{grid-template-columns:minmax(0,1fr)}.medio{order:-1}#buscar span,#buscar kbd,#st{display:none}.btx{max-width:78%}.banner::before{background:linear-gradient(90deg,#080C14F2,#080E18B0 55%,#0A0D1540),linear-gradient(0deg,#050A13BB,transparent 40%)}}
@media(max-width:800px){.trio{grid-template-columns:minmax(0,1fr)}.ovfila,.tres,.op,.nums,.dosc{grid-template-columns:minmax(0,1fr)}}
@media(max-width:600px){.fila:has(>.vens){flex-wrap:wrap}.vens{width:100%}body{--rail:0px;--pad:12px;display:block}#nav{position:fixed;inset:auto 0 0;z-index:20;flex-direction:row;height:60px;padding:4px 6px;border:0;border-top:1px solid var(--line);justify-content:space-around;overflow:hidden}#nav .marca,#nav hr,#nav .aire{display:none}#nav button{flex:1;min-width:0;min-height:50px}#nav button[aria-current]{box-shadow:inset 0 3px var(--acc)}#pieT{display:none}.tiraA{flex-wrap:wrap}.tiraA span{flex-basis:100%;order:3}#app{height:calc(100vh - 60px);height:calc(100dvh - 60px)}#pie,.solo-ico#ovb{display:none}.banner{min-height:380px;padding:var(--e4)}.btx{max-width:100%}.cambia{top:12px;bottom:auto;right:12px}.slots{gap:4px}.slot .de{display:none}.slot span{font-size:10px;padding-inline:4px}.heroe{flex-wrap:wrap}.heroe>img{width:104px;height:56px}.tira .fl{grid-template-columns:84px minmax(0,1fr);gap:6px}.noches{left:90px}.reja{grid-template-columns:repeat(2,minmax(0,1fr));gap:8px}.ab span{padding-right:10px;padding-bottom:22px}.ab small{right:auto;left:10px;bottom:5px}.tls>div{grid-template-columns:24px minmax(0,1fr) 38px}.tls .no{grid-column:2}.tls .no+.no{grid-column:3}.tls .no:nth-of-type(3){grid-column:2}#tostada{right:12px;bottom:72px}.grid{grid-template-columns:repeat(auto-fill,minmax(88px,1fr))}.g{grid-template-columns:58px minmax(0,1fr)}.g>img{width:58px;height:34px}.g .l:last-child{grid-column:2;grid-row:auto}.eqs{grid-template-columns:minmax(0,1fr)}.panel{padding:14px}}

/* Movimiento */
body.detras *,body.detras ::before{animation-play-state:paused!important}
body.quieto *,body.quieto ::before,body.quieto ::after{animation:none!important;transition:none!important}body.quieto .brs{display:none}body.quieto .esc{translate:none!important}
@media(prefers-reduced-motion:reduce){*,::before,::after{animation:none!important;transition:none!important}.brs{display:none}.escs .esc{translate:none!important}}
@media(forced-colors:active){button[aria-pressed=true],#nav button[aria-current],#sug li[aria-current]{outline:2px solid Highlight}}
__DOTA_ARCHIVO_1__
cat > "$TMP/web/js/ajustes.js" <<'__DOTA_ARCHIVO_2__'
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
__DOTA_ARCHIVO_2__
cat > "$TMP/web/js/componentes.js" <<'__DOTA_ARCHIVO_3__'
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
__DOTA_ARCHIVO_3__
cat > "$TMP/web/js/conexion.js" <<'__DOTA_ARCHIVO_4__'
// --- Conexión: qué está funcionando y qué falta. El programa de escritorio agrega lo suyo en window.PROGRAMA ---
let gsiUlt=null; // lo último que respondió el receptor; false si no responde
const HACE=t=>t<60?`hace ${Math.round(t)} s`:t<3600?`hace ${Math.round(t/60)} min`:'hace más de una hora';
function renderEstado(){
  const s=gsiUlt||{},P=window.PROGRAMA,on=!!s.connected,pk=s.picks,viv=P&&P.vivas||{},l=[],ir=(t,a)=>`<button ${a}>${t}</button>`;
  const falta=P&&!P.cfg?'Falta el archivo de conexión. Pulsa Conectar en los pasos.':P&&!P.opcion&&!on?'Falta la opción de lanzamiento: mira los pasos.':'';
  const fase=on&&GS[s.game_state],edad=typeof s.age==='number'?'Último dato '+HACE(s.age):'Todavía no ha llegado ningún dato';
  // [servicio, color, estado, detalle, acción]
  l.push(['Integración de Dota',...(gsiUlt===false?['mal','Draftor no responde','La parte que recibe los datos no contesta. Cierra y abre Draftor.',ir('Probar otra vez','data-recarga')]:on&&s.age>25?['ojo','Datos caducados',edad+'. Si Dota sigue abierto, vuelve solo.','']:on?['ok',fase?'Conectada, '+fase:'Conectada, esperando partida',edad,'']:falta?['ojo','Sin conectar',falta,'']:['','Esperando a Dota',`${edad}. Abre Dota 2 o reinícialo.`,''])]);
  l.push(['Lector de pantalla',...(P&&!P.lector?['ojo','No funciona con Wayland','Entra a tu sesión con X11 o escribe los héroes a mano.','']:P&&viv.lector===false?['mal','Se cerró','Se vuelve a abrir solo en medio minuto. Mientras tanto, escribe los héroes.',ir('Abrirlo ya','data-abrir="lector"')]:pk&&(pk.version||1)<LECTOR?['ojo','Lector viejo','Descarga lector.py otra vez.','']:pk&&pk.age<15?['ok','Leyendo la pantalla',`Última lectura ${HACE(pk.age)}`,'']:DRAFT.includes(s.game_state)?['ojo','Sin leer','Estás en selección y no llega nada. Dota debe estar visible y en ventana sin bordes.',ir('Escribir héroes','data-ir="corregir"')]:[P?'ok':'',P?'Listo':'En espera',(pk?`Última lectura ${HACE(pk.age)}. `:'')+'Solo lee durante la selección de héroes.',''])]);
  l.push(['Overlay de Windows',...(P&&!P.overlay?['','Solo existe en Windows','','']:P&&viv.overlay===false?['mal','Se cerró','Se vuelve a abrir solo en medio minuto.',ir('Abrirlo ya','data-abrir="overlay"')]:s.overlay?['ok','Listo','Se ve durante el draft y la partida.',ir('Probar','data-ovp')]:[P?'ojo':'',P?'Arrancando':'Apagado',P?'Suele tardar unos segundos.':'Abre iniciar-lector.bat en tu PC.',''])]);
  l.push(['Avisos por voz',...(muda()?['ojo','En silencio','Pulsa cualquier parte de la ventana para que pueda sonar.','']:av.on?[voces.length||!window.speechSynthesis?'ok':'ojo',voces.length?'Encendidos':'Encendidos, sin voz en español',voces.length?'Voz: '+vNombre(voz):'Cada aviso suena como un tono. Agrega una voz en Windows.',ir('Ajustar','data-ajv')]:['','Apagados','',ir('Encender','data-voz')])]);
  const hsE=(S.get('hs2')||{}).t;
  l.push(['Datos de héroes',...(H.length?[Date.now()-hsE>1728e5?'ojo':'ok',`${H.length} héroes`,hsE?`Bajados ${Date.now()-hsE<864e5?'hoy o ayer':'el '+new Date(hsE).toLocaleDateString('es',{day:'numeric',month:'long'})}${Date.now()-hsE>1728e5?'. OpenDota no respondió desde entonces':''}`:'',Date.now()-hsE>1728e5?ir('Actualizar','data-datos'):'']:['mal','Sin datos','OpenDota no respondió y no hay una copia guardada. Revisa tu internet.',ir('Probar otra vez','data-datos')])]);
  l.push(['Modelo de tu rango',...(M?['ok','Entrenado',`Con ${num(M.matches)} partidas, el ${new Date(M.trained_at).toLocaleDateString('es',{day:'numeric',month:'long'})}`,'']:['',P&&P.tarea==='entrenar'?'Entrenando…':'Todavía no está','Mientras tanto se usan los winrates de OpenDota.',''])]);
  l.push(['Tus partidas públicas',...({ok:['ok',apodo?`Cuenta de ${apodo}`:'Se ven bien','',''],sin:['ojo','Sin cuenta',P?'Pon tu cuenta en los pasos.':'Pon tu ID en Ajustes.',''],privada:['ojo','No se ven','En Dota: Ajustes, Social, activa “Expose Public Match Data”.',''],error:['ojo','OpenDota no respondió','Lo que ya estaba guardado se sigue usando.',ir('Probar otra vez','data-cta')]}[cuentaOk]||['','Revisando…','',''])]);
  pintaFoco($('esL'),l.map(([n,c,v,h,a])=>`<li><div><b>${n}</b>${h?`<small>${esc(h)}</small>`:''}</div><span class="es ${c}"><i class="pt ${c}"></i>${esc(v)}</span>${a||''}</li>`).join(''));
  const [c,t,d]=gsiUlt===false?['mal','Sin conexión','La parte que recibe los datos de Dota no responde.']:on?['ok','Dota está conectado',fase==='en partida'?'Recibiendo tu partida.':'Todo listo. Draftor cambia solo de pantalla cuando empiece el draft.']:falta?['ojo','Falta un paso',falta]:['','Esperando a Dota',P?'Ábrelo; si ya estaba abierto, ciérralo y ábrelo otra vez.':'Abre Dota 2. Si no se conecta, revisa los pasos.'];
  $('esR').className=c;pinta($('esR'),`<i class="pt ${c}"></i>${t}`);$('esD').textContent=d;
}
addEventListener('programa',()=>{if(view==='estado')renderEstado()});
$('esL').addEventListener('click',e=>{const d=(e.target.closest('button')||{dataset:{}}).dataset;
  if('recarga' in d)pollGsi();else if('datos' in d)$('refresh').click();else if('cta' in d)loadMe().then(renderEstado);
  else if(d.abrir)alProg('abrir',{pieza:d.abrir}).then(p=>{window.PROGRAMA={...window.PROGRAMA,...p};renderEstado()}).catch(()=>tostada('No se pudo abrir. Cierra Draftor y ábrelo otra vez.'))});
$('esV').addEventListener('click',()=>$('avP').click());
$('esO').addEventListener('click',async()=>{const b=$('esO'),t=b.lastElementChild;b.disabled=true;t.textContent='Comprobando…';if(window.PROGRAMA)try{const r=await fetch('app/estado?p=1',{cache:'no-store'});window.PROGRAMA={...window.PROGRAMA,...await r.json()}}catch(e){}if(!H.length)await init();if(cuentaOk!=='ok')await loadMe();await pollGsi();b.disabled=false;t.textContent='Comprobar otra vez';tostada($('esR').textContent+'. '+$('esD').textContent)});
__DOTA_ARCHIVO_4__
cat > "$TMP/web/js/draft.js" <<'__DOTA_ARCHIVO_5__'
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
__DOTA_ARCHIVO_5__
cat > "$TMP/web/js/gsi.js" <<'__DOTA_ARCHIVO_6__'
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
    if(k!=='b'&&auto[id]==='b'){drop(id);ch=true} // un ban puesto a mano manda sobre el lector
    if([...st.a,...st.e,...st.b].includes(id)||(k!=='b'&&st[k].length>=5))continue;
    st[k].push(id);auto[id]=k;ch=true;
  }
  return ch;
}
function applyState(s){
  const gs=s.game_state||'',team=s.team,drafting=DRAFT.includes(gs),copia=!!window.CELULAR; // el celular copia el draft de la ventana del PC
  let ch=false,extra='';
  // partida nueva → draft limpio, aunque la página estuviera cerrada cuando empezó
  if(drafting&&(s.match_id?s.match_id!==lastMatch:gs===SEL&&gsiLast!==SEL)){
    if(!copia){if(st.a.length+st.e.length+st.b.length)hist.push({op:'reset',st,own,auto,ign:[...ign]});clearDraft()}
    ch=true;if(view!=='draft')setView('draft');
  }
  if(drafting&&s.match_id)S.set('match',lastMatch=s.match_id);
  // la pantalla sigue a la partida; si tú cambias de pestaña, se respeta hasta el próximo momento
  const jugando=x=>x==='DOTA_GAMERULES_STATE_PRE_GAME'||x==='DOTA_GAMERULES_STATE_GAME_IN_PROGRESS';
  if(jugando(gs)&&(!jugando(gsiLast)||(!visto&&!conHash))&&view!=='avisos')setView('avisos');
  if(drafting&&!visto&&!conHash&&view==='inicio')setView('draft');
  visto=true;
  if(gs!==gsiLast){S.set('gs',gsiLast=gs);if(gs==='DOTA_GAMERULES_STATE_POST_GAME'){notaId='';setTimeout(()=>setView('historial'),3000);setTimeout(()=>importOD(true).then(ok=>{if(ok)loadHist()}),9e5)}}
  const sd=team==='radiant'?'1':team==='dire'?'-1':'';
  if(!copia&&sd&&sd!==side){side=sd;$('side').value=sd;S.set('side',sd);ch=true}
  const h=copia?null:H.find(h=>(s.hero_name&&h.name===s.hero_name)||(s.hero_id&&h.id===s.hero_id));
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
  const pk=copia?null:s.picks;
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
      extra=`${faltan>0?` · ${faltan===1?'falta 1 héroe que no reconoció':`faltan ${faltan} héroes que no reconoció`}: agrégalo`:''}${(pk.version||1)<LECTOR_NUEVO?' · hay un lector más nuevo':''}`;
    }
  }else if(drafting&&!copia)extra=' · lector apagado';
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
  const n=st.a.length+st.e.length,listos=Object.keys(IT).length&&(!own||pop[own]),buy=st.e.length&&listos?counters(own).slice(0,6):[],d={match_id:s.match_id||'',avisos:[...AV.filter(avVe).map(x=>x[0]),...['tp','rosh','alijo','vari'].filter(k=>!av.no[k]),...(conWards()?['wards']:[])],recarga:av.no.cds?[]:recargando(),pct:n?Math.round(predict()*100):null,title:'',rows:[],icos:[],item:null,voz:muda()?'toca':'',flecha:!!av.flecha,arte};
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
    if(window.CELULAR&&H.length)CELULAR.copia(s);
    gsiUlt=s;if(window.DOTA_OK!==!!s.connected){window.DOTA_OK=!!s.connected;dispatchEvent(new Event('dota'))}
    if(!s.connected){pill('Dota: sin conectar');reloj=null;if(live){live=null;renderVs()}}
    else if(H.length){if(applyState(s))wait=800;else if(reloj)wait=1000;if(!window.CELULAR)publicar(s)}
    ovOn=!!s.overlay;
  }catch(e){if(e instanceof TypeError||e===0||e instanceof SyntaxError){gsiUlt=false;pill(window.CELULAR?'Sin conexión con tu PC':'Sin conexión con el receptor')}else console.error(e)}
  if(view==='estado')renderEstado();
  if(view==='inicio'&&H.length)renderAhora();
  if(!document.hidden)gsiTimer=setTimeout(pollGsi,wait); // en segundo plano lo llama el worker
}
document.addEventListener('visibilitychange',()=>{if(!document.hidden)pollGsi()});

async function init(){
  msg('Cargando héroes…');fallo='';barraVoz();if(view==='inicio')renderBanner();
  try{
    H=(await cached('hs2',`${API}/heroStats`,864e5,slimHeroes)).sort((a,b)=>a.localized_name.localeCompare(b.localized_name));
    by={};for(const h of H)by[h.id]=h;
    for(const k of ['a','e','b'])st[k]=(st[k]||[]).filter(id=>by[id]);
    if(acc===null){try{acc=(await(await fetch('config.json',{cache:'no-cache'})).json()).account||''}catch(e){acc=''}$('acc').value=acc}
    await Promise.all([loadModel(),loadThreats()]);loadHist().then(()=>{if(H.length)render()});importOD(fresh).then(ok=>{if(ok)loadHist().then(render)});
    if(['#draft','#estado','#items','#historial','#avisos','#ajustes'].includes(location.hash))setView(location.hash.slice(1));else setView('inicio');
    msg(status());render();await loadMe();await ensure();
  }catch(e){msg('No se pudo cargar OpenDota: '+e.message+' — revisa tu conexión a internet.');fallo=e.message;render();if(view==='items')verTiers()}
}
init().then(()=>{pollGsi();});
__DOTA_ARCHIVO_6__
cat > "$TMP/web/js/heroes.js" <<'__DOTA_ARCHIVO_7__'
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
__DOTA_ARCHIVO_7__
cat > "$TMP/web/js/navegacion.js" <<'__DOTA_ARCHIVO_8__'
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
__DOTA_ARCHIVO_8__
cat > "$TMP/web/js/nucleo.js" <<'__DOTA_ARCHIVO_9__'
// Datos, modelo y cálculos. No dibuja pantallas: eso está en los demás archivos de js/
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
  if(/^\d+$/.test(q))return String(h.id)===q?100:0; // por ID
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
const arte=S.get('arte',true),TONOS=['#2F6B5C','#6E5526','#4A4580','#74404A','#2F5A80','#5C5A30'];
function ficha(n){
  n=String(n||'?').replace(/_/g,' ').trim();const p=n.split(/[\s-]+/),t=(p.length>1?p.map(w=>w[0]).join('').slice(0,3):n.slice(0,3)).toUpperCase().replace(/[<>&]/g,'');
  const c=TONOS[[...n].reduce((a,x)=>(a*31+x.charCodeAt(0))%997,7)%TONOS.length];
  return 'data:image/svg+xml,'+encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 72"><path fill="${c}" d="M0 0h128v72H0z"/><path fill="#0A0D13" opacity=".28" d="M128 0v72H76L102 0z"/><text x="64" y="50" text-anchor="middle" font-family="Arial Narrow,Arial,sans-serif" font-weight="700" font-size="40" fill="#F5F6FA">${t}</text></svg>`);
}
const pic=(r,n)=>!arte?ficha(n):r?CDN+r:'';
const picD=(r,n)=>pic('/apps/dota2/images/dota_react/'+r+'.png',n||r.split('/').pop());
$('arte').checked=arte;$('arte').addEventListener('change',e=>{S.set('arte',e.target.checked);location.reload()});
// Retratos propios (web/assets/draftor). El programa de escritorio dice cuáles trae; sin ellos, como en el servidor, se usan los
// de Dota. El lector de pantalla no pasa por aquí: compara siempre con los de Valve.
const RET=window.RETRATOS&&RETRATOS.length?new Set(RETRATOS):null,ESCENAS=new Set(window.ESCENAS_ID||[]);
const img=(h,formato)=>{
  if(!h)return '';
  if(!arte||RET&&!RET.has(h.id))return ficha(h.localized_name);
  return RET?`assets/draftor/${['avatars','covers'].includes(formato)?formato:'heroes'}/${h.id}.webp`:h.img?CDN+h.img:'';
};
const escena=h=>arte&&RET&&ESCENAS.has(h.id)?`assets/draftor/escenas/${h.id}.webp`:img(h,'covers');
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
const SIN='onerror="this.onerror=null;this.src=ficha(this.dataset.n)"'; // si falta la imagen, iniciales
const foto=(h,formato)=>`<img src="${esc(img(h,formato))}" alt="" data-n="${esc((h||{}).localized_name||'')}" ${SIN}>`;
const enCien=x=>x>=.095?`Sale en ${Math.round(x*10)} de cada 10 partidas`:'Sale en menos de 1 de cada 10';
let dVer='ban'; // antes del primer pick: mirar bans o picks
$('dSeg').addEventListener('click',e=>{const b=e.target.closest('button');if(b){dVer=b.dataset.dv;render()}});
function renderBans(){
  const box=$('bans'),libre=!st.a.length&&!st.e.length&&H.length>0,{l,n}=libre?banList():{l:[],n:0};
  $('dSeg').hidden=!libre;const ban=libre&&dVer==='ban';document.querySelectorAll('#dSeg button').forEach(b=>b.setAttribute('aria-pressed',b.dataset.dv===dVer));
  document.body.classList.toggle('baneo',ban);
  if(!ban){box.innerHTML='';return}
  box.innerHTML=l.length?`<div class="its">${l.slice(0,5).map(x=>`<button class="it" data-id="${x.h.id}">${foto(x.h)}<span><b>${esc(x.h.localized_name)}</b><small>Te quita ${dec(x.baja*100)} puntos</small><small>${enCien(x.sale)}</small>${x.r&&x.r.g>=5?`<small>Le has ganado ${x.r.w} de ${x.r.g}</small>`:''}</span></button>`).join('')}</div><div class="note">Calculado para ${pool.size?'tu pool':'los héroes que más juegas'} (${n}). Púlsalo cuando quede baneado.</div>`:`<div class="vacia">Marca al menos 3 héroes en tu pool para saber qué te conviene banear. <button data-dpool>Editar mi pool</button></div>`;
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
__DOTA_ARCHIVO_9__
cat > "$TMP/web/js/objetos.js" <<'__DOTA_ARCHIVO_10__'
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
  const pico=t=>`<img src="${esc(pic(t[1],t[0]))}" alt="${esc(t[0])}" data-i="${esc(t[0].split(' ').map(w=>w[0]).join('').slice(0,2))}" onerror="const i=document.createElement('i');i.textContent=this.dataset.i;this.replaceWith(i)">`;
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
    return `<div class="${ya?'ya':sig===x.key?'sig':''}"><img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" data-n="${esc(x.it.dname||x.key)}" ${SIN}><p><b>${esc(x.it.dname||x.key)}</b>Normal: ${cuando(x)}${ya?'<br><span class="w">Ya lo tienes</span>':g?`<br>${g.left?`Te faltan ${num(g.left)}`:'<span class="w">Te alcanza ya</span>'}`:''}</p></div>`}).join('')}</div>`;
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
  return `<div class="its">${list.map(x=>`<div class="it ${(progress(x.key)||{}).have?'have':''}"><img src="${esc(pic(x.it.img,x.it.dname||x.key))}" alt="" data-n="${esc(x.it.dname||x.key)}" ${SIN}><div><b>${esc(x.it.dname||x.key)}</b><small>${progText(x)}</small><small title="${esc(x.src.join(', '))}"><em>${esc(x.why)}.</em>${deQuien(x)}</small></div></div>`).join('')}</div>`;
}
let vsBusy=0;
function renderVs(){
  const full=st.a.length>=5,hero=view==='items'?ih:own;
  $('iVs').innerHTML='';$('sugVs').innerHTML='';$('avVs').innerHTML='';
  const box=view==='items'?$('iVs'):view==='avisos'?$('avVs'):full?$('sugVs'):null;
  if(!box||!H.length)return;
  if(view==='avisos'&&own&&!pop[own]&&!st.e.length){loadItemsMeta().then(()=>loadPop(own)).then(()=>renderAv()).catch(()=>{pop[own]={}});return}
  if(view==='items'&&(!ih||!st.e.length))return;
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
    ?`<section class="panel vs"><h2>Contra estos enemigos${who}</h2><div class="vsl">${body}</div><div class="note">Son opciones, no una lista para comprar entera: elige según quién te esté matando.</div></section>`
    :(view==='avisos'?'<h2>Qué comprar contra ellos</h2>':'')+body;
}
__DOTA_ARCHIVO_10__
cat > "$TMP/web/js/partida.js" <<'__DOTA_ARCHIVO_11__'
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
const simb=k=>SIMB[k]?`<svg class="sb" viewBox="0 0 128 128" aria-hidden="true">${SIMB[k][1]}</svg>`:/^(items|abilities)\//.test(k)?`<img class="sb" src="${esc(picD(k))}" alt="" onerror="this.onerror=null;this.src=ficha('${esc(k.split('/').pop())}')">`:'';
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
  const s=gsiUlt||{},P=window.PROGRAMA,f=(ok,n,d,b)=>`<div><i class="pt ${ok?'ok':''}"></i><span><b>${n}</b><small>${d}</small></span>${b}</div>`;
  return `<h2>Esperando tu partida</h2><p>Esta pantalla se abre sola cuando empieza.</p><div class="espera">${f(s.connected,s.connected?'Dota está conectado':'Dota no está conectado',s.connected?'Listo para empezar.':'Abre Dota 2, o revisa qué falta.',s.connected?'':'<button data-ir="estado">Revisar</button>')}${f(av.on,av.on?'Avisos por voz encendidos':'Avisos por voz apagados','Runas, objetivos y recompra, en voz alta.',av.on?'<button data-pvoz>Probar</button>':'<button class="pri" data-voz>Encender</button>')}${P&&!P.overlay?'':f(s.overlay,s.overlay?'Overlay listo':'Overlay apagado','Lo próximo, encima del juego.',s.overlay?'<button data-ovp>Ver ejemplo</button>':'')}</div>`;
}
$('avEsp').addEventListener('click',e=>{if(e.target.closest('[data-pvoz]'))$('avP').click()});
const icoH=(src,n)=>`<img src="${esc(src)}" alt="" data-n="${esc(n)}" ${SIN}>`;
function renderAv(){
  const c=hora(),tk=tocada(),h=by[own],gs=(gsiUlt||{}).connected?gsiUlt.game_state:'',pre=gs==='DOTA_GAMERULES_STATE_PRE_GAME',con=c!==null||pre&&!!h;
  $('vAvisos').classList.toggle('sin',!con);
  $('avF0').textContent=c!==null?(reloj.p?'En pausa':'En partida'):GS[gs]?GS[gs]:'Sin partida';$('avF0').className='chip'+(c!==null&&!reloj.p?' on':'');
  $('avC').textContent=c===null?'--:--':mmss(c);
  $('avOn').textContent=av.on?'Silenciar avisos':'Activar avisos';$('avOn').setAttribute('aria-pressed',av.on);
  $('avT').textContent=av.on&&!tk?'Pulsa cualquier parte de la ventana para que pueda sonar.':c===null?(av.on?'Los avisos empiezan solos con la partida.':''):av.on?($('avT').dataset.u?'Último aviso: '+$('avT').dataset.u:'Avisos activados.'):'Los avisos por voz están apagados.';
  // Tu héroe, tu oro y tu recompra
  const f=c===null?null:recFalta(),oro=reloj&&reloj.g!==null&&reloj.g!==undefined?reloj.g:live&&live.gold;
  const re=c===null?['','']:reloj.cd>0?['','Recompra en '+mmss(reloj.cd)]:f===null?['','Dota todavía no manda el costo de la recompra.']:f>0?['falta',`Para la recompra te faltan ${num(f)}`]:['w',`Recompra lista. Te sobran ${num(-f)}`];
  pinta($('avH'),!con?'':`<div class="heroe">${h?foto(h):''}<div><small>${[nivel?'Nivel '+nivel:'',side==='1'?'Radiant':side==='-1'?'Dire':'',POS[pos]&&POS[pos][1]&&POS[pos][1].length===1?POS[pos][0]:''].filter(Boolean).join(' · ')}</small><h2 class="nom">${h?esc(h.localized_name):'Tu partida'}</h2>${re[1]?`<span class="${re[0]}">${simb('rec')}${re[1]}</span>`:''}</div><div class="dato"><b>${typeof oro==='number'?num(oro):'–'}</b><small>Oro</small></div></div>`);
  const l=[];
  if(c!==null)for(const x of AV)if(avVe(x)||RUNA[x[0]]){const fin=RUNA[x[0]]||x[6];let t=x[4];while(t<Math.floor(c)&&t<=fin)t+=x[5];if(t<=fin&&(!CERCA[x[0]]||t-c<=CERCA[x[0]])&&!(x[0]==='noche'&&c>300&&Math.floor(c/300)%2)&&!(x[0]==='dia'&&Math.floor(c/300)%2===0))l.push([t,x[1],x[0]])}
  l.sort((a,b)=>a[0]-b[0]);
  const g=l.shift(),jun=g?l.filter(x=>x[0]===g[0]):[];for(const x of jun)l.splice(l.indexOf(x),1); // lo que cae a la vez, junto
  $('avG').className=g&&g[0]-Math.floor(c)<=30?'urge':'';
  pinta($('avEsp'),con?'':enEspera());
  pinta($('avG'),c===null?'<p>El reloj empieza con la partida.</p>':g?`<strong>${mmss(g[0]-Math.floor(c))}</strong><div class="junta">${[g,...jun].map(x=>`<span>${simb(x[2])}${esc(x[1])}</span>`).join('')}</div>`:'<p>Ya no quedan avisos de reloj. Cuida tu recompra.</p>');
  pinta($('avN'),l.map(([t,n,k])=>`<div class="${t-c<=30?'y':''}">${simb(k)}<span>${esc(n)}</span><b>${mmss(t-Math.floor(c))}</b></div>`).join(''));
  const uf=Math.ceil(ulFalta());$('avU').hidden=!con||!ul&&!sinUlti;
  pinta($('avU'),ul?`<div class="sig">${icoH(picD('abilities/'+ul.n,ul.n.split('_').slice(1).join(' ')),ul.n)}<div>${uf?`Tu ulti vuelve en <b>${mmss(uf)}</b>`:'<b class="w">Tu ulti está lista</b>'}</div></div>`:sinUlti?'<p>Para ver tu ulti, conecta otra vez Dota en Conexión y reinicia el juego.</p>':'');
  const X=c===null?[]:[...(conVarita()?[['Usa la varita',vari+' cargas',1,'items/magic_wand']]:[]),...(olvidado()?[['En el alijo',alij.l.length===1?'1 item':alij.l.length+' items',1,'alijo']]:[]),...(ros&&!av.no.rosh&&ros.vence&&c<ros.vence?[['Aegis',mmss(ros.vence-Math.floor(c)),ros.vence-c<=60,'items/aegis']]:[]),...recargando().map(k=>[(IT[k]||{}).dname||k.replace(/_/g,' '),mmss(Math.ceil(quedan(cds[k]))),0,'items/'+k]),...(tpF!==null&&!av.no.tp?[['TP','No llevas',1,'items/tpscroll']]:[]),...(wd&&conWards()?[['Wards',quedan(wd)>0?mmss(Math.ceil(quedan(wd))):'Hay',0,'items/ward_observer']]:[])];
  pinta($('avX'),X.map(([n,v,y,k])=>`<div class="${y?'y':''}">${simb(k)}<span>${esc(n)}</span><b>${v}</b></div>`).join(''));
  $('avRo').hidden=c===null||!!av.no.rosh;
  if(c!==null){$('roT').textContent=Date.now()<rosMal?'No se guardó. Prueba otra vez.':!ros?'Regístralo cuando muera':c<ros.desde?`Puede volver en ${mmss(ros.desde-Math.floor(c))}`:c<ros.hasta?`Quizá ya volvió. Seguro en ${mmss(ros.hasta-Math.floor(c))}`:'Vivo';$('roD').hidden=!ros}
  pinta($('avK'),tip&&c!==null?`<div class="sig">${tip.i?icoH(/^heroes\//.test(tip.i)?img(H.find(x=>x.name==='npc_dota_hero_'+tip.i.slice(7))):picD(tip.i),tip.t):''}<div><small>Consejo</small><b>${esc(tip.t)}</b><p>${esc(tip.d)}</p></div></div>`:'');
  const x=con?proximo():null,px=x&&progress(x.key);
  pinta($('avI'),!con?'':x?`<div class="sig grande">${icoH(pic(x.it.img,x.it.dname||x.key),x.it.dname||x.key)}<div><small>Siguiente compra</small><b>${esc(x.it.dname||x.key)}</b><p>${px.left?`Te faltan ${num(px.left)} de oro`:'<span class="w">Te alcanza ya</span>'}${x.lo?`. Lo normal: ${cuando(x)}`:''}</p></div></div>${bolsa(x)}`:`<small>Siguiente compra</small><p>${!live||!live.items?'Dota no está enviando tus items. Conéctalo otra vez en Conexión y reinicia el juego.':Object.keys(IT).length?'No hay una compra pendiente en tu ruta.':'Cargando los items…'}</p>`);
  const s=con&&own?toca(own):null;
  pinta($('avS'),s?`<div class="sig">${s.img?icoH(pic(s.img,s.nom),s.nom):''}<div><small>${s.ya?s.hechos?'Tienes un punto sin usar':`Nivel ${s.n}`:`En el nivel ${s.n}`}</small><b>Sube ${esc(s.nom)}</b>${s.sig?`<p>Después: ${esc(s.sig)}</p>`:''}</div></div>`:'');
  $('avS').classList.toggle('urge',!!s&&s.nuevo);
  const LL=con&&own?habHtml(own,s?s.i:-1,s&&s.hechos):'';pinta($('avL'),LL?`<h2>Habilidades y talentos</h2>${LL}`:'');
  const R=con&&own&&pop[own]&&Object.keys(IT).length?rutaHtml(own,x&&x.key):'';pinta($('avR'),R?`<h2>Tu ruta de compra</h2>${R}<div class="note">Cuándo lo compra la mitad de la gente, en todas las medallas. Fuente: OpenDota.</div>`:'');
  $('avPl').hidden=con||!H.length;if(!con&&view==='avisos')renderPlan();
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
  S.set('avisos',av);pintaAvisos();document.querySelector(`#avPre [data-pre=${k}]`).focus()});
$('avO').innerHTML=GRUPOS.map(([t,l])=>`<h4>${t}</h4><div class="op">${l.map(k=>FILAS.find(f=>f[0]===k)).map(([k,n,d,on])=>`<label><input type="checkbox" data-a="${k}" ${on?'checked':''}>${simb({ulti:'',cds:'items/blink',tp:'items/tpscroll',wards:'items/ward_observer',recl:'rec',vari:'items/magic_wand'}[k]||k)||UNI[k]}<span>${n}<small>${d}</small></span></label>`).join('')}</div>`).join('');
$('avO').addEventListener('change',e=>{const k=e.target.dataset.a;delete av.no[k];delete av.si[k];(e.target.checked?av.si:av.no)[k]=1;S.set('avisos',av);pintaPre()});
$('roI').innerHTML=simb('rosh');$('roM').addEventListener('click',()=>roshan('murio'));$('roD').addEventListener('click',()=>roshan('deshacer'));
$('avV').value=av.vol;$('avV').addEventListener('input',e=>{$('avVn').textContent=e.target.value+'%'});
$('avV').addEventListener('change',e=>{av.vol=+e.target.value;S.set('avisos',av);barraVoz()});
$('avF').checked=!!av.flecha;$('avF').addEventListener('change',e=>{av.flecha=e.target.checked;S.set('avisos',av)});
$('avZ').addEventListener('change',e=>{av.voz=e.target.value;S.set('avisos',av);eligeVoz();if(window.speechSynthesis)speechSynthesis.cancel();decir('En 20 segundos, runas de oro')});
$('avP').addEventListener('click',()=>decir('En 20 segundos, runa de poder y runas de oro'));
$('avOn').addEventListener('click',()=>ponVoz());
function ponVoz(){av.on=!av.on;S.set('avisos',av);if(av.on)decir('Avisos activados');else if(window.speechSynthesis)speechSynthesis.cancel();renderAv();barraVoz();if(view==='estado')renderEstado()}
function pintaAvisos(){$('avO').querySelectorAll('input').forEach(i=>{i.checked=avOn(i.dataset.a)});$('avF').checked=!!av.flecha;eligeVoz();pintaPre();renderAv();barraVoz()}
// Con Dota encima, el navegador frena los temporizadores de la página; los de un worker no
let pulso=0,segundo=null;
function latido(){ // cuatro veces por segundo: el reloj; una vez por segundo: lo demás
  const c=hora(),s=c===null?null:Math.floor(c)+(reloj.p?'p':''),todo=++pulso%4===0;
  avisar(todo);if(view==='avisos'&&(s!==segundo||s===null&&todo))renderAv();
  segundo=s;if(!todo)return;
  if(document.hidden&&++avPoll%(av.on||ovOn?1:8)===0)pollGsi(true);
}
try{const w=new Worker(URL.createObjectURL(new Blob(['setInterval(()=>postMessage(0),250)'])));w.onmessage=latido}catch(e){setInterval(latido,250)}
__DOTA_ARCHIVO_11__
cat > "$TMP/web/js/plan.js" <<'__DOTA_ARCHIVO_12__'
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
__DOTA_ARCHIVO_12__
cat > "$TMP/web/js/progreso.js" <<'__DOTA_ARCHIVO_13__'
// --- Historial: lo guarda el LXC; aquí se muestra y se completa ---
const post=(u,d)=>window.CELULAR?Promise.resolve({ok:false}):fetch(u,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(d)});
let savedDraft='';
function saveDraft(s){ // cada cambio del draft de la partida en curso, con el porcentaje que mostró la página
  if(window.CELULAR||!s.match_id||s.match_id!==lastMatch||!s.team||st.a.length+st.e.length===0)return;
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
  if(!acc||window.CELULAR||(!force&&Date.now()-S.get(k,0)<36e5))return false;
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
  const pend=(window.CELULAR?[]:HG||[]).filter(g=>g.win===null&&Date.now()/1000-g.t>5400&&!S.get('sin'+g.id)).slice(0,3);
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
  if(!g)return;
  if(view!=='historial')setView('historial');if(subH!=='part')verSub('part');
  const box=$('notaBox');if(!box)return;
  notaId=g.id;
  let r;try{r=conNota(g)?await nota(g):null}catch(e){r=undefined}
  if(notaId!==g.id||!$('notaBox'))return;
  const nom=(by[g.own]||{}).localized_name||'';
  marcaG();
  const cab=`<div class="ncab">${foto(by[g.own]||{})}<div><small>${g.id===(HG.find(conNota)||{}).id?'Tu última partida':new Date(g.t*1000).toLocaleDateString('es',{day:'numeric',month:'long'})}</small><h2 class="nom">${esc(nom)}</h2><span>${[g.win===null?'Sin resultado':g.win?'<b class="w">Ganaste</b>':'<b class="x">Perdiste</b>',g.kills!==null&&g.kills!==undefined?`${g.kills}/${g.deaths}/${g.assists}`:'',g.dur?Math.round(g.dur/60)+' min':''].filter(Boolean).join(' · ')}</span></div></div>`;
  if(!r){$('notaBox').innerHTML=`${cab}<div class="note">${!conNota(g)?'Esta partida no lleva nota: le faltan datos, duró menos de 15 minutos o fue Turbo.':r===null?'OpenDota todavía no tiene suficientes partidas de este héroe en tu medalla para comparar.':'No se pudo pedir la comparación a OpenDota. Prueba en un minuto.'}</div>`;return}
  const o=[...r.m].sort((a,b)=>b.p-a.p),b=o[0],w=o[o.length-1];
  const t=r.n>=65?'Muy por encima de lo normal':r.n>=55?'Mejor que lo normal':r.n>=45?'Una partida normal':r.n>=35?'Por debajo de lo normal':'Una partida difícil';
  const eq=[g.radiant,g.dire].sort(a=>a.includes(g.own)?-1:1).map((t,i)=>`<div style="--c:var(--${i?'en':'al'})"><small>${i?'Enemigos':'Tu equipo'}</small><span>${t.map(id=>picH(id,id===g.own?'yo':'')).join('')}</span></div>`).join('');
  $('notaBox').innerHTML=`${cab}<div class="cifras"><strong>${r.n}</strong><span>de 100</span><div class="aire"></div><b>${t}</b></div>
    <p class="note">50 es lo normal para ${esc(nom)}${r.rol?' de '+r.rol:''} en ${esc(med())}.</p>
    ${b.p>=.55?`<p><b class="w">Lo mejor.</b> ${esc(frase(b))}</p>`:''}${w.p<.45?`<p><b class="o">Para mejorar.</b> ${esc(frase(w))} ${esc(w.tip)}</p>`:'<p>Nada quedó por debajo de lo normal.</p>'}
    <div class="mt">${r.m.map(x=>`<span>${x.name}</span><div class="bar"><i style="width:${Math.round(x.p*100)}%;--b:${x.p>=.45?'var(--al)':'var(--acc)'}"></i></div><span>${num(x.v)} <em>/ ${num(x.n)}</em></span>`).join('')}</div>
    <div class="note">A la derecha: lo tuyo / lo normal en ese tiempo, ganes o pierdas. Fuente: OpenDota.${g.hd===null?' El daño se suma cuando OpenDota procese la partida.':''}${g.mode===null?' Si fue Turbo, no la tengas en cuenta.':''}</div>
    <div class="eqs">${eq}</div>
    <p>${!r.rol?'No sé si fuiste core o support, así que no comparé tu oro. ¿Qué jugaste?':`Te comparé como ${r.rol}${{pos:', por tu posición en el draft',lh:', por tus last hits',heroe:', por lo usual en este héroe',mano:''}[rolPor(g)[1]]}. Si no fue así, cámbialo:`}</p>
    <div class="ctl" data-rol="${esc(g.id)}">${['core','support'].map(x=>`<button data-r="${x}" aria-pressed="${r.rol===x}">Jugué de ${x}</button>`).join('')}<button data-he="${g.own}">Ver ficha</button></div>`;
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
const enFrase=k=>{const n=MET.find(m=>m[0]===k)[1];return n.startsWith('XP')?n:n.toLowerCase()};
const menos=k=>k==='deaths'?'moriste más de lo normal':`tuviste menos ${enFrase(k)} de lo normal`;
const mas=k=>k==='deaths'?'moriste menos de lo normal':`tuviste más ${enFrase(k)} de lo normal`;
// Una nota por partida, de la más vieja a la más nueva. Con el ratón o las flechas se lee cada valor
function grafNotas(l,titulo,alto=190){
  const x=[...l].reverse(),n=x.map(p=>p.n),W=600,T=14,B=10,lo=Math.min(25,...n)-3,hi=Math.max(75,...n)+3,X=i=>x.length<2?W/2:i/(x.length-1)*W,Y=v=>T+(hi-v)/(hi-lo)*(alto-T-B);
  const pts=n.map((v,i)=>X(i).toFixed(1)+','+Y(v).toFixed(1)),tip=p=>`${(by[p.g.own]||{}).localized_name||'Partida'}, ${new Date(p.g.t*1000).toLocaleDateString('es',{day:'numeric',month:'short'})}: ${p.n} de 100, ${p.g.win?'ganada':'perdida'}`;
  return `<div class="gr" tabindex="0" role="img" aria-label="${esc(titulo)}: de ${n[0]} a ${n[n.length-1]} en ${n.length} partidas. Flechas izquierda y derecha para leer cada una." data-p="${esc(JSON.stringify(x.map((p,i)=>[+(X(i)/W*100).toFixed(2),+(Y(p.n)/alto*100).toFixed(2),tip(p)])))}">
    <svg viewBox="0 0 ${W} ${alto}" preserveAspectRatio="none" style="height:${alto}px" aria-hidden="true"><path class="gar" d="M${pts[0]} L${pts.join(' L')} L${W},${alto} L${x.length<2?W/2:0},${alto}Z"/><line x1="0" x2="${W}" y1="${Y(50)}" y2="${Y(50)}"/><polyline points="${pts.join(' ')}"/></svg>
    <i class="g50" style="top:${(Y(50)/alto*100).toFixed(1)}%">50</i><i class="gp" style="left:${X(n.length-1)/W*100}%;top:${(Y(n[n.length-1])/alto*100).toFixed(1)}%"></i><div class="tip" aria-live="polite" hidden></div></div><div class="gpie"><span>Hace ${n.length} partidas</span><span>La última</span></div>`;
}
const tablaNotas=l=>`<details class="tabla"><summary>Ver en tabla</summary><div><table class="tb"><thead><tr><th>Fecha</th><th>Héroe</th><th>Resultado</th><th>Nota</th></tr></thead><tbody>${l.map(p=>`<tr><td>${new Date(p.g.t*1000).toLocaleDateString('es',{day:'numeric',month:'short'})}</td><td>${esc((by[p.g.own]||{}).localized_name||'')}</td><td class="${p.g.win?'w':'x'}">${p.g.win?'Ganada':'Perdida'}</td><td>${p.n}</td></tr>`).join('')}</tbody></table></div></details>`;
function leeG(g,i){ // muestra un punto de la gráfica
  const p=JSON.parse(g.dataset.p),t=g.querySelector('.tip'),d=g.querySelector('.gp');
  if(i===null){t.hidden=true;i=p.length-1}else{t.hidden=false;t.textContent=p[i][2];const m=t.offsetWidth/2,w=g.clientWidth,x=p[i][0]/100*w;t.style.left=Math.max(m,Math.min(w-m,x))+'px';t.style.top=p[i][1]+'%';t.classList.toggle('bajo',p[i][1]<45)}
  d.style.left=p[i][0]+'%';d.style.top=p[i][1]+'%';g._i=i;
}
document.addEventListener('pointermove',e=>{const g=e.target.closest&&e.target.closest('.gr');document.querySelectorAll('.gr').forEach(x=>{if(x!==g&&x._on){x._on=0;leeG(x,null)}});if(!g)return;const r=g.getBoundingClientRect(),n=JSON.parse(g.dataset.p).length;g._on=1;leeG(g,Math.max(0,Math.min(n-1,Math.round((e.clientX-r.left)/r.width*(n-1)))))});
document.addEventListener('focusin',e=>{if(e.target.matches('.gr')&&!e.target._on)leeG(e.target,JSON.parse(e.target.dataset.p).length-1)});
document.addEventListener('focusout',e=>{if(e.target.matches('.gr'))leeG(e.target,null)});
document.addEventListener('keydown',e=>{const g=e.target.matches&&e.target.matches('.gr')&&e.target;if(!g||!['ArrowLeft','ArrowRight','Escape'].includes(e.key))return;e.preventDefault();if(e.key==='Escape')return leeG(g,null);const n=JSON.parse(g.dataset.p).length;leeG(g,Math.max(0,Math.min(n-1,(g._i??n-1)+(e.key==='ArrowRight'?1:-1))))});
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
  const f=(x,n)=>`<button class="fil" data-he="${x.h.id}">${foto(x.h)}<span>${esc(x.h.localized_name)}<small>${n===true?'<b class="o">Para aprender</b> · ':''}${[x.r?`ganaste ${x.r.w} de ${x.r.g}`:'no lo has jugado este año',`en tu rango ${pct(x.base)}`,x.nt!==null?`nota media ${x.nt}`:''].filter(Boolean).join(' · ')}</small></span><b class="${x.s>=0?'w':'x'}">${pct(x.s)}</b></button>`;
  return `<div class="tit"><h2>Tu pool ideal</h2>${poolIds.length?`<button data-pl>${poolIds.every(i=>pool.has(i))&&pool.size===poolIds.length?'Este ya es tu pool':'Usar como mi pool'}</button>`:''}</div><div class="dos pl">${gs.map(g=>`<div><h3>${g.t}</h3>${g.juega.map(x=>f(x)).join('')||`<div class="note">${g.resta?'Ninguno de los que juegas aquí te suma puntos hoy.':'Aún no tienes un héroe con 5 partidas en esta posición.'}</div>`}${g.nuevo?f(g.nuevo,true):''}</div>`).join('')}</div>
    <div class="note">El número son los puntos que suma el héroe a tu probabilidad de ganar: su fuerza en tu rango en este parche, más tu historial con él. Con pocas partidas, tu historial pesa poco. “Para aprender” es el más fuerte de los que casi no juegas.</div>`;
}
async function progreso(){
  if(!$('prNota'))return;
  const tope=Math.max(PG,2*ven),l=(HG||[]).filter(conNota).slice(0,tope),k=[br,l.map(g=>g.id+rolDe(g)+(g.hd||'')).join()].join('|');
  const pon=()=>{if(!$('prNota')||!prog)return;pintaProg(prog)};
  if(k===progK&&prog)return pon();
  const yo=++progN;
  if(!prog)$('prNota').innerHTML='<h2>Nota media</h2><p class="note" id="progT">Comparando tus partidas…</p>';
  const r=await cadaNota(l,i=>{const t=$('progT');if(t&&yo===progN)t.textContent=`Comparando tus partidas con OpenDota: ${i+1} de ${l.length}. Solo tarda la primera vez.`});
  if(yo!==progN)return;
  prog={...r,total:l.length};progK=r.corto?'':k;pon();
}
function pintaProg({l,corto,total}){
  const a=l.slice(0,ven),b=l.slice(ven,2*ven),box=$('prNota');
  if(l.length<5){box.innerHTML=`<h2>Nota media</h2><div class="vacia"><p>${corto?'OpenDota no respondió. Vuelve a abrir Progreso en un minuto.':`Hacen falta al menos 5 partidas con datos para ver tu progreso; hay ${l.length}.`}</p></div>`;$('prPri').hidden=$('prRep').hidden=true;$('poolBox').innerHTML=poolHtml(l);return}
  const m=media(a.map(x=>x.n)),d=a.length>=10&&b.length===a.length?Math.round(m)-Math.round(media(b.map(x=>x.n))):null,t=tendencia(l),{mal,bien}=repetido(l.slice(0,PG)),n=l.slice(0,PG).length;
  box.innerHTML=`<div class="tit"><h2>Nota media</h2>${d===null?'':`<span class="${d>0?'w':d<0?'x':''}">${d?I(d>0?'sube':'baja'):''}${d>0?'+':d<0?'−':''}${Math.abs(d)} frente a las ${b.length} anteriores</span>`}</div>
    <div class="cifras"><strong>${Math.round(m)}</strong><span>de 100, en ${a.length} ${a.length===1?'partida':'partidas'}</span></div>${grafNotas(a,'Nota de cada partida')}
    <p class="note">50 es lo normal en ${esc(med())} con tu mismo héroe y tu rol. Sin Turbo ni partidas de menos de 15 minutos. Fuente: OpenDota.${d===null?' Para comparar hacen falta otras tantas partidas anteriores.':''}${corto?` OpenDota cortó la consulta: se compararon ${l.length} de ${total}. Vuelve a abrir Progreso en un minuto.`:''}</p>${tablaNotas(a)}`;
  const p=mal[0],li=(x,c,tx)=>`<li style="--b:${c}">${x.id?`Con <b>${esc(by[x.id].localized_name)}</b>, en`:'En'} <b>${x.x} de ${x.n}</b> partidas ${tx(x.k)}.${x.tip?` <small>${esc(x.tip)}</small>`:''}</li>`;
  $('prPri').hidden=$('prRep').hidden=false;
  $('prPri').innerHTML=`<div class="rank"><small>Tu prioridad en las próximas partidas</small>${p?`<h2>En ${p.x} de ${p.n} partidas ${menos(p.k)}</h2><p>${p.tip?esc(p.tip)+' ':''}La meta: que te pase en la mitad o menos.</p>`:'<h2>Sin un patrón claro que corregir</h2><p>Ninguna falla se repite más de lo que daría la suerte. Sigue jugando igual y vuelve a mirar.</p>'}</div>`;
  const sr=l.slice(0,PG).filter(x=>!x.rol).length;
  $('prRep').innerHTML=`<h2>Lo que se repite</h2><ul class="hz">${mal.slice(1).map(x=>li(x,'var(--acc)',menos)).join('')||(p?'<li style="--b:var(--line)">Aparte de tu prioridad, no hay otra falla que se repita más de lo que daría la suerte.</li>':'<li style="--b:var(--line)">No hay una falla que se repita más de lo que daría la suerte.</li>')}${bien.map(x=>li(x,'var(--al)',mas)).join('')}</ul>
    <p>${t?(t.claro?`En las últimas 20 ${t.d>0?'subiste':'bajaste'} de ${Math.round(t.b)} a ${Math.round(t.a)}.`:`En las últimas 20 no hay un cambio claro: ${Math.round(t.a)}, y antes ${Math.round(t.b)}.`):'Con unas 35 partidas ya se puede decir si vas subiendo.'}</p>
    <div class="note">Mira tus ${n} partidas más recientes con datos.${sr?` En ${sr} no sé si fuiste core o support, así que ahí no comparo oro ni last hits. Puedes marcarlo en la partida.`:''}</div>`;
  $('poolBox').innerHTML=poolHtml(l.slice(0,PG));
}
let ven=S.get('ven',50),fil={own:'',win:'',rol:''};
const picH=(id,c='')=>by[id]?`<img class="${c}" src="${esc(img(by[id]))}" alt="${esc(by[id].localized_name)}" title="${esc(by[id].localized_name)}" data-n="${esc(by[id].localized_name)}" ${SIN}>`:'';
function lista(){ // las partidas, con los filtros puestos
  const l=HG.filter(g=>(!fil.own||String(g.own)===fil.own)&&(!fil.win||String(g.win)===fil.win)&&(!fil.rol||rolDe(g)===fil.rol));
  $('lista').innerHTML=(l.length>50?`<div class="note">Las 50 más recientes de ${l.length}.</div>`:'')+(l.slice(0,50).map(g=>{
    const [a,e]=g.team==='radiant'?[g.radiant,g.dire]:[g.dire,g.radiant],caros=(g.items||[]).filter(k=>IT[k]&&IT[k].cost>=1000);
    return `<div class="g" data-m="${esc(g.id)}" tabindex="0">${picH(g.own)}<div class="l"><b class="${g.win===null?'':g.win?'w':'x'}">${g.win===null?'Sin resultado':g.win?'Ganada':'Perdida'}</b><span>${new Date(g.t*1000).toLocaleDateString('es',{day:'numeric',month:'short',hour:'numeric',minute:'2-digit'})}</span>${g.p!==null?`<span class="pd">Te daba ${Math.round(g.p*100)}%</span>`:''}${g.kills!==null?`<span>${g.kills}/${g.deaths}/${g.assists}</span>`:''}${g.dur>0?`<span>${Math.round(g.dur/60)} min</span>`:''}${g.mode===23?'<span>Turbo</span>':''}</div>
      <div class="r"><span style="--c:var(--al)">${a.map(id=>picH(id,id===g.own?'yo':'')).join('')||'sin draft'}</span><span style="--c:var(--en)">${e.map(id=>picH(id)).join('')||'sin draft'}</span></div>
      ${caros.length?`<div class="r"><span style="--c:transparent">${caros.map(k=>`<img src="${esc(pic(IT[k].img,IT[k].dname||k))}" alt="${esc(IT[k].dname||k)}" title="${esc(IT[k].dname||k)}" data-n="${esc(IT[k].dname||k)}" ${SIN}>`).join('')}</span></div>`:''}
      <div class="l">${g.win===null?'<button data-w="1">La gané</button><button data-w="0">La perdí</button>':''}<button class="llano" data-del>Borrar</button></div></div>`}).join('')||'<div class="note">Ninguna partida con esos filtros.</div>');
  marcaG();
}
$('vHist').addEventListener('change',e=>{const k=e.target.dataset.f;if(k){fil[k]=e.target.value;lista()}});
const share=(w,g)=>Math.round(w/g*100)+'%';
const SUBS=[['res','Resumen'],['part','Partidas']];let subH='res';
function verSub(k=subH){subH=k;document.querySelectorAll('#vHist .sub').forEach(x=>{x.hidden=x.dataset.s!==k});document.querySelectorAll('#vHist [data-sub]').forEach(b=>b.setAttribute('aria-pressed',b.dataset.sub===k));document.querySelectorAll('#vHist .vens').forEach(x=>{x.hidden=k!=='res'})}
function renderHist(){
  const box=$('vHist');
  if(!HG){box.innerHTML='<section class="panel vacia"><h2>No se pudo leer tu historial</h2><p>El programa que lo guarda no respondió.</p><button data-otra>Probar otra vez</button></section>';return}
  if(!HG.length){box.innerHTML='<section class="panel vacia"><h2>Todavía no hay partidas</h2><p>Se guardan solas desde la próxima que juegues con Dota conectado. Si tu perfil de OpenDota es público, también se traen las del último año.</p><button data-ir="estado">Ver la conexión</button></section>';return}
  const done=HG.filter(g=>g.win!==null),w=done.reduce((t,g)=>t+g.win,0);
  const pr=done.filter(g=>g.p!==null),hit=pr.filter(g=>(g.p>=.5)===!!g.win).length;
  // Partidas de antes: qué habría dicho el modelo de hoy, sin usar tu historial (sería hacer trampa)
  const old=M?done.filter(g=>g.p===null&&g.mode===22&&g.radiant.length===5&&g.dire.length===5).map(g=>({...g,q:sig(M.intercept+g.radiant.reduce((t,x)=>t+hw(x),0)-g.dire.reduce((t,x)=>t+hw(x),0)+g.radiant.reduce((t,x)=>t+g.dire.reduce((u,z)=>u+pw(x,z),0),0)+juntos(g.radiant)-juntos(g.dire))})).map(g=>({win:g.win,q:g.team==='radiant'?g.q:1-g.q})):[];
  const oh=old.filter(g=>(g.q>=.5)===!!g.win).length,of=old.filter(g=>g.q>=.5),oc=old.filter(g=>g.q<.5);
  const fav=pr.filter(g=>g.p>=.5),con=pr.filter(g=>g.p<.5),sum=l=>l.reduce((t,g)=>t+g.win,0);
  const agg=pick=>{const m={};for(const g of done)for(const id of pick(g)){const x=m[id]=m[id]||{id,g:0,w:0};x.g++;x.w+=g.win}return Object.values(m).filter(x=>by[x.id])};
  const mis=agg(g=>g.own?[g.own]:[]).sort((a,b)=>b.g-a.g||b.w-a.w).slice(0,6);
  const riv=agg(g=>g.team==='radiant'?g.dire:g.radiant).filter(x=>x.g>=(done.length>=100?8:3)&&x.w/x.g<.5).sort((a,b)=>a.w/a.g-b.w/b.g||b.g-a.g).slice(0,6);
  const row=x=>fila(by[x.id],share(x.w,x.g),x.w/x.g>=.5?'w':'x',`Ganaste ${x.w} de ${x.g}`);
  const vl=done.slice(0,ven),vw=sum(vl),va=done.slice(ven,2*ven),vp=vl.length?vw/vl.length:0,vd=va.length===vl.length&&vl.length>=10?Math.round(vp*100)-Math.round(sum(va)/va.length*100):null;
  box.innerHTML=`<div class="fila"><div class="seg" role="group" aria-label="Qué mirar">${SUBS.map(([k,n])=>`<button data-sub="${k}">${n}</button>`).join('')}</div><div class="aire"></div><div class="ctl vens" role="group" aria-label="Cuántas partidas mirar">${[20,50,100].map(n=>`<button data-ven="${n}" aria-pressed="${ven===n}">Últimas ${n}</button>`).join('')}</div></div>
  <div class="sub" data-s="res">
    <div class="p21"><section class="panel" id="prNota"></section>
    <section class="panel vic"><div class="tit"><h2>Victorias</h2>${vd===null?'':`<span class="${vd>0?'w':vd<0?'x':''}">${vd>0?'+':vd<0?'−':''}${Math.abs(vd)} puntos</span>`}</div><div class="aro" role="img" aria-label="${vw} ganadas de ${vl.length}"><svg viewBox="0 0 120 120"><circle cx="60" cy="60" r="52"/><circle class="v" cx="60" cy="60" r="52" pathLength="100" stroke-dasharray="${(vp*100).toFixed(1)} 100"/></svg><strong>${vl.length?share(vw,vl.length):'–'}</strong></div><div class="fila"><span class="w">${vw} ganadas</span><div class="aire"></div><span class="x">${vl.length-vw} perdidas</span></div><p class="note">${vl.length<ven?`Solo hay ${vl.length} con resultado.`:`En tus últimas ${vl.length} con resultado.`}${done.length>vl.length?` En total, ${w} de ${done.length}.`:''}</p></section></div>
    <section class="panel" id="prPri" hidden></section>
    <div class="dos"><section class="panel"><h2>Tus héroes</h2><p class="note">Los que más juegas, en ${done.length} partidas con resultado.</p>${mis.map(row).join('')||'<p class="note">Aún sin datos.</p>'}</section>
    <section class="panel"><h2>Rivales que más te ganan</h2><p class="note">Tus victorias cuando están en el otro equipo.</p>${riv.map(row).join('')||'<p class="note">Aparecen cuando te hayas cruzado varias veces con un héroe.</p>'}</section></div>
    <section class="panel" id="prRep" hidden></section>
    <section class="panel" id="poolBox"></section>
    <section class="panel"><h2>¿Acierta el modelo contigo?</h2>${pr.length?`<div class="nums"><div><b>${share(hit,pr.length)}</b><small>acertó: ${hit} de ${pr.length} partidas</small></div><div><b>${fav.length?`${sum(fav)} de ${fav.length}`:'–'}</b><small>ganadas cuando te daba ventaja</small></div><div><b>${con.length?`${sum(con)} de ${con.length}`:'–'}</b><small>ganadas cuando te daba desventaja</small></div></div>${pr.length<30?`<p class="note">Con ${pr.length} ${pr.length===1?'partida':'partidas'}, el acierto todavía es casi suerte: desde unas 30 empieza a decir algo.</p>`:''}`:'<p>Desde tu próxima partida con Draftor abierto, aquí verás cuántas veces acierta.</p>'}
    ${old.length?`<p>En tus ${old.length} partidas All Pick de antes, el modelo de hoy habría acertado <b>${oh}</b> (${share(oh,old.length)}). Ganaste ${of.length?`${share(sum(of),of.length)} de las ${of.length} donde te veía con ventaja`:'0 con ventaja'} y ${oc.length?`${share(sum(oc),oc.length)} de las ${oc.length} donde te veía en desventaja`:'0 en desventaja'}.</p><p class="note">Es un cálculo hacia atrás, no lo que te dijo Draftor antes de jugar. Si los dos últimos porcentajes son parecidos, el draft no está decidiendo tus partidas.</p>`:''}</section>
  </div>
  <div class="sub p12" data-s="part">
    <section class="panel" id="partidas"><div class="ctl">
      <select data-f="own" aria-label="Héroe"><option value="">Héroe: todos</option>${[...new Set(HG.map(g=>g.own).filter(i=>by[i]))].sort((a,b)=>by[a].localized_name.localeCompare(by[b].localized_name)).map(i=>`<option value="${i}" ${fil.own===String(i)?'selected':''}>${esc(by[i].localized_name)}</option>`).join('')}</select>
      <select data-f="win" aria-label="Resultado"><option value="">Resultado</option><option value="1" ${fil.win==='1'?'selected':''}>Ganadas</option><option value="0" ${fil.win==='0'?'selected':''}>Perdidas</option></select>
      <select data-f="rol" aria-label="Rol"><option value="">Rol</option>${['core','support'].map(x=>`<option ${fil.rol===x?'selected':''}>${x}</option>`).join('')}</select></div>
      <div id="lista"></div><div class="note"><a href="gsi/history" download="historial-dota.json">Descargar una copia del historial</a></div></section>
    <section class="panel" id="notaBox"></section></div>`;
  verSub();lista();progreso();if(subH==='part')muestraPart();
}
const muestraPart=()=>{const p=HG.find(g=>g.id===notaId)||HG.find(conNota);if(p)verNota(p);else $('notaBox').innerHTML='<div class="vacia"><h2>Aquí sale tu nota</h2><p>Termina una partida con Dota conectado y Draftor la compara con lo normal para tu héroe y tu medalla.</p></div>'};
$('vHist').addEventListener('click',async e=>{
  const b=e.target.closest('button');
  if(!b){const g=e.target.closest('.g');if(g){verNota(HG.find(x=>x.id===g.dataset.m));if(matchMedia('(max-width:900px)').matches)MAIN.scrollTop=0}return}
  if('otra' in b.dataset)return loadHist();if(b.dataset.he||b.dataset.ir)return;
  if(b.dataset.sub){verSub(b.dataset.sub);if(subH==='part')muestraPart();return}
  if(b.dataset.ven){ven=+b.dataset.ven;S.set('ven',ven);return renderHist()}
  if('pl' in b.dataset){
    if(pool.size&&!b.dataset.ok&&!(poolIds.every(i=>pool.has(i))&&pool.size===poolIds.length)){b.dataset.ok=1;b.textContent=`Reemplaza tus ${pool.size} actuales. Pulsa otra vez`;return}
    pool=new Set(poolIds);S.set('pool',[...pool]);b.textContent='Listo: ya es tu pool';render();return}
  if(b.dataset.r){const id=b.closest('[data-rol]').dataset.rol;S.set('rol'+id,b.dataset.r);await verNota(HG.find(g=>g.id===id));return progreso()}
  if(!b.closest('.g'))return;const id=b.closest('.g').dataset.m;
  if('del' in b.dataset&&!b.dataset.ok){b.dataset.ok=1;b.textContent='¿Borrar? Pulsa otra vez';return}
  try{await ('del' in b.dataset?post('gsi/forget',{match_id:id}):post('gsi/result',{match_id:id,win:b.dataset.w==='1'}))}catch(x){}
  loadHist();
});
__DOTA_ARCHIVO_13__
cat > "$TMP/web/amenazas.json" <<'__DOTA_ARCHIVO_14__'
{"102":[["cura",1,"Borrowed Time"]],"73":[["ctrl",2,"Unstable Concoction"],["fis",3,"Chemical Rage"],["cura",3,"Chemical Rage"]],"68":[["ctrl",1,"Cold Feet"],["magia",3,"Ice Blast"]],"1":[["fis",2,"Mana Break"],["esc",3,"Blink"]],"113":[["fis",2,"Tempest Double"],["magia",1,"Spark Wraith"]],"2":[["pas",1,"Counter Helix"],["unit",1,"Battle Hunger"]],"3":[["ctrl",2,"Nightmare"],["unit",3,"Fiend's Grip"]],"65":[["unit",3,"Flaming Lasso"],["magia",2,"Firefly"]],"38":[["unit",3,"Primal Roar"],["ilu",2,"Summon Raptors"]],"150":[["magia",2,"The Howling Mass"]],"4":[["unit",2,"Rupture"],["dis",2,"Blood Rite"],["cura",2,"Thirst"],["fis",2,"Thirst"]],"62":[["inv",3,"Shadow Walk"],["fis",1,"Jinada"],["unit",1,"Track"]],"78":[["eva",2,"Drunken Brawler"],["magia",1,"Thunder Clap"]],"99":[["fis",2,"Quill Spray"],["pas",3,"Bristleback"]],"61":[["ilu",3,"Spawn Spiderlings"],["fis",2,"Insatiable Hunger"]],"96":[["ctrl",2,"Hoof Stomp"],["magia",2,"Double Edge"]],"81":[["ctrl",2,"Chaos Bolt"],["ilu",3,"Phantasm"],["fis",2,"Chaos Strike"],["cura",1,"Chaos Strike"]],"66":[["ilu",2,"Holy Persuasion"],["cura",3,"Hand of God"]],"56":[["inv",3,"Skeleton Walk"],["fis",3,"Searing Arrows"]],"51":[["ctrl",2,"Battery Assault"],["magia",1,"Rocket Flare"]],"5":[["dis",2,"Frostbite"],["magia",2,"Freezing Field"]],"55":[["magia",2,"Ion Shell"],["esc",1,"Surge"]],"119":[["ctrl",2,"Cursed Crown"],["dis",2,"Bramble Maze"],["magia",2,"Bedlam"]],"135":[["cura",2,"Solar Guardian"],["fis",1,"Starbreaker"]],"50":[["unit",1,"Poison Touch"],["cura",3,"Shadow Wave"]],"43":[["dis",2,"Silence"],["fis",2,"Exorcism"],["cura",1,"Spirit Siphon"]],"87":[["ctrl",2,"Static Storm"],["magia",1,"Thunder Strike"]],"69":[["unit",3,"Doom"],["ctrl",1,"Infernal Blade"]],"49":[["ctrl",2,"Dragon Tail"],["fis",2,"Elder Dragon Form"],["cura",1,"Dragon Blood"],["pas",1,"Dragon Blood"]],"6":[["fis",3,"Marksmanship"],["dis",2,"Gust"],["pas",2,"Marksmanship"]],"107":[["ctrl",2,"Rolling Boulder"],["dis",2,"Geomagnetic Grip"],["magia",1,"Magnetize"]],"7":[["ctrl",3,"Fissure"],["magia",3,"Echo Slam"]],"103":[["ctrl",2,"Echo Stomp"]],"106":[["magia",2,"Flame Guard"],["esc",3,"Fire Remnant"],["dis",1,"Searing Chains"]],"58":[["cura",2,"Nature's Attendants"],["pas",2,"Untouchable"],["ilu",1,"Enchant"]],"33":[["ctrl",2,"Malefice"],["ilu",1,"Demonic Summoning"]],"41":[["fis",3,"Time Lock"],["esc",2,"Time Walk"],["pas",1,"Time Lock"]],"121":[["ctrl",2,"Ink Swell"],["magia",1,"Stroke of Fate"]],"72":[["magia",2,"Rocket Barrage"],["fis",2,"Flak Cannon"],["ctrl",1,"Homing Missile"]],"123":[["ctrl",2,"Bushwhack"],["magia",2,"Sharpshooter"]],"59":[["magia",2,"Burning Spear"],["cura",2,"Berserker's Blood"],["pas",2,"Berserker's Blood"],["dis",1,"Inner Fire"]],"74":[["ctrl",2,"Tornado"],["magia",3,"Chaos Meteor"],["inv",1,"Ghost Walk"]],"91":[["cura",2,"Tether"]],"64":[["ctrl",2,"Ice Path"],["magia",2,"Macropyre"]],"8":[["fis",3,"Omnislash"],["cura",2,"Healing Ward"]],"90":[["magia",2,"Illuminate"]],"145":[["fis",3,"Echo Slash"],["inv",1,"Raven's Veil"],["esc",2,"Grappling Claw"],["cura",1,"Raptor Dance"]],"23":[["ctrl",2,"Torrent"],["fis",2,"Tidebringer"],["magia",1,"Ghostship"]],"155":[["ctrl",1,"Frogstomp"],["cura",2,"Island Elixir"]],"104":[["unit",3,"Duel"],["cura",1,"Press The Attack"],["fis",2,"Duel"]],"52":[["ctrl",2,"Split Earth"],["magia",3,"Pulse Nova"]],"31":[["magia",3,"Chain Frost"],["ctrl",1,"Sinister Gaze"],["unit",1,"Sinister Gaze"]],"54":[["fis",3,"Feast"],["cura",3,"Feast"]],"25":[["ctrl",2,"Light Strike Array"],["magia",3,"Laguna Blade"],["unit",2,"Laguna Blade"]],"26":[["ctrl",3,"Hex"],["magia",2,"Finger of Death"],["unit",2,"Finger of Death"]],"80":[["ilu",1,"Summon Spirit Bear"],["fis",2,"Summon Spirit Bear"]],"48":[["fis",3,"Moon Glaives"],["magia",2,"Eclipse"]],"77":[["ilu",2,"Summon Wolves"],["fis",3,"Shapeshift"]],"97":[["ctrl",1,"Horn Toss"],["magia",1,"Shockwave"],["fis",1,"Empower"]],"136":[["ctrl",2,"Rebound"],["fis",2,"Unleash"]],"129":[["ctrl",3,"Spear of Mars"],["fis",1,"God's Rebuke"]],"94":[["fis",3,"Split Shot"],["dis",1,"Gorgon's Grasp"]],"82":[["dis",2,"Earthbind"],["magia",2,"Poof"],["ilu",2,"Divided We Stand"]],"9":[["ctrl",2,"Sacred Arrow"],["inv",2,"Moonlight Shadow"],["magia",2,"Starstorm"],["esc",1,"Leap"]],"114":[["ctrl",2,"Boundless Strike"],["fis",3,"Jingu Mastery"],["cura",1,"Jingu Mastery"],["pas",1,"Jingu Mastery"],["esc",2,"Tree Dance"]],"10":[["magia",2,"Adaptive Strike"],["fis",2,"Attribute Shift (Agility Gain)"],["esc",2,"Waveform"]],"138":[["magia",2,"Pierce the Veil"],["fis",2,"Gunslinger"]],"89":[["ilu",3,"Mirror Image"],["dis",2,"Ensnare"],["eva",1,"Eelskin"]],"53":[["ilu",2,"Nature's Call"],["esc",2,"Teleportation"]],"36":[["magia",2,"Reaper's Scythe"],["cura",3,"Death Pulse"],["unit",3,"Reaper's Scythe"]],"60":[["ctrl",2,"Crippling Fear"],["fis",2,"Hunter in the Night"]],"88":[["ctrl",2,"Impale"],["inv",3,"Vendetta"],["magia",2,"Mind Flare"]],"84":[["ctrl",2,"Fireblast"],["magia",2,"Ignite"]],"57":[["cura",3,"Purification"]],"111":[["cura",3,"Purifying Flames"],["dis",1,"Fortune's End"]],"76":[["unit",1,"Astral Imprisonment"],["magia",2,"Sanity's Eclipse"]],"120":[["ctrl",2,"Rolling Thunder"],["fis",1,"Swashbuckle"]],"44":[["fis",3,"Coup de Grace"],["eva",3,"Immaterial"],["pas",2,"Immaterial"]],"12":[["ilu",3,"Juxtapose"],["fis",2,"Phantom Rush"]],"110":[["magia",3,"Fire Spirits"],["cura",1,"Sun Ray"]],"137":[["ctrl",2,"Onslaught"],["unit",2,"Pulverize"]],"13":[["dis",2,"Waning Rift"],["magia",2,"Dream Coil"],["esc",3,"Phase Shift"]],"14":[["magia",2,"Rot"],["cura",1,"Dismember"],["unit",2,"Dismember"]],"45":[["magia",3,"Nether Blast"],["cura",2,"Life Drain"]],"39":[["magia",3,"Scream Of Pain"],["esc",3,"Blink"]],"15":[["fis",2,"Static Link"],["magia",1,"Plasma Field"]],"32":[["inv",3,"Cloak and Dagger"],["fis",2,"Backstab"],["pas",2,"Cloak and Dagger"]],"131":[["ctrl",2,"Tame the Beasts"],["magia",2,"Impalement Arts"]],"86":[["ctrl",2,"Telekinesis"],["magia",1,"Fade Bolt"]],"16":[["ctrl",2,"Burrowstrike"],["magia",3,"Epicenter"],["inv",1,"Sand Storm"]],"79":[["magia",1,"Shadow Poison"],["unit",2,"Disruption"],["ilu",1,"Disruption"]],"11":[["magia",3,"Shadowraze"],["fis",2,"Necromastery"],["ctrl",1,"Requiem of Souls"]],"27":[["ctrl",3,"Shackles"],["unit",2,"Shackles"],["ilu",1,"Mass Serpent Ward"]],"75":[["dis",2,"Last Word"],["magia",1,"Arcane Curse"]],"101":[["magia",3,"Mystic Flare"],["dis",2,"Ancient Seal"]],"28":[["ctrl",2,"Slithereen Crush"],["fis",2,"Bash of the Deep"],["pas",1,"Bash of the Deep"]],"93":[["fis",3,"Essence Shift"],["pas",2,"Essence Shift"],["esc",2,"Pounce"],["cura",1,"Shadow Dance"]],"128":[["magia",3,"Mortimer Kisses"],["ctrl",1,"Firesnap Cookie"]],"35":[["fis",3,"Headshot"],["magia",1,"Shrapnel"]],"67":[["pas",3,"Dispersion"],["ilu",2,"Haunt"],["fis",2,"Desolate"]],"71":[["ctrl",2,"Charge of Darkness"],["pas",2,"Greater Bash"],["fis",1,"Greater Bash"]],"17":[["esc",3,"Ball Lightning"],["magia",2,"Static Remnant"],["unit",1,"Electric Vortex"]],"18":[["ctrl",2,"Storm Hammer"],["fis",3,"God's Strength"]],"105":[["magia",3,"Proximity Mines"],["ctrl",1,"Blast Off!"]],"46":[["fis",3,"Psi Blades"],["inv",2,"Meld"]],"109":[["ilu",3,"Conjure Image"],["fis",3,"Metamorphosis"]],"29":[["ctrl",3,"Ravage"]],"98":[["pas",2,"Reactive Armor"],["cura",1,"Reactive Armor"]],"34":[["magia",2,"March of the Machines"]],"19":[["ctrl",2,"Avalanche"],["magia",2,"Avalanche"],["fis",2,"Grow"]],"83":[["cura",1,"Living Armor"],["inv",1,"Nature's Guise"]],"95":[["fis",3,"Fervor"],["cura",1,"Battle Trance"]],"100":[["ctrl",2,"Snowball"],["fis",1,"Walrus PUNCH!"]],"108":[["dis",2,"Pit of Malice"],["magia",2,"Firestorm"]],"85":[["magia",1,"Decay"],["cura",1,"Soul Rip"],["ilu",2,"Tombstone"]],"70":[["fis",3,"Fury Swipes"],["pas",2,"Fury Swipes"]],"20":[["ctrl",2,"Magic Missile"],["unit",1,"Magic Missile"]],"40":[["magia",3,"Noxious Plague"],["ilu",1,"Plague Ward"]],"47":[["magia",3,"Viper Strike"],["pas",1,"Corrosive Skin"]],"92":[["ctrl",1,"Stone Form"],["magia",2,"Soul Assumption"],["ilu",1,"Summon Familiars"]],"126":[["magia",2,"Resonant Pulse"],["esc",3,"Astral Step"],["ctrl",1,"Aether Remnant"]],"37":[["cura",1,"Shadow Word"],["ilu",1,"Chaotic Offering"]],"63":[["inv",3,"Shukuchi"],["fis",3,"Geminate Attack"],["esc",2,"Shukuchi"]],"21":[["ctrl",2,"Shackleshot"],["eva",3,"Windrun"],["fis",2,"Focus Fire"],["magia",1,"Powershot"]],"112":[["magia",1,"Splinter Blast"],["cura",1,"Cold Embrace"]],"30":[["ctrl",2,"Paralyzing Cask"],["magia",2,"Maledict"],["cura",1,"Voodoo Restoration"]],"42":[["ctrl",2,"Wraithfire Blast"],["fis",2,"Mortal Strike"],["cura",1,"Vampiric Spirit"],["ilu",1,"Bone Guard"]],"22":[["magia",3,"Thundergod's Wrath"]]}
__DOTA_ARCHIVO_14__
cat > "$TMP/web/posiciones.json" <<'__DOTA_ARCHIVO_15__'
{"102":[3,5],"73":[1,2],"68":[5,4],"1":[1],"113":[2,1],"2":[3],"3":[5,4],"65":[4,2,3,5],"38":[3,2],"150":[5,4],"4":[1,2],"62":[4],"78":[3],"99":[3,1],"61":[2,3],"96":[3],"81":[1,3],"66":[5],"56":[1,4],"51":[4,5],"5":[5,4],"55":[3],"119":[4,5],"135":[3,4],"50":[5,4],"43":[3,2],"87":[5,4],"69":[3],"49":[2,3,1],"6":[1],"107":[2,4],"7":[4,5,2],"103":[4,5],"106":[2],"58":[5,4],"33":[3,4],"41":[1,3],"121":[5,4],"72":[1,4],"123":[4,5],"59":[2,1,3],"74":[2],"91":[5,4,2],"64":[5,4],"8":[1],"90":[4,5,2],"145":[1],"23":[2,3],"155":[4,3],"104":[3],"52":[2,4],"31":[5,4],"54":[1],"25":[2,4,1],"26":[4,5],"80":[1,3,2],"48":[1],"77":[3,1],"97":[3,4,2],"136":[4,2],"129":[3],"94":[1,2],"82":[2,1],"9":[4,5],"114":[1,2],"10":[1,2],"138":[1,4],"89":[1],"53":[4,3,1],"36":[3,2],"60":[3,4],"88":[4],"84":[5,4,3],"57":[3,5,4],"111":[5],"76":[2,1],"120":[2,3,4],"44":[1],"12":[1],"110":[5,4],"137":[3,2],"13":[2],"14":[4,3,5,2],"45":[5,4,2],"39":[2],"15":[3,1,2],"32":[4,2,1],"131":[5,4],"86":[4,5],"16":[3,2,4],"79":[4,5],"11":[2,1],"27":[5,4],"75":[5,4],"101":[4,5],"28":[3,2],"93":[1],"128":[4,5],"35":[2,1],"67":[1],"71":[4,3],"17":[2],"18":[1],"105":[5,4],"46":[2,1],"109":[1],"29":[3],"98":[3],"34":[2],"19":[4,2,1],"83":[5,4],"95":[1],"100":[4,5],"108":[3],"85":[5,4,3],"70":[1],"20":[5,4],"40":[5,4,3],"47":[2,3],"92":[3,2],"126":[2,1],"37":[5,4],"63":[4,1],"21":[3,4,2],"112":[5,4],"30":[5,4],"42":[1,3],"22":[2,4]}
__DOTA_ARCHIVO_15__
cat > "$TMP/entrenar.py" <<'__DOTA_ARCHIVO_16__'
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
__DOTA_ARCHIVO_16__
cat > "$TMP/habilidades.py" <<'__DOTA_ARCHIVO_17__'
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
__DOTA_ARCHIVO_17__
cat > "$TMP/gsi_server.py" <<'__DOTA_ARCHIVO_18__'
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
OVERLAY_NUEVO = 17  # la versión de overlay.py que va con este servidor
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
                     flecha=d.get("flecha") is True, arte=d.get("arte") is not False,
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
__DOTA_ARCHIVO_18__
cat > "$TMP/lector.py" <<'__DOTA_ARCHIVO_19__'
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
__DOTA_ARCHIVO_19__
cat > "$TMP/overlay.py" <<'__DOTA_ARCHIVO_20__'
#!/usr/bin/env python3
"""Overlay para Dota 2 en Windows: un recuadro pequeño encima del juego.

Muestra lo que dice tu servidor: en el draft, tu probabilidad y las sugerencias que calcula la página;
en partida, el reloj, tu recompra y tu próximo item. No mira la pantalla ni toca el juego: solo dibuja
una ventana que deja pasar los clics. Dota debe estar en ventana sin bordes.

  Ctrl+Alt+O  ocultar o mostrar
  Ctrl+Alt+P  mover: arrastra, usa la rueda para el tamaño, y otra vez Ctrl+Alt+P para fijarlo

Los retratos son los de Draftor si vienen con el programa; si no, los de Dota. Los iconos de items y habilidades se
descargan una vez de los servidores de Steam y quedan guardados. Si falta OpenCV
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

VERSION = 17
WIN = sys.platform == "win32"
APPDIR = os.path.join(os.environ.get("LOCALAPPDATA") or os.path.expanduser("~"), "DotaDraft")
CFG = os.path.join(APPDIR, "overlay.json")
WEB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "web")  # donde están los retratos propios, si los hay
CDN = "https://cdn.cloudflare.steamstatic.com/apps/dota2/images/dota_react/"
E = "DOTA_GAMERULES_STATE_"
DRAFT, LIVE = (E + "HERO_SELECTION", E + "STRATEGY_TIME"), E + "GAME_IN_PROGRESS"
BG, LINE, INK, MUT, WARN, OK = "#0A0D13", "#252D39", "#F5F6FA", "#9CAABC", "#FFCE70", "#62E4C0"  # los de la página
TEXTO, NUMERO = "Segoe UI Semibold", "Segoe UI"
# id, nombre, primera vez, cada cuánto, última (segundos). Los mismos tiempos que AV en web/js/partida.js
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


def iniciales(k):
    """Ficha con las iniciales, para cuando las imágenes están apagadas o falta una."""
    p = re.split(r"[/_]", k)[1:] or ["?"]
    if k.startswith("abilities/") and len(p) > 1:
        p = p[1:]
    t = ("".join(w[:1] for w in p) if len(p) > 1 else p[0])[:3].upper()
    m = np.zeros((72, 128, 4), np.uint8)
    m[:] = [(0x5C, 0x6B, 0x2F), (0x26, 0x55, 0x6E), (0x80, 0x45, 0x4A), (0x4A, 0x40, 0x74), (0x80, 0x5A, 0x2F)][sum(map(ord, k)) % 5] + (255,)
    (w, h), _ = cv2.getTextSize(t, cv2.FONT_HERSHEY_DUPLEX, 1.5, 3)
    cv2.putText(m, t, ((128 - w) // 2, (72 + h) // 2), cv2.FONT_HERSHEY_DUPLEX, 1.5, (250, 246, 245, 255), 3, cv2.LINE_AA)
    return m


class Iconos(threading.Thread):
    """Imágenes del overlay. get da las de Dota, que son las que Flecha busca en la pantalla: se piden a Steam una sola
    vez y quedan en el disco. ver da la que se dibuja: el retrato propio del héroe si viene con el programa. Cada una
    tiene su propia memoria, para que un retrato propio nunca se use para reconocer nada."""
    def __init__(self, carpeta=None, bajar=None):
        super().__init__(daemon=True)
        self.dir, self.bajar = carpeta or os.path.join(APPDIR, "img"), bajar or self.steam
        self.im, self.falta, self.luego, self.hay = {}, [], {}, threading.Event()
        self.propios, self.arte, self.ids = {}, True, None

    def propio(self, k):
        """El retrato de Draftor de heroes/<nombre>, sus iniciales si justo falta ese, o None si el programa no los trae."""
        if k not in self.propios:
            if self.ids is None:
                try:
                    with open(os.path.join(WEB, "heroes-id.json"), encoding="utf-8") as f:
                        self.ids = json.load(f) if os.path.isdir(os.path.join(WEB, "assets", "draftor", "overlay")) else {}
                except (OSError, ValueError):
                    self.ids = {}
            m, i = None, self.ids.get(k[7:])
            if i:
                try:
                    with open(os.path.join(WEB, "assets", "draftor", "overlay", f"{int(i)}.png"), "rb") as f:
                        m = cv2.imdecode(np.frombuffer(f.read(), np.uint8), cv2.IMREAD_UNCHANGED)
                except (OSError, cv2.error):
                    m = None
                if m is not None and m.ndim == 3 and m.shape[2] == 3:
                    m = cv2.cvtColor(m, cv2.COLOR_BGR2BGRA)
                if m is None or m.ndim != 3:
                    m = iniciales(k)
            self.propios[k] = m
        return self.propios[k]

    def ver(self, k):
        """La imagen para dibujar, o None si todavía no llega."""
        if "/" not in k:
            return self.get(k)
        if not self.arte:
            return iniciales(k)
        p = self.propio(k) if k.startswith("heroes/") else None
        return p if p is not None else self.get(k)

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
        m = self.ic.ver(k) if self.ic and k else None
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
        arte = ((self.d.s.get("vista") or {}).get("arte")) is not False
        if self.ic and arte != self.ic.arte:  # imágenes encendidas o apagadas en Ajustes
            self.ic.arte, self.drawn, self.compras.hecho = arte, None, None
            self.fotos.clear()
            self.compras.fotos.clear()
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
            self.fotos[k, w, h] = self.foto(master=self.tk, data=self.ic.celda(self.ic.ver(k), w, h), format="png")
        return self.fotos[k, w, h]

    def draw(self, ls):
        x, y, w, h = self.rect
        k = h / 1080 * self.cfg[self.m + "k"]
        px = lambda v: max(1, round(v * k))
        wide, letra = self.SIZE[self.m]
        iw, ih = self.ICONO[self.m] if self.ic else (0, 27)
        alto = [px(24 if v is None else ih if i else 27) for _, v, _, i in ls]
        W, H = px(wide + iw - (20 if iw else 0)), px(16) + sum(alto)
        pics = [self.ic.ver(i) is not None if self.ic and i else False for *_, i in ls]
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
__DOTA_ARCHIVO_20__
cat > "$TMP/iniciar-lector.bat" <<'__DOTA_ARCHIVO_21__'
@echo off
title Lector y overlay de Dota 2 (cierra esta ventana para detenerlo)
cd /d "%~dp0"
where py >nul 2>nul || (echo Falta Python 3. Instalalo desde python.org y vuelve a abrir este archivo. & pause & exit /b 1)
py -3 -c "import mss, cv2, numpy" 2>nul || py -3 -m pip install --user mss opencv-python numpy
if exist overlay.py start "" /b py -3 overlay.py --server __SERVER__
py -3 lector.py --server __SERVER__ --token __TOKEN__ %*
pause
__DOTA_ARCHIVO_21__
cat > "$TMP/requirements.txt" <<'__DOTA_ARCHIVO_22__'
numpy
scipy
scikit-learn
__DOTA_ARCHIVO_22__
cat > "$TMP/actualizar.sh" <<'__DOTA_ARCHIVO_23__'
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
__DOTA_ARCHIVO_23__
cat > "$TMP/instalar.sh" <<'__DOTA_ARCHIVO_24__'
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
mkdir -p "$WEB/js" "$APP"
install -m 644 "$SRC"/web/js/*.js "$WEB/js/"
install -m 644 "$SRC/web/index.html" "$SRC/web/estilo.css" "$SRC/web/amenazas.json" "$SRC/web/posiciones.json" "$WEB/"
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
__DOTA_ARCHIVO_24__
bash "$TMP/instalar.sh"
