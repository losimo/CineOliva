// SPDX-License-Identifier: CC-BY-SA-4.0
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
//
// Genera docs/social/social-preview.png (1280x640), la imatge que GitHub mostra
// quan es comparteix l'enllaç del repositori. Des de l'arrel del repositori:
//   swift docs/social/make-social-preview.swift
// i després: GitHub → Settings → General → Social preview → Edit → Upload an image.

import AppKit

let W = 1280, H = 640
let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let icon = NSImage(contentsOf: root.appendingPathComponent("macos/Resources/AppIcon.icns"))!
let shot = NSImage(contentsOf: root.appendingPathComponent("docs/captures/en.png"))!

let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: W, pixelsHigh: H, bitsPerSample: 8,
                           samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
                           colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
rep.size = NSSize(width: W, height: H)   // 1 punt = 1 píxel
NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
let ctx = NSGraphicsContext.current!.cgContext
// Coordenades amb l'origen a dalt a l'esquerra, com en un document
ctx.translateBy(x: 0, y: CGFloat(H)); ctx.scaleBy(x: 1, y: -1)
NSGraphicsContext.current = NSGraphicsContext(cgContext: ctx, flipped: true)

func rgb(_ r: Int, _ g: Int, _ b: Int, _ a: CGFloat = 1) -> NSColor {
    NSColor(srgbRed: CGFloat(r) / 255, green: CGFloat(g) / 255, blue: CGFloat(b) / 255, alpha: a)
}
let red = rgb(220, 46, 42)

// Fons fosc amb una lluentor vermella darrere la captura
NSGradient(starting: rgb(28, 30, 36), ending: rgb(14, 15, 18))!
    .draw(in: NSRect(x: 0, y: 0, width: W, height: H), angle: -90)
NSGradient(colors: [red.withAlphaComponent(0.42), red.withAlphaComponent(0)])!
    .draw(fromCenter: NSPoint(x: 960, y: 330), radius: 0, toCenter: NSPoint(x: 960, y: 330), radius: 520, options: [])

// Captura de l'app, amb cantonades arrodonides i ombra
let sw: CGFloat = 640, sh = sw * shot.size.height / shot.size.width
let sr = NSRect(x: 600, y: (CGFloat(H) - sh) / 2 + 10, width: sw, height: sh)
NSGraphicsContext.saveGraphicsState()
let shadow = NSShadow(); shadow.shadowColor = NSColor.black.withAlphaComponent(0.6)
shadow.shadowBlurRadius = 40; shadow.shadowOffset = NSSize(width: 0, height: -14); shadow.set()
NSColor.black.setFill(); NSBezierPath(roundedRect: sr, xRadius: 12, yRadius: 12).fill()
NSGraphicsContext.restoreGraphicsState()
NSGraphicsContext.saveGraphicsState()
NSBezierPath(roundedRect: sr, xRadius: 12, yRadius: 12).addClip()
shot.draw(in: sr, from: .zero, operation: .sourceOver, fraction: 1, respectFlipped: true, hints: nil)
NSGraphicsContext.restoreGraphicsState()
rgb(255, 255, 255, 0.12).setStroke()
let border = NSBezierPath(roundedRect: sr.insetBy(dx: 0.5, dy: 0.5), xRadius: 12, yRadius: 12); border.lineWidth = 1; border.stroke()

// Text de l'esquerra
func text(_ s: String, _ font: NSFont, _ color: NSColor, _ rect: NSRect, spacing: CGFloat = 0) {
    let p = NSMutableParagraphStyle(); p.lineSpacing = spacing
    (s as NSString).draw(with: rect, options: [.usesLineFragmentOrigin],
                         attributes: [.font: font, .foregroundColor: color, .paragraphStyle: p])
}
let x: CGFloat = 64
icon.draw(in: NSRect(x: x - 10, y: 104, width: 128, height: 128), from: .zero, operation: .sourceOver,
          fraction: 1, respectFlipped: true, hints: nil)
text("CineOliva", .systemFont(ofSize: 74, weight: .heavy), .white, NSRect(x: x, y: 240, width: 520, height: 90))
text("Download many videos at once", .systemFont(ofSize: 32, weight: .semibold), .white,
     NSRect(x: x, y: 332, width: 520, height: 44))
text("YouTube and 1,800+ sites. Paste the links, tick Video or Audio, press Download.",
     .systemFont(ofSize: 21, weight: .regular), rgb(184, 188, 198), NSRect(x: x, y: 386, width: 500, height: 70), spacing: 4)

// Etiquetes a baix
var cx = x
for (label, filled) in [("Windows 11", false), ("macOS", false), ("18 languages", false), ("Free · GPL-3.0", true)] {
    let f = NSFont.systemFont(ofSize: 17, weight: .semibold)
    let w = (label as NSString).size(withAttributes: [.font: f]).width + 28
    let r = NSRect(x: cx, y: 482, width: w, height: 34)
    let path = NSBezierPath(roundedRect: r, xRadius: 17, yRadius: 17)
    if filled { red.setFill(); path.fill() } else {
        rgb(255, 255, 255, 0.08).setFill(); path.fill()
        rgb(255, 255, 255, 0.22).setStroke(); path.lineWidth = 1; path.stroke()
    }
    text(label, f, .white, NSRect(x: cx + 14, y: 488, width: w, height: 24))
    cx += w + 10
}

NSGraphicsContext.current = nil
let out = root.appendingPathComponent("docs/social/social-preview.png")
try! rep.representation(using: .png, properties: [:])!.write(to: out)
print("Fet: \(out.path) (\(W)x\(H))")
