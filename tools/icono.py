#!/usr/bin/env python3
"""Dibuja escritorio/icono.ico con la runa que ya usa el overlay. Necesita Pillow; solo hace falta si cambia el dibujo."""
import os, sys
RAIZ = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
sys.path.insert(0, RAIZ)
from PIL import Image
import overlay
im = Image.fromarray(overlay.dibujo("poder")[:, :, [2, 1, 0, 3]]).resize((256, 256), Image.LANCZOS)
im.save(os.path.join(RAIZ, "escritorio", "icono.ico"), sizes=[(n, n) for n in (16, 24, 32, 48, 64, 128, 256)])
