import Testing
import UIKit
@testable import ClosetDigital

@MainActor
struct GarmentPhotoViewModelTests {
    private func sample() throws -> Data {
        let image = UIGraphicsImageRenderer(size: CGSize(width: 16, height: 8)).image { context in
            UIColor.blue.setFill()
            context.fill(CGRect(x: 0, y: 0, width: 16, height: 8))
        }
        return try #require(image.pngData())
    }

    @Test func preservesPreviewOnCancelAndFailure() async throws {
        let model = GarmentPhotoViewModel()
        let data = try sample()
        await model.load { data }.value
        let original = try #require(model.preview)
        await model.load { nil }.value
        #expect(model.error == nil)
        #expect(model.preview === original)
        await model.load { Data([1, 2]) }.value
        #expect(model.error == .invalid)
        #expect(model.preview === original)
        await model.load { throw URLError(.notConnectedToInternet) }.value
        #expect(model.error == .unavailable)
        #expect(model.preview === original)
        #expect(!model.isLoading)
    }

    @Test func ignoresObsoleteImports() async throws {
        let model = GarmentPhotoViewModel()
        let data = try sample()
        let (started, signal) = AsyncStream<CheckedContinuation<Data?, Never>>.makeStream()
        let obsolete = model.load {
            await withCheckedContinuation { continuation in
                signal.yield(continuation)
                signal.finish()
            }
        }
        var iterator = started.makeAsyncIterator()
        let delayed = await iterator.next()
        let current = model.load { Data() }
        await current.value
        delayed?.resume(returning: data)
        await obsolete.value
        #expect(model.preview == nil)
        #expect(model.error == .invalid)
        let cancelled = model.load { data }
        model.cancel()
        await cancelled.value
        #expect(model.preview == nil)
        #expect(!model.isLoading)
    }

    @Test func rejectsOversizeInput() async {
        let model = GarmentPhotoViewModel()
        await model.load { Data(count: 33 * 1024 * 1024) }.value
        #expect(model.error == .tooLarge)
        #expect(model.preview == nil)
    }

    @Test func libraryTransferChecksSizeBeforeDecoding() throws {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let data = try sample()
        try data.write(to: url)
        defer { try? FileManager.default.removeItem(at: url) }
        #expect(try LibraryPhoto.read(from: url).data == data)
        let handle = try FileHandle(forWritingTo: url)
        defer { try? handle.close() }
        try handle.truncate(atOffset: 33 * 1024 * 1024)
        #expect(throws: PhotoImportError.tooLarge) {
            try LibraryPhoto.read(from: url)
        }
    }

    @Test func cameraFallback() async {
        let denied = GarmentPhotoViewModel(cameraAccess: { .denied })
        #expect(await denied.requestCamera() == false)
        #expect(denied.error == .denied)
        let missing = GarmentPhotoViewModel(cameraAccess: { .unavailable })
        #expect(await missing.requestCamera() == false)
        #expect(missing.error == .cameraUnavailable)
        let allowed = GarmentPhotoViewModel(cameraAccess: { .allowed })
        #expect(await allowed.requestCamera())
        #expect(allowed.error == nil)
    }
}
