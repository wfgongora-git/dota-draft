#!/usr/bin/env python3
"""tools/posiciones.txt -> web/posiciones.json. Avisa si una línea común entre profesionales
(tools/lineas_pro.csv: id,línea,partidas; 1 safe, 2 mid, 3 off) no está cubierta por las posiciones."""
import collections, json, os
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
pos = {}
for line in open("tools/posiciones.txt", encoding="utf-8"):
    if not line.startswith("#"):
        for x in line.split():
            h, p = x.split(":")
            assert h not in pos, h
            pos[h] = [int(c) for c in p]
lanes = collections.defaultdict(dict)
for x in open("tools/lineas_pro.csv").read().split():
    h, lane, n = x.split(",")
    lanes[h][int(lane)] = int(n)
for h, d in lanes.items():
    total = sum(d.values())
    for lane, n in d.items():
        if total >= 20 and n / total >= .25 and not set(pos[h]) & {1: {1, 5}, 2: {2}, 3: {3, 4}}[lane]:
            print(f"héroe {h}: {n} de {total} en línea {lane}, pero tiene {pos[h]}")
json.dump(pos, open("web/posiciones.json", "w"), separators=(",", ":"))
print(len(pos), "héroes")
