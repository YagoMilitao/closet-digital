import Foundation
import Testing
@testable import ClosetDigital

@MainActor
final class FormRepositorySpy: GarmentRepository {
    var items: [UUID: Garment] = [:]
    var failSave = false

    func save(_ garment: Garment) throws {
        if failSave { throw GarmentRepositoryError.storage }
        items[garment.id] = garment
    }

    func fetch(id: UUID) throws -> Garment? { items[id] }
    func fetchAll() throws -> [Garment] { Array(items.values) }
    func archive(id: UUID) throws { Issue.record("Unexpected archive") }
    func delete(id: UUID) throws { Issue.record("Unexpected deletion") }
}

@MainActor
struct SaveGarmentUseCaseTests {
    @Test func editPreservesStoredMetadataAndIdentity() throws {
        let repository = FormRepositorySpy()
        let created = Date(timeIntervalSince1970: 10)
        let now = Date(timeIntervalSince1970: 20)
        let original = try Garment(
            name: "Coat", category: .outerwear, status: .wishlist, brand: "Example",
            sku: "0001", ean: "00123", tags: ["Warm"],
            sourceURL: URL(string: "https://example.invalid/coat"), createdAt: created
        )
        try repository.save(original)
        let save = SaveGarmentUseCase(repository: repository, now: { now })
        try save(id: original.id, name: " Jacket ", category: .outerwear)
        let expected = try Garment(
            id: original.id, name: "Jacket", category: .outerwear, status: original.status,
            sku: original.sku, ean: original.ean, tags: original.tags, sourceURL: original.sourceURL,
            createdAt: created, updatedAt: now
        )
        #expect(try repository.fetchAll() == [expected])
    }

    @Test func editingMissingRecordCannotInsertIt() {
        let repository = FormRepositorySpy()
        let save = SaveGarmentUseCase(repository: repository)
        #expect(throws: GarmentRepositoryError.notFound) {
            try save(id: UUID(), name: "Coat", category: .outerwear)
        }
        #expect(repository.items.isEmpty)
    }
}
