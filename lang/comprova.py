#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Comprova les traduccions de lang/*.strings:
#  - que hi hagi tots els textos que fa servir l'app (i cap de sobrant),
#  - que cada traducció tingui els mateixos valors %@ que l'original.
# Ús:  python3 lang/comprova.py
import glob, os, re, sys

arrel = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
codi = set()
for f in glob.glob(os.path.join(arrel, 'macos/Sources/Descarregador/*.swift')):
    codi |= set(re.findall(r'\bL\("((?:[^"\\]|\\.)*)"', open(f, encoding='utf-8').read()))
codi.add('Descarregador de vídeos')   # L(AppInfo.name)

linia = re.compile(r'^"((?:[^"\\]|\\.)*)"\s*=\s*"((?:[^"\\]|\\.)*)";\s*$')
valors = lambda s: sorted(re.findall(r'%(?:\d\$)?@', s))
errors = 0
for f in sorted(glob.glob(os.path.join(arrel, 'lang/*.strings'))):
    idioma = os.path.basename(f)[:-8]
    trad = {}
    text = re.sub(r'/\*.*?\*/', '', open(f, encoding='utf-8').read(), flags=re.S)
    for n, l in enumerate(text.splitlines(), 1):
        if not l.strip():
            continue
        m = linia.match(l)
        if not m:
            print(f'{idioma}: línia mal formada: {l[:70]}'); errors += 1; continue
        trad[m.group(1)] = m.group(2)
    for k in sorted(codi - trad.keys()):
        print(f'{idioma}: falta "{k}"'); errors += 1
    for k in sorted(trad.keys() - codi):
        print(f'{idioma}: sobra "{k}" (l\'app ja no el fa servir)'); errors += 1
    for k, v in trad.items():
        if k in codi and valors(k) != valors(v):
            print(f'{idioma}: "{k}" i "{v}" no tenen els mateixos %@'); errors += 1
    print(f'{idioma}: {len(trad)} textos')
print('Tot correcte.' if not errors else f'{errors} problemes.')
sys.exit(1 if errors else 0)
