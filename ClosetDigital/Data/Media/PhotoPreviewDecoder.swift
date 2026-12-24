import ImageIO
import UIKit
import UniformTypeIdentifiers

enum PhotoImportError: Error {
    case invalid, tooLarge, unavailable, denied, cameraUnavailable
}

enum PhotoPreviewDecoder {
    static let maximumBytes = 32 * 1024 * 1024

    static func decode(_ data: Data) async throws -> UIImage {
        guard data.count <= maximumBytes else { throw PhotoImportError.tooLarge }
        guard let source = CGImageSourceCreateWithData(data as CFData, nil),
              let type = CGImageSourceGetType(source),
              UTType(type as String)?.conforms(to: .image) == true,
              let properties = CGImageSourceCopyPropertiesAtIndex(source, 0, nil) as? [CFString: Any],
              let width = properties[kCGImagePropertyPixelWidth] as? Int,
              let height = properties[kCGImagePropertyPixelHeight] as? Int,
              width > 0, height > 0 else { throw PhotoImportError.invalid }
        // Check dimensions before decoding, including highly compressed images.
        guard width <= 80_000_000 / height else { throw PhotoImportError.tooLarge }
        try Task.checkCancellation()
        let options: [CFString: Any] = [
            kCGImageSourceCreateThumbnailFromImageAlways: true,
            kCGImageSourceCreateThumbnailWithTransform: true,
            kCGImageSourceThumbnailMaxPixelSize: 1536,
            kCGImageSourceShouldCacheImmediately: true
        ]
        guard let image = CGImageSourceCreateThumbnailAtIndex(source, 0, options as CFDictionary),
              CGImageSourceGetStatusAtIndex(source, 0) == .statusComplete else {
            throw PhotoImportError.invalid
        }
        return UIImage(cgImage: image)
    }
}
