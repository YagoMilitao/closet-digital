import Foundation

enum GarmentRepositoryError: Error, Equatable {
    case notFound
    case invalidRecord
    case storage
}

@MainActor
protocol GarmentRepository {
    func save(_ garment: Garment) throws
    func fetch(id: UUID) throws -> Garment?
    func fetchAll() throws -> [Garment]
    func archive(id: UUID) throws
    func delete(id: UUID) throws
}
