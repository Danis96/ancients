import AppKit
import SwiftUI

func hex(_ v: UInt32) -> CGColor {
    CGColor(srgbRed: CGFloat((v >> 16) & 0xFF) / 255, green: CGFloat((v >> 8) & 0xFF) / 255, blue: CGFloat(v & 0xFF) / 255, alpha: 1)
}

let args = CommandLine.arguments
let outline = try OutlinePathParser.parse(try String(contentsOfFile: args[1], encoding: .utf8))
let outDir = args[2]
let size = 1024.0
let figureHeight = Double(args.count > 3 ? args[3] : "0.84")!
let lineBoost = Double(args.count > 4 ? args[4] : "5")!

func render(_ name: String, bg: UInt32, ink: UInt32) throws {
    let ctx = CGContext(data: nil, width: Int(size), height: Int(size), bitsPerComponent: 8, bytesPerRow: 0,
                        space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
    ctx.setFillColor(hex(bg)); ctx.fill(CGRect(x: 0, y: 0, width: size, height: size))
    let scale = size * figureHeight / Outline.height
    let w = outline.width * scale
    // flip: outline y grows down
    ctx.translateBy(x: (size - w) / 2, y: size - (size - size * figureHeight) / 2)
    ctx.scaleBy(x: scale, y: -scale)
    let path = outline.combined.cgPath
    ctx.addPath(path); ctx.setFillColor(hex(ink)); ctx.fillPath()
    ctx.addPath(path); ctx.setStrokeColor(hex(ink)); ctx.setLineWidth(lineBoost / scale); ctx.setLineJoin(.round); ctx.strokePath()
    let rep = NSBitmapImageRep(cgImage: ctx.makeImage()!)
    try rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: "\(outDir)/\(name).png"))
}
try render("AppIcon", bg: 0xDDF7EA, ink: 0x14231C)
try render("AppIcon-Dark", bg: 0x0E1A15, ink: 0xCFEFDF)
try render("AppIcon-Tinted", bg: 0x000000, ink: 0xFFFFFF)
