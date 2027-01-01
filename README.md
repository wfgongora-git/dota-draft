# Draftor

**Un asistente que te ayuda a elegir héroe mientras estás en la selección de Dota 2.** Ve los héroes que van saliendo, te dice qué pickear en tu posición, qué banear y qué comprar contra ese equipo, y calcula tu probabilidad de ganar con un modelo entrenado con partidas de tu propio rango.

Es un programa para Windows y Linux que no necesita nada más. También se puede poner en un servidor tuyo y abrirlo en el navegador, en otro monitor o en el celular.

![Pantalla de draft con las sugerencias de héroe](docs/img/draft.jpg)

<sub>Las capturas usan un historial inventado. Las cifras de los héroes sí son de OpenDota. Los items y habilidades salen con iniciales; en la app se ven con su ícono.</sub>

## Qué hace

| Momento | Qué te da |
|---|---|
| **Bans** | Los héroes que salen seguido en tu rango y peor le van a los que tú juegas. |
| **Picks** | Sugerencias para tu posición, con el porqué: fuerza del héroe, ventaja contra cada rival, qué tan bien combina con tus aliados, tu historial con él y lo que le falta a tu equipo. |
| **Partida** | Qué comprar contra esos cinco enemigos y cuánto oro te falta, contando las piezas que ya tienes. Qué habilidad subir, contando las que ya subiste. También tu ruta: los items que más se compran con tu héroe y en qué minuto. Además, avisos por voz: runas, stack, catapulta, Tormentor, Roshan y Aegis, items neutrales, noche y día, cuando ya te alcanza para tu próximo item, cuando vuelven tu ulti, Blink, BKB y otros items de recarga larga, si no llevas TP, cuando vuelve a haber wards (si juegas de support) si dejaste items en el alijo, cuándo usar la varita, y si tienes o no la recompra. Y [consejos cortos](#los-consejos) según cómo vas. |
| **Después** | Una nota de 0 a 100 que compara tu partida con lo normal para ese héroe en tu medalla, y qué mejorar. También tu progreso por semana, las fallas que se repiten y qué héroes te conviene jugar. Guarda la partida, el resultado y lo que había predicho, para saber si de verdad acierta contigo. |

Todo se llena solo: no hay que escribir los héroes, salvo alguno que no reconozca. **La pantalla cambia sola** con la partida.

### Las pantallas

- **Plan:** a quién banear, cómo vienes y los héroes fuertes de tu medalla, antes de buscar partida.
- **Draft:** los dos equipos, los bans y tu probabilidad de ganar. Escribe un héroe y pulsa Enter, o toca una casilla. Cada héroe dice si lo detectó el lector, lo mandó Dota o lo pusiste tú, y lo que corrijas a mano manda. Toca una sugerencia para ver por qué conviene; mirarla no la agrega al draft.
- **Partida:** tu próxima compra, lo que viene en el mapa, Roshan y un consejo a la vez.
- **Progreso:** tus notas, lo que se repite y cada partida guardada.
- **Héroes:** los 128, por tier, posición, tipo o tu pool. Cada ficha trae enfrentamientos, aliados, ruta de compra y victorias por medalla.
- **Conexión:** qué funciona, qué falta y cómo arreglarlo, de a un paso.
- **Ajustes:** tu cuenta, tu pool, la voz y cuánto te habla, el overlay con vista previa y opacidad, las imágenes y el movimiento.

| Tecla | Qué hace |
|---|---|
| **1** a **6**, **0** | Cambian de pantalla; 6 es Conexión y 0 es Ajustes |
| **/** | Escribe un héroe en el draft |
| **Ctrl+K** | Busca un héroe desde cualquier pantalla |
| **Enter**, **Mayús+Enter**, **Ctrl+Enter** | Agregan el héroe escrito a la selección, a tu equipo o a los bans |
| **Ctrl+Z** | Deshace |

El puntaje de cada héroe (+14,1) ordena la lista y no es un porcentaje de victoria. Lo que cambiaría tu probabilidad sale aparte, en el detalle.

No usa inteligencia artificial generativa ni chatbots: es un modelo estadístico y reglas fijas.

| | |
|---|---|
| ![Plan](docs/img/plan.jpg)<br>**Plan:** lo que conviene saber antes de buscar partida | ![Sugerencias de bans](docs/img/bans.jpg)<br>**Bans:** a quién banear, según los héroes que juegas |
| ![Pantalla de partida](docs/img/partida.jpg)<br>**Partida:** lo próximo en grande, un consejo, tu recompra y qué comprar | ![Nota de la partida](docs/img/nota.jpg)<br>**Después:** tu nota, ganes o pierdas, y qué mejorar |
| ![Progreso](docs/img/progreso.jpg)<br>**Progreso:** cómo vienes y lo que se repite | ![Ficha de un héroe](docs/img/ficha.jpg)<br>**Ficha:** qué comprar contra tu draft y con quién combina |

![Héroes por tier](docs/img/tiers.jpg)

![Plan, draft, partida y progreso en el celular](docs/img/celular.jpg)

## Cómo funciona

```mermaid
flowchart LR
  subgraph PC["Tu PC con Windows"]
    dota["Dota 2"]
    lector["lector.py<br>lee la pantalla de selección"]
  end
  subgraph LXC["Tu servidor Linux"]
    gsi["gsi_server.py<br>estado e historial"]
    train["entrenar.py<br>modelo, cada día"]
    web["Página web"]
  end
  od[("OpenDota")]
  dota -- "tu héroe, oro e items" --> gsi
  lector -- "héroes, bans y posiciones" --> gsi
  gsi --> web
  od -- "partidas de tu rango" --> train
  train -- "model.json" --> web
  od -- "tus partidas y los items" --> web
```

- **Dota avisa** con su función oficial Game State Integration: tu lado, tu héroe, tu oro y tus items. Valve no envía nada de los demás jugadores.
- **El lector completa el resto** mirando la pantalla, igual que tú: compara los retratos de la barra superior con los oficiales.
- **El modelo** es una regresión logística: cuánto pesa cada héroe, cada enfrentamiento entre dos héroes y cada pareja de aliados. Las parejas de aliados solo se usan si mejoran la predicción en partidas apartadas para comprobarlo. Usa solo partidas All Pick de tu medalla y las vecinas, del parche actual, y se reentrena cada día.

- **Los avisos** usan el reloj de la partida y tus propios datos: oro, items, ulti, vida, maná y muertes. De los rivales, lo único que se sabe son los héroes del draft.
- **Core o support** sale de tu posición en el draft; si no se pudo leer, de tus last hits por minuto. La nota dice cuál usó y se puede cambiar.
- **La nota** compara tus muertes, asistencias, oro, experiencia y daño con los de otros jugadores del mismo héroe, tu medalla y tu tipo de rol (core o support), según OpenDota. 50 es lo normal.

- **El progreso** mira tus últimas 100 partidas y solo señala una falla si se repite más de lo que daría la suerte.
- **El pool ideal** suma la fuerza de cada héroe en tu rango y tu historial con él.

- **El orden de habilidades** es el más común en tu rango, separado en core y support. El servidor lo arma cada madrugada: pide el detalle de unas 900 partidas y busca primero los héroes con menos ejemplos. Es lo que hace la gente, no siempre lo mejor.
- **La ruta de compra** sale de OpenDota: los items de 1.400 de oro o más que más se compran con cada héroe, y los minutos en que lo hace la mitad de los jugadores, en todas las medallas. Si empiezas a armar otro item, el siguiente cambia solo.
- **El overlay** es opcional: un panel encima del juego con lo que la página ya calculó, con retratos de héroes, items y habilidades. En partida muestra siempre todas las runas y tu ulti, y cuánto falta para la noche o el día. También sale algún [consejo](#los-consejos). Debajo va *Qué comprar*: lo que sigue en tu ruta y un item contra cada amenaza de los rivales (**Ctrl+Alt+I** lo oculta). Los clics pasan derecho a Dota. Durante la partida no mira la pantalla: todo sale de los datos oficiales de Dota. En Ajustes se cambia la opacidad, se devuelve a su sitio y se ve un ejemplo sin esperar una partida, y encender una flecha que marca en la barra el poder que toca subir; viene apagada, porque para ubicarlo sí mira esa barra mientras tengas un punto sin gastar.

![Overlay en el draft y en la partida](docs/img/overlay.jpg)

### Los consejos

Durante la partida sale uno a la vez, unos 25 segundos, en la página y en el overlay. Van cada 2 minutos como mucho, aunque uno con voz puede salir antes si el último fue de los que no hablan. La voz nunca los dice encima de una runa.

| Consejo | Cuándo sale | Con qué datos | Voz |
|---|---|---|---|
| **Oro en riesgo** | Desde el 15:00, con 1.500 o más por perder y sin recompra | Los tuyos, en vivo | Sí |
| **Item del rival** | Cuando la mitad de los que lo compran ya lo tiene | Un promedio de todas las medallas | Sí |
| **Noche** | Al caer, si hay Night Stalker o héroes invisibles | El reloj y los héroes del draft | Sí |
| **Listo para pelear** | Ulti, vida y maná listos, más Blink o BKB si los llevas | Los tuyos, en vivo | No |
| **Compra** | Desde el 10:00, si otro item sirve más contra ellos o mueres mucho | Los tuyos y los héroes del draft | No |

Dota no dice qué items llevan los rivales, dónde están ni quién va ganando. Por eso su item va como pregunta (*Axe: ¿ya tiene Blink?*), y "listo para pelear" habla de ti, no de si conviene entrar. Se apagan en Ajustes.

### ¿Qué tanto acierta?

En una prueba real con 100.000 partidas del parche 7.42 (de Herald a Crusader), acertó el **57.8 %** de 10.000 partidas que no había visto. Sin mirar el draft se acierta el 50.8 %.

Es una ventaja real, pero modesta: se equivoca en unas 4 de cada 10. Sirve para decidir entre dos héroes, no para dar una partida por perdida.

## Programa de escritorio

La forma más fácil: todo en tu PC, sin servidor ni Python.

- **Windows:** abre `Draftor-Windows-….exe`. Windows puede decir *Windows protegió su PC*, porque el instalador no está firmado: toca *Más información* → *Ejecutar de todas formas*.
- **Linux:** descomprime `Draftor-Linux-….tar.gz` y abre `Draftor/Draftor`. Necesita Chrome o Chromium para abrirse en su propia ventana. No trae overlay, y el lector solo funciona con X11.

La primera vez muestra una guía corta: tu cuenta (la detecta de Steam en ese PC, o pegas tu ID), un botón para conectar Dota y la opción de lanzamiento. El lector y el overlay se abren solos, y el modelo de tu rango se entrena en segundo plano, nunca durante una partida. Todo se cierra con la ventana.

Tus datos quedan en `%LOCALAPPDATA%\DotaDraft` (Windows) o `~/.local/share/DotaDraft` (Linux). Para actualizar, instala la versión nueva encima: la cuenta y el historial se conservan, también si tenías Draft Dota 2, el nombre anterior.

### Ver en el celular

Arriba, pulsa **Ver en el celular**, enciéndelo y apunta la cámara al código QR. El celular tiene que estar en el mismo wifi que el PC y muestra lo mismo que la ventana: el draft, la partida, tu progreso y los héroes.

- Viene apagado. El código lleva una clave; *Cambiar el código* deja fuera a los celulares que ya habían entrado.
- Solo sirve para mirar: desde el celular no se cambia nada del PC.
- Si Windows pregunta, permite el acceso. Si no abre, en *¿No abre?* está el botón para dar el permiso del firewall, solo a tu red.
- La conexión es dentro de tu casa y sin cifrar. No abras el puerto 38571 en tu router.

El programa puede traer retratos propios de los héroes, que no están en este repositorio. Son los que se ven en estas capturas; sin ellos usa los de Steam. Detalles en [docs/draftor-2.md](docs/draftor-2.md).

## Instalación en un servidor

Necesitas un servidor Debian o Ubuntu en tu red (sirve un LXC de Proxmox con 1 núcleo, 2 GB de RAM y 6 GB de disco) y Dota 2 en un PC con Windows.

### 1. En el servidor, como root

Copia `instalar-completo.sh` (trae todo adentro) y córrelo:

```bash
bash instalar-completo.sh
```

Te pide tu ID de cuenta de Dota, instala todo y entrena el primer modelo, que puede tardar unos 15 minutos. Al terminar, la página queda en `http://IP-DEL-SERVIDOR:8080`.

### 2. Conecta Dota

1. Descarga `http://IP-DEL-SERVIDOR:8080/gamestate_integration_draft.cfg`.
2. Cópialo en `steamapps\common\dota 2 beta\game\dota\cfg\gamestate_integration\`, en el disco donde tengas Dota. Si la carpeta no existe, créala.
3. En Steam: Dota 2 → Propiedades → Opciones de lanzamiento → `-gamestateintegration`.
4. Reinicia Dota y entra a Demo Hero: la página debe decir **Dota: conectado**. En el menú principal es normal que no conecte.

### 3. El lector de pantalla

1. Instala [Python 3](https://www.python.org/downloads/).
2. Descarga en una misma carpeta `lector.py` e `iniciar-lector.bat`, desde `http://IP-DEL-SERVIDOR:8080/`. Descárgalos de ahí y no del repositorio: el `.bat` ya viene con tu dirección y tu clave.
3. Pon Dota en ventana sin bordes y en inglés, y abre el `.bat` antes de jugar.

Corre en una ventana visible y se detiene al cerrarla.

### 4. El overlay (opcional)

Descarga también `overlay.py` en esa carpeta y el mismo `.bat` lo abre. Si no lo quieres, borra ese archivo.

- **Ctrl+Alt+O** lo oculta o lo muestra.
- **Ctrl+Alt+R** marca que acaba de morir Roshan: cuenta el Aegis y cuándo puede volver. También está el botón *Murió* en Partida, y ahí mismo *Deshacer*. Si Dota manda ese dato, se marca solo.
- En el draft va a la derecha y en partida a la izquierda; cada posición se guarda aparte. No lo pongas sobre la cuadrícula de héroes: el lector no vería esos bans.
- **Ctrl+Alt+P** permite arrastrarlo y cambiar su tamaño con la rueda; otra vez Ctrl+Alt+P lo fija.
- Se ve solo con Dota al frente, en ventana sin bordes, durante el draft y la partida.
- Los retratos e iconos se descargan de Steam la primera vez que salen y quedan guardados en tu PC.
- Deja la página abierta en algún dispositivo: ella calcula las sugerencias. Sin la página solo salen el reloj y la recompra.

### 5. Los avisos por voz

En **Partida**, toca *Activar avisos*. En Ajustes eliges cuáles quieres. El aviso sale un poco antes, según lo que tarde tu voz en arrancar, para que el número sea cierto cuando lo oyes. También la voz: la página busca la más natural que tenga el navegador. Las mejores están en Microsoft Edge y necesitan internet; si fallan, habla una del equipo. Se activan por separado en cada dispositivo y suenan donde tengas la página abierta: el PC donde juegas, aunque Dota la tape, o el celular con la pantalla encendida. Si recargas la página, tócala una vez: el navegador no deja sonar nada antes.

### Actualizar

```bash
dota-draft-actualizar
```

Si el repositorio es privado, la primera vez muestra una llave de solo lectura para pegarla en *Settings → Deploy keys*. Conserva tu configuración, tus partidas y el modelo.

## Preguntas comunes

**¿Me pueden banear?** No lee la memoria del juego, no lo modifica ni consulta perfiles de otros jugadores durante el draft, que es lo que Valve bloqueó. Usa la función oficial de Dota y lo que se ve en tu pantalla. Aun así, ni el lector de pantalla ni el overlay tienen aprobación de Valve: úsalos bajo tu criterio.

**No reconoce un héroe.** Casi siempre es una skin que cambia el retrato. Toca su casilla en *Draft* y escríbelo (`am`, `pa`, `cm`…). Si es el tuyo, el lector suele aprenderlo para la próxima. Tras cada selección deja un `diagnostico.png` con lo que vio.

**No sale tu ulti o no sabe qué subiste.** Descarga otra vez el archivo `gamestate_integration_draft.cfg`, reemplaza el de Dota y reinicia el juego. De tus aliados Dota no manda nada.

**Actualicé y no salen los avisos nuevos.** Roshan, alijo y varita necesitan dos archivos nuevos de `http://IP-DEL-SERVIDOR:8080/`: `gamestate_integration_draft.cfg`, que reemplaza el de la carpeta de Dota, y `overlay.py`, que reemplaza el de tu carpeta. Después reinicia Dota y abre otra vez el `.bat`.

**En Turbo los tiempos no cuadran.** Son los de una partida normal: Dota no dice si es Turbo, y ahí Roshan, el Aegis, el Tormentor y los neutrales van más rápido.

**No salen consejos sobre los rivales.** Solo cuentan los enemigos que quedaron en el draft: si faltó alguno, agrégalo en *Draft*.

**No suenan los avisos.** Si acabas de recargar la página, tócala una vez: el navegador no deja sonar nada antes. La página muestra una barra amarilla y el overlay dice *Sin voz* mientras falte. Si la voz natural se traba, sigue una del equipo. Usa *Probar voz* en Ajustes. Si ahí tampoco suena, revisa el volumen del navegador; si el equipo no tiene voces, suena un pito.

**Dice 0 partidas en mi historial.** Activa *Expose Public Match Data* en las opciones sociales de Dota.

**¿Quién puede entrar a la página?** Cualquiera en tu red local, porque no tiene contraseña. No la publiques en internet; desde fuera de casa usa una VPN como Tailscale.

<details>
<summary><b>Para desarrolladores</b></summary>

| Archivo | Qué hace |
|---|---|
| `web/index.html`, `web/estilo.css`, `web/js/` | La página, sin dependencias ni compilación. |
| `gsi_server.py` | Recibe a Dota y al lector, y guarda el historial en SQLite. Solo biblioteca estándar. |
| `entrenar.py` | Descarga partidas de OpenDota y entrena el modelo. |
| `habilidades.py` | Recoge y resume el orden de habilidades de tu rango. |
| `lector.py`, `iniciar-lector.bat` | Lector de pantalla para Windows (OpenCV). |
| `overlay.py` | Overlay encima del juego para Windows. OpenCV solo para los iconos: sin él muestra texto. |
| `instalar.sh`, `actualizar.sh` | Instalación y actualización en el servidor. |
| `escritorio.py`, `web/escritorio.js` | El programa de escritorio: junta todo lo anterior en un PC. |
| `escritorio/` | Cómo se empaqueta. GitHub Actions arma y prueba los dos paquetes (`escritorio.yml`). |
| `tools/build_installer.py` | Genera `instalar-completo.sh`. Córrelo después de cambiar cualquier archivo. |
| `tools/amenazas.txt` | Qué amenaza representa cada héroe, para los items. |
| `tools/posiciones.txt` | En qué posiciones se juega cada héroe. |

**Pruebas**

```bash
pip install -r requirements.txt pytest opencv-python-headless
python -m pytest tests
```

**Después de un parche**, revisa los tiempos de los avisos (`AV` en `web/js/partida.js` y `AVISOS` en `overlay.py`) y los items clave de los consejos (`PICO` y `PELEA` en `web/js/partida.js`). Revisa también las amenazas contra los datos nuevos y regenera los archivos:

```bash
npm pack dotaconstants && tar xzf dotaconstants-*.tgz
python tools/amenazas.py --revisar package/build
python tools/amenazas.py && python tools/posiciones.py && python tools/build_installer.py
```

**Opciones del instalador:** `PORT` (8080), `ACCOUNT`, `TRAIN_TZ` (la zona horaria del servidor) y `SKIP_TRAIN=1`.

**En el servidor:** la configuración queda en `/opt/dota-draft`, el historial en `/var/lib/dota-draft` (con copia diaria, las últimas 14) y el registro en `/var/log/dota-draft.log`.

</details>

## Licencia y créditos

El código usa la [licencia MIT](LICENSE): puedes usarlo y modificarlo si conservas el aviso de autoría. No cubre los nombres y personajes de Dota 2 ni los retratos que aparecen en las capturas: esos retratos no se pueden reutilizar.

Datos de [OpenDota](https://www.opendota.com) y [dotaconstants](https://github.com/odota/dotaconstants). Proyecto personal, sin relación con Valve. Dota 2 y sus imágenes son propiedad de Valve Corporation.
