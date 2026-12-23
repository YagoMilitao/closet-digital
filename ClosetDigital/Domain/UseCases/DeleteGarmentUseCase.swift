import Foundation

@MainActor
struct DeleteGarmentUseCase {
    let repository: any GarmentRepository

    func callAsFunction(id: UUID) throws {
        try repository.delete(id: id)
    }
}
