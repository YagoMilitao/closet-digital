import Foundation
import SwiftData

@MainActor
final class SwiftDataGarmentRepository: GarmentRepository {
    private let container: ModelContainer
    private let saveContext: (ModelContext) throws -> Void

    init(
        container: ModelContainer,
        saveContext: @escaping (ModelContext) throws -> Void = { try $0.save() }
    ) {
        self.container = container
        self.saveContext = saveContext
    }

    func save(_ garment: Garment) throws {
        try perform { context in
            if let record = try record(id: garment.id, in: context) {
                record.update(from: garment)
            } else {
                context.insert(StoredGarment(garment: garment))
            }
        }
    }

    func fetch(id: UUID) throws -> Garment? {
        try perform { context in
            try record(id: id, in: context)?.garment()
        }
    }

    func fetchAll() throws -> [Garment] {
        try perform { context in
            try context.fetch(FetchDescriptor<StoredGarment>()).map { try $0.garment() }
        }
    }

    func archive(id: UUID) throws {
        try perform { context in
            guard let record = try record(id: id, in: context) else {
                throw GarmentRepositoryError.notFound
            }
            guard try record.garment().status != .archived else { return }
            record.status = OwnershipStatus.archived.storageCode
            record.updatedAt = .now
        }
    }

    func delete(id: UUID) throws {
        try perform { context in
            guard let record = try record(id: id, in: context) else {
                throw GarmentRepositoryError.notFound
            }
            context.delete(record)
        }
    }

    private func record(id: UUID, in context: ModelContext) throws -> StoredGarment? {
        var request = FetchDescriptor<StoredGarment>(predicate: #Predicate { $0.id == id })
        request.fetchLimit = 1
        return try context.fetch(request).first
    }

    // Each operation owns its changes so rollback cannot discard unrelated edits.
    private func perform<T>(_ operation: (ModelContext) throws -> T) throws -> T {
        let context = ModelContext(container)
        context.autosaveEnabled = false
        do {
            let result = try operation(context)
            if context.hasChanges {
                try saveContext(context)
            }
            return result
        } catch {
            context.rollback()
            throw error as? GarmentRepositoryError ?? .storage
        }
    }
}
