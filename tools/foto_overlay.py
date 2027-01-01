#!/usr/bin/env python3
"""Solo Windows: dibuja el overlay de verdad sobre una pantalla sin Dota, con un draft y una partida de ejemplo.
   python tools/foto_overlay.py carpeta"""
import os, sys, threading, time
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import mss, mss.tools
import overlay as O

H = lambda n: "heroes/" + n
DRAFT = {"connected": True, "game_state": O.DRAFT[0], "overlay_v": O.VERSION, "vista": {"pct": 59, "title": "Qué pickear", "age": 0,
         "rows": [["Sven", "+4,2"], ["Gyrocopter", "+3,1"], ["Luna", "+2,0"]], "icos": [H("sven"), H("gyrocopter"), H("luna")]}}
VIVO = {"connected": True, "game_state": O.LIVE, "clock": 1112, "age": 0, "gold": 1950, "buyback": 1480, "buyback_cd": 0,
        "ulti": ["sven_gods_strength", 40], "vista": {"age": 0, "avisos": O.NORMAL, "item": ["Black King Bar", 2100], "item_ico": "items/black_king_bar",
        "tienda": {"sug": [["Blink Dagger", "Faltan 300, min 16 a 20", "items/blink"]],
                   "contra": [{"t": "Contra su daño mágico", "h": [H("zuus"), H("lina")], "its": [["Pipe of Insight", "", "items/pipe"]]}]}}}


class Falsa(O.Windows):
    def dota(self):
        return 0, 0, self.u.GetSystemMetrics(0), self.u.GetSystemMetrics(1)


class Datos:
    s = DRAFT
    vivo, prueba = staticmethod(lambda: True), staticmethod(lambda: False)

    def lineas(self):
        return O.lineas(self.s)


d, ic = Datos(), O.Iconos()
ic.start()
o = O.Overlay(d, Falsa(), .95, ic)


def fotos():
    for n, s, arte in (("draft", DRAFT, True), ("partida", VIVO, True), ("sin-imagenes", VIVO, False), ("draft-valve", DRAFT, True), ("partida-valve", VIVO, True)):
        if n == "draft-valve":  # como se ve sin los retratos propios: estas son las que pueden ir en el README
            ic.ids, ic.propios = {}, {}
        s["vista"]["arte"], d.s = arte, s
        time.sleep(6)
        if o.error:
            print("FALLÓ el overlay:", o.error)
            os._exit(1)
        x, y, w, h = *o.caja[:2], o.caja[2], o.caja[3]
        with mss.mss() as m:
            f = m.grab({"left": max(0, x - 20), "top": max(0, y - 20), "width": w + 40, "height": h + (200 if s is VIVO else 40)})
            mss.tools.to_png(f.rgb, f.size, output=os.path.join(sys.argv[1], f"overlay-{n}.png"))
        print("bien: overlay", n, o.caja, flush=True)
    os._exit(0)


threading.Thread(target=fotos, daemon=True).start()
o.tick()
o.tk.mainloop()
