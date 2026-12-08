//
//  MockMapSnapshotService.swift
//  ancientPlaces
//

import MapKit
import UIKit

/// No network: answers with a flat image, nothing, or an error.
struct MockMapSnapshotService: MapSnapshotService {
    enum Behavior: Sendable {
        case image
        case none
        case failure(AppError)
    }

    let behavior: Behavior

    init(behavior: Behavior = .image) {
        self.behavior = behavior
    }

    @MainActor
    func snapshot(of region: MKCoordinateRegion, size: MapSnapshotSize) async throws -> UIImage? {
        switch behavior {
        case .image:
            let format = UIGraphicsImageRendererFormat()
            format.scale = size.displayScale
            return UIGraphicsImageRenderer(size: CGSize(width: size.width, height: size.height), format: format)
                .image { context in
                    (size.isDark ? UIColor.darkGray : UIColor.systemGray5).setFill()
                    context.fill(context.format.bounds)
                }
        case .none:
            return nil
        case .failure(let error):
            throw error
        }
    }
}
