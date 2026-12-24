import CoreTransferable
import Foundation
import UniformTypeIdentifiers

struct LibraryPhoto: Transferable {
    let data: Data

    static var transferRepresentation: some TransferRepresentation {
        FileRepresentation(importedContentType: .image) { received in
            try Task.checkCancellation()
            return try read(from: received.file)
        }
    }

    static func read(from url: URL) throws -> LibraryPhoto {
        // The system owns this URL. Consume it only during the transfer callback.
        let limit = PhotoPreviewDecoder.maximumBytes
        let file = try FileHandle(forReadingFrom: url)
        defer { try? file.close() }
        guard try file.seekToEnd() <= UInt64(limit) else { throw PhotoImportError.tooLarge }
        try file.seek(toOffset: 0)
        guard let data = try file.read(upToCount: limit + 1) else { throw PhotoImportError.invalid }
        guard data.count <= limit else { throw PhotoImportError.tooLarge }
        return LibraryPhoto(data: data)
    }
}
