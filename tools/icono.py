#!/usr/bin/env python3
"""Dibuja el logo de Draftor en escritorio/icono.ico y escritorio/logo.png. Necesita Pillow; solo hace falta si cambia el dibujo."""
import os, re
from PIL import Image, ImageDraw
RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
# Los mismos trazos que web/index.html, en un cuadro de 100 x 100: tu equipo y el rival forman la D
TRAZOS = [("#5FE3B5", "M12 8H46C57 8 66.5 10.8 74 15.8L59.5 32.8C55.8 30.4 51.2 29 46 29H33V63.8L12 88.4Z"),
          ("#FFD05B", "M81.5 22C88.2 29.2 92 38.9 92 50C92 74 74 92 46 92H16.5L34.4 71H46C60.5 71 70 62.5 70 50C70 45.6 68.8 41.7 66.7 38.5Z")]


def puntos(d):
    out = []
    for c, n in re.findall(r"([MHVLCZ])([^MHVLCZ]*)", d):
        v = [float(x) for x in n.split()]
        if c in "ML":
            out.append((v[0], v[1]))
        elif c == "H":
            out.append((v[0], out[-1][1]))
        elif c == "V":
            out.append((out[-1][0], v[0]))
        elif c == "C":
            p = [out[-1], *zip(v[::2], v[1::2])]
            for i in range(1, 41):
                t, u = i / 40, 1 - i / 40
                out.append(tuple(u**3 * a + 3*u*u*t * b + 3*u*t*t * c2 + t**3 * e for a, b, c2, e in zip(*p)))
    return out


def icono(n):
    g = n * max(4, 512 // n)
    im = Image.new("RGBA", (g, g))
    d = ImageDraw.Draw(im)
    d.rounded_rectangle((0, 0, g - 1, g - 1), g * .2, fill="#0A2027")
    k = g * (.86 if n <= 24 else .78 if n <= 48 else .7) / 100  # en pequeño la D ocupa más
    for color, t in TRAZOS:
        d.polygon([(g / 2 + (x - 52) * k, g / 2 + (y - 50) * k) for x, y in puntos(t)], fill=color)
    return im.resize((n, n), Image.LANCZOS)


if __name__ == "__main__":
    t = [icono(n) for n in (16, 24, 32, 48, 64, 128, 256)]
    t[-1].save(os.path.join(RAIZ, "escritorio", "icono.ico"), sizes=[i.size for i in t], append_images=t[:-1])
    icono(512).save(os.path.join(RAIZ, "escritorio", "logo.png"))
