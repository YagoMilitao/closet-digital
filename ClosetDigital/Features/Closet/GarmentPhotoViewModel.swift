import Observation
import UIKit

enum CameraAccess {
    case allowed, denied, unavailable
}

@MainActor
@Observable
final class GarmentPhotoViewModel {
    private(set) var preview: UIImage?
    private(set) var isLoading = false
    private(set) var error: PhotoImportError?
    private let cameraAccess: @MainActor () async -> CameraAccess
    @ObservationIgnored private var pending: Task<Void, Never>?

    init(cameraAccess: @escaping @MainActor () async -> CameraAccess = CameraPicker.authorization) {
        self.cameraAccess = cameraAccess
    }

    func requestCamera() async -> Bool {
        cancel()
        error = nil
        let access = await cameraAccess()
        guard !Task.isCancelled else { return false }
        switch access {
        case .allowed: return true
        case .denied: error = .denied
        case .unavailable: error = .cameraUnavailable
        }
        return false
    }

    @discardableResult
    func load(_ source: @escaping @Sendable () async throws -> Data?) -> Task<Void, Never> {
        cancel()
        error = nil
        isLoading = true
        let task = Task { [weak self] in
            defer {
                // An older selection must never clear a newer selection's loading state.
                if !Task.isCancelled {
                    self?.isLoading = false
                    self?.pending = nil
                }
            }
            do {
                try Task.checkCancellation()
                guard let data = try await source() else { return }
                try Task.checkCancellation()
                let image = try await PhotoPreviewDecoder.decode(data)
                try Task.checkCancellation()
                self?.preview = image
            } catch is CancellationError {
                return
            } catch {
                guard !Task.isCancelled else { return }
                self?.error = error as? PhotoImportError ?? .unavailable
            }
        }
        pending = task
        return task
    }

    func cancel() {
        pending?.cancel()
        pending = nil
        isLoading = false
    }
}
