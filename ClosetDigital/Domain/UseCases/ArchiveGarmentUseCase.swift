import Foundation

@MainActor
struct ArchiveGarmentUseCase {
    let repository: any GarmentRepository

    func callAsFunction(id: UUID) throws {
        try repository.archive(id: id)
    }
}
