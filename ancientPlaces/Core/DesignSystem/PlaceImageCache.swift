//
//  PlaceImageCache.swift
//  ancientPlaces
//

import UIKit

/// Decodes bundled photos off the main thread at the size they are shown.
/// The photos are 3840 px JPEGs; decoding them full size for a 22 pt thumbnail stalls scrolling.
actor PlaceImageCache {
    static let shared = PlaceImageCache()

    /// `NSCache` is thread-safe, so the synchronous lookup below can read it from any isolation.
    nonisolated(unsafe) private let cache = NSCache<NSString, UIImage>()

    init() {
        cache.countLimit = 200
    }

    /// An already decoded image, or `nil` when it still has to be decoded.
    nonisolated func cachedImage(named name: String, maxPixelSize: CGFloat) -> UIImage? {
        cache.object(forKey: Self.key(name, maxPixelSize))
    }

    /// The asset scaled down so its longest side is at most `maxPixelSize`, decoded and ready to draw.
    func image(named name: String, maxPixelSize: CGFloat) async -> UIImage? {
        let key = Self.key(name, maxPixelSize)
        if let cached = cache.object(forKey: key) { return cached }
        guard let source = UIImage(named: name) else { return nil }

        let pixelWidth = source.size.width * source.scale
        let pixelHeight = source.size.height * source.scale
        let ratio = min(maxPixelSize / max(pixelWidth, pixelHeight, 1), 1)
        let target = CGSize(width: (pixelWidth * ratio).rounded(), height: (pixelHeight * ratio).rounded())

        let decoded = await source.byPreparingThumbnail(ofSize: target) ?? source
        cache.setObject(decoded, forKey: key)
        return decoded
    }

    private static func key(_ name: String, _ maxPixelSize: CGFloat) -> NSString {
        "\(name)@\(Int(maxPixelSize))" as NSString
    }
}
