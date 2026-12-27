#!/usr/bin/env python3
"""tools/amenazas.txt -> web/amenazas.json. Con --revisar CARPETA compara la tabla con los datos
del parche (carpeta build del paquete npm dotaconstants) y avisa de lo que ya no cuadra."""
import json, os, re, sys
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")


def load():
    out = {}
    for line in open(os.path.join(ROOT, "tools/amenazas.txt"), encoding="utf-8"):
        if line.strip() and not line.startswith("#"):
            hid, rest = line.split(":", 1)
            assert hid not in out, hid
            out[hid] = [[m[1], int(m[2]), m[3].strip()] for m in (re.match(r"\s*([a-z]+)([123]) (.+)", x) for x in rest.split(";"))]
    return out


def review(t, build):
    j = lambda f: json.load(open(os.path.join(build, f), encoding="utf-8"))
    ab, ha, H = j("abilities.json"), j("hero_abilities.json"), j("heroes.json")
    bad = [f"falta {h['localized_name']}" for i, h in H.items() if i not in t]
    for hid, tags in t.items():
        h = H[hid]
        mine = {}
        for a in ha[h["name"]]["abilities"]:
            if (ab.get(a) or {}).get("dname"):
                mine.setdefault(ab[a]["dname"], ab[a])
        for tag, _, name in tags:
            x, why = mine.get(name), ""
            if not x:
                why = "ya no existe"
            elif tag == "ctrl" and x.get("bkbpierce") == "Yes":
                why = "atraviesa BKB"
            elif tag == "dis" and x.get("dispellable") != "Yes":
                why = f"disipable: {x.get('dispellable')}"
            elif tag == "magia" and x.get("dmg_type") != "Magical":
                why = f"daño: {x.get('dmg_type')}"
            elif tag == "unit" and "Unit Target" not in str(x.get("behavior")):
                why = f"no es dirigida: {x.get('behavior')}"
            elif tag == "pas" and "Passive" not in str(x.get("behavior")):
                why = f"no es pasiva: {x.get('behavior')}"
            elif tag == "inv" and not re.search("invisib|visibility", x.get("desc") or "", re.I):
                why = "la descripción no dice invisible"
            if why:
                bad.append(f"{h['localized_name']} / {tag} {name}: {why}")
    return bad


if __name__ == "__main__":
    t = load()
    if "--revisar" in sys.argv:
        print("\n".join(review(t, sys.argv[-1])) or "Todo cuadra con los datos del parche.")
    else:
        json.dump(t, open(os.path.join(ROOT, "web/amenazas.json"), "w", encoding="utf-8"), ensure_ascii=False, separators=(",", ":"))
