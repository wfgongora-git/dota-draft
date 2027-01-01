# Draftor 2.0

Rediseño de la 1.7.0. Cálculos, preferencias, AppId, carpeta de datos (`DotaDraft`) y puerto (38570) no cambian.

## Retratos propios

No están en el repositorio: es público, y tenerlos no acredita permiso para distribuirlos. Van en `web/assets/draftor/`
(`heroes`, `avatars`, `covers` en .webp, `overlay` en .png, todos con el ID numérico del héroe, y `escenas`), carpeta que Git ignora.
Para compilar, GitHub Actions los toma de `recursos-draftor.zip`, adjunto al borrador de Release `recursos-draftor`.
**No publiques ese borrador.** Ahí mismo quedan las fotos de la prueba, para que no salgan en el registro público.

Sin esa carpeta la app funciona igual, con los retratos de Valve. El lector de pantalla compara siempre con los de Valve,
estén o no los propios: los propios solo se dibujan.

Las capturas del README los muestran; los archivos sueltos siguen fuera del repositorio.

## Archivos

- `web/index.html`, `web/estilo.css`, `web/js/*.js`: la pantalla, antes en un solo archivo. El orden de los scripts importa.
- `web/heroes-id.json`: nombre interno a ID, para elegir el retrato.
- `escritorio.py`: sirve esos archivos, lista los retratos, opacidad y posición del overlay, reabrir el lector o el overlay.
- `overlay.py`, `gsi_server.py`: colores nuevos, retratos propios y versión 17 del overlay.

## Ejecutar y probar

    pip install -r requirements-escritorio.txt pytest
    python escritorio.py
    python -m pytest -q tests

Compilar: Actions, «Programa de escritorio», Run workflow. El instalador queda en un borrador de Release.

## Volver a la 1.7.0

Instala la 1.7.0 encima: usa la misma carpeta de datos y conserva cuenta, historial y preferencias. En el código, la 1.7.0 es `8174697`.
