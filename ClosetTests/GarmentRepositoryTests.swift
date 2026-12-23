import Foundation
import SwiftData
import Testing
@testable import ClosetDigital

@MainActor
struct GarmentRepositoryTests {
    private func makeContainer(at url: URL? = nil) throws -> ModelContainer {
        let configuration: ModelConfiguration
        if let url {
            configuration = ModelConfiguration(url: url, cloudKitDatabase: .none)
        } else {
            configuration = ModelConfiguration(isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        }
        return try ModelContainer(for: StoredGarment.self, configurations: configuration)
    }

    private func sample(
        id: UUID = UUID(),
        category: GarmentCategory = .shirt,
        status: OwnershipStatus = .wishlist,
        updatedAt: Date = Date(timeIntervalSince1970: 2_000)
    ) throws -> Garment {
        try Garment(
            id: id, name: "Striped shirt", category: category, status: status,
            brand: "Example", model: "Classic", size: "M tall", sku: "00042", ean: "0012345678901",
            colors: ["Blue", "White"], tags: ["Casual", "Office"],
            seasons: ["Spring", "Summer"], occasions: ["Work", "Weekend"],
            sourceURL: #require(URL(string: "https://example.invalid/shirt")),
            createdAt: Date(timeIntervalSince1970: 1_000), updatedAt: updatedAt
        )
    }

    @Test func roundTripsEveryCategoryAndStatus() throws {
        let container = try makeContainer()
        let writer: any GarmentRepository = SwiftDataGarmentRepository(container: container)
        #expect(try writer.fetchAll().isEmpty)
        var expected: [Garment] = []
        for category in GarmentCategory.allCases {
            for status in [OwnershipStatus.owned, .wishlist, .archived] {
                let garment = try sample(category: category, status: status)
                try writer.save(garment)
                expected.append(garment)
            }
        }
        let reader: any GarmentRepository = SwiftDataGarmentRepository(container: container)
        let stored = try reader.fetchAll()
        #expect(stored.count == expected.count)
        for garment in expected {
            #expect(stored.contains(garment))
        }
    }

    @Test func savingSameIDReplacesFieldsAndClearsOptionals() throws {
        let container = try makeContainer()
        let repository: any GarmentRepository = SwiftDataGarmentRepository(container: container)
        let original = try sample()
        try repository.save(original)
        let replacement = try Garment(
            id: original.id, name: "Jeans", category: .pants,
            createdAt: original.createdAt, updatedAt: Date(timeIntervalSince1970: 3_000)
        )
        try repository.save(replacement)
        let reader = SwiftDataGarmentRepository(container: container)
        #expect(try reader.fetchAll() == [replacement])
    }

    @Test func archivingChangesOnlyStatusAndTimestampAndIsIdempotent() throws {
        let container = try makeContainer()
        let repository: any GarmentRepository = SwiftDataGarmentRepository(container: container)
        let original = try sample()
        try repository.save(original)
        try repository.archive(id: original.id)
        let archived = try #require(try repository.fetch(id: original.id))
        #expect(archived.updatedAt > original.updatedAt)
        let expected = try sample(id: original.id, status: .archived, updatedAt: archived.updatedAt)
        #expect(archived == expected)
        try repository.archive(id: original.id)
        let reader = SwiftDataGarmentRepository(container: container)
        #expect(try reader.fetchAll() == [archived])
    }

    @Test func deletionIsScopedAndMissingIDsAreExplicit() throws {
        let container = try makeContainer()
        let repository: any GarmentRepository = SwiftDataGarmentRepository(container: container)
        let removed = try sample()
        let retained = try sample()
        try repository.save(removed)
        try repository.save(retained)
        try repository.delete(id: removed.id)
        let reader = SwiftDataGarmentRepository(container: container)
        #expect(try reader.fetch(id: removed.id) == nil)
        #expect(try reader.fetchAll() == [retained])
        #expect(throws: GarmentRepositoryError.notFound) { try repository.archive(id: removed.id) }
        #expect(throws: GarmentRepositoryError.notFound) { try repository.delete(id: removed.id) }
    }

    @Test(arguments: ["category", "status", "name"])
    func malformedRecordIsNotSilentlyReplacedOrSkipped(field: String) throws {
        let container = try makeContainer()
        let context = ModelContext(container)
        let garment = try sample()
        let record = StoredGarment(garment: garment)
        switch field {
        case "category": record.category = "unknown-category"
        case "status": record.status = "unknown-status"
        default: record.name = "   "
        }
        context.insert(record)
        try context.save()
        let repository = SwiftDataGarmentRepository(container: container)
        #expect(throws: GarmentRepositoryError.invalidRecord) { try repository.fetch(id: garment.id) }
        #expect(throws: GarmentRepositoryError.invalidRecord) { try repository.fetchAll() }
    }

    @Test func failedSaveRollsBackBeforeNextSuccessfulWrite() throws {
        let container = try makeContainer()
        let original = try sample()
        try SwiftDataGarmentRepository(container: container).save(original)
        var failedContext: ModelContext?
        let repository = SwiftDataGarmentRepository(container: container) { context in
            if failedContext == nil {
                failedContext = context
                throw CocoaError(.fileWriteOutOfSpace)
            }
            try context.save()
        }
        #expect(throws: GarmentRepositoryError.storage) { try repository.archive(id: original.id) }
        #expect(failedContext?.hasChanges == false)
        #expect(try repository.fetch(id: original.id) == original)
        let another = try sample()
        try repository.save(another)
        let reader = SwiftDataGarmentRepository(container: container)
        #expect(try reader.fetch(id: original.id) == original)
        #expect(try reader.fetch(id: another.id) == another)
    }

    @Test func survivesReopeningTemporaryStore() throws {
        let directory = URL.temporaryDirectory.appending(path: UUID().uuidString)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }
        let url = directory.appending(path: "Synthetic.store")
        let original = try sample()
        try autoreleasepool {
            let writer = SwiftDataGarmentRepository(container: try makeContainer(at: url))
            try writer.save(original)
        }
        let reader = SwiftDataGarmentRepository(container: try makeContainer(at: url))
        #expect(try reader.fetch(id: original.id) == original)
    }
}
