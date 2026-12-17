import Foundation
import UniformTypeIdentifiers

final class PhotoImporter: Sendable {
    @concurrent
    func importPhoto(
        from sourceURL: URL,
        photoURL: URL,
        thumbnailURL: URL,
        removeSource: Bool
    ) async -> Bool {
        defer {
            if removeSource {
                try? FileManager.default.removeItem(at: sourceURL)
            }
        }

        return ImageProcessor.processAndSave(
            sourceURL: sourceURL,
            photoURL: photoURL,
            thumbnailURL: thumbnailURL
        )
    }

    func importPhoto(
        from provider: NSItemProvider,
        photoURL: URL,
        thumbnailURL: URL
    ) async -> Bool {
        guard provider.hasItemConformingToTypeIdentifier(UTType.image.identifier) else {
            return false
        }

        return await withCheckedContinuation { continuation in
            provider.loadFileRepresentation(forTypeIdentifier: UTType.image.identifier) { url, _ in
                guard let url else {
                    continuation.resume(returning: false)
                    return
                }

                let isSuccess = ImageProcessor.processAndSave(
                    sourceURL: url,
                    photoURL: photoURL,
                    thumbnailURL: thumbnailURL
                )
                continuation.resume(returning: isSuccess)
            }
        }
    }
}
