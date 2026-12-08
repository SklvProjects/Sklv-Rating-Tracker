import Foundation
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers

extension PhotoImporter {
    nonisolated enum ImageProcessor {
        private enum Metrics {
            static let maxPhotoPixelSize = 2048
            static let thumbnailPixelSize = 192
            static let photoCompressionQuality: CGFloat = 0.8
            static let thumbnailCompressionQuality: CGFloat = 0.85
        }

        static func processAndSave(sourceURL: URL, photoURL: URL, thumbnailURL: URL) -> Bool {
            guard
                let photo = makeDownsampledImage(at: sourceURL, maxPixelSize: Metrics.maxPhotoPixelSize),
                let thumbnail = makeSquareThumbnail(from: photo, pixelSize: Metrics.thumbnailPixelSize)
            else {
                return false
            }

            guard
                writeJPEG(photo, to: photoURL, quality: Metrics.photoCompressionQuality),
                writeJPEG(thumbnail, to: thumbnailURL, quality: Metrics.thumbnailCompressionQuality)
            else {
                return false
            }

            return true
        }

        private static func makeDownsampledImage(at url: URL, maxPixelSize: Int) -> CGImage? {
            let sourceOptions: [CFString: Any] = [kCGImageSourceShouldCache: false]

            guard
                let source = CGImageSourceCreateWithURL(url as CFURL, sourceOptions as CFDictionary)
            else {
                return nil
            }

            let downsampleOptions: [CFString: Any] = [
                kCGImageSourceCreateThumbnailFromImageAlways: true,
                kCGImageSourceShouldCacheImmediately: true,
                kCGImageSourceCreateThumbnailWithTransform: true,
                kCGImageSourceThumbnailMaxPixelSize: maxPixelSize
            ]

            return CGImageSourceCreateThumbnailAtIndex(source, 0, downsampleOptions as CFDictionary)
        }

        private static func makeSquareThumbnail(from image: CGImage, pixelSize: Int) -> CGImage? {
            let width = image.width
            let height = image.height
            let side = min(width, height)
            let cropRect = CGRect(
                x: (width - side) / 2,
                y: (height - side) / 2,
                width: side,
                height: side
            )

            guard
                let cropped = image.cropping(to: cropRect),
                let colorSpace = CGColorSpace(name: CGColorSpace.sRGB),
                let context = CGContext(
                    data: nil,
                    width: pixelSize,
                    height: pixelSize,
                    bitsPerComponent: 8,
                    bytesPerRow: 0,
                    space: colorSpace,
                    bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)
            else {
                return nil
            }

            context.interpolationQuality = .high
            context.draw(cropped, in: CGRect(x: 0, y: 0, width: pixelSize, height: pixelSize))

            return context.makeImage()
        }

        private static func writeJPEG(_ image: CGImage, to url: URL, quality: CGFloat) -> Bool {
            guard let destination = CGImageDestinationCreateWithURL(
                url as CFURL,
                UTType.jpeg.identifier as CFString,
                1,
                nil
            ) else {
                return false
            }

            let options: [CFString: Any] = [kCGImageDestinationLossyCompressionQuality: quality]
            CGImageDestinationAddImage(destination, image, options as CFDictionary)
            return CGImageDestinationFinalize(destination)
        }
    }
}
