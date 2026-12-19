#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
"""Genera Resources/AppIcon.icns (quadrat arrodonit vermell amb fletxa de descàrrega). Sense dependències."""
import math, os, struct, subprocess, sys, tempfile, zlib

def png(n, margin):
    rows = []
    for y in range(n):
        row = bytearray([0])
        for x in range(n):
            # coordenades dins de l'àrea útil (amb el marge habitual de les icones de macOS)
            u = ((x + .5) / n - margin) / (1 - 2 * margin)
            v = ((y + .5) / n - margin) / (1 - 2 * margin)
            r = .2
            dx = max(abs(u - .5) - (.5 - r), 0); dy = max(abs(v - .5) - (.5 - r), 0)
            if not (0 <= u <= 1 and 0 <= v <= 1) or math.hypot(dx, dy) > r:
                row += bytes([0, 0, 0, 0]); continue
            g = int(30 * v)                       # degradat suau de dalt a baix
            col = (232 - g, 52 - g // 2, 48 - g // 2)
            shaft = abs(u - .5) < .08 and .2 < v < .55
            head = .45 <= v <= .7 and abs(u - .5) <= (.7 - v) * 1.1
            bar = .76 < v < .84 and .24 < u < .76
            if shaft or head or bar: col = (255, 255, 255)
            row += bytes(col + (255,))
        rows.append(bytes(row))
    def chunk(t, d): return struct.pack('>I', len(d)) + t + d + struct.pack('>I', zlib.crc32(t + d) & 0xffffffff)
    return (b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', n, n, 8, 6, 0, 0, 0))
            + chunk(b'IDAT', zlib.compress(b''.join(rows), 9)) + chunk(b'IEND', b''))

out = sys.argv[1] if len(sys.argv) > 1 else 'Resources/AppIcon.icns'
with tempfile.TemporaryDirectory() as t:
    iconset = os.path.join(t, 'AppIcon.iconset'); os.mkdir(iconset)
    for base in (16, 32, 128, 256, 512):
        for scale in (1, 2):
            n = base * scale
            name = f'icon_{base}x{base}{"@2x" if scale == 2 else ""}.png'
            open(os.path.join(iconset, name), 'wb').write(png(n, .09))
    subprocess.run(['iconutil', '-c', 'icns', iconset, '-o', out], check=True)
print('Creat', out)
