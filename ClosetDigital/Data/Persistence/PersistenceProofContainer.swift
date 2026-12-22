#if DEBUG
import Foundation
import SwiftData

@MainActor
enum PersistenceProofContainer {
    static func make(storeID: UUID? = nil) throws -> ModelContainer {
        let configuration: ModelConfiguration
        if let storeID {
            let directory = URL.applicationSupportDirectory.appending(path: "PersistenceProof")
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            let url = directory.appending(path: "\(storeID.uuidString).store")
            configuration = ModelConfiguration(url: url, cloudKitDatabase: .none)
        } else {
            configuration = ModelConfiguration(isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        }
        return try ModelContainer(for: GarmentRecord.self, configurations: configuration)
    }

    @discardableResult
    static func saveSample(in context: ModelContext) throws -> UUID {
        let sample = GarmentRecord(name: "Blue T-Shirt")
        context.insert(sample)
        do {
            try context.save()
            return sample.id
        } catch {
            context.rollback()
            throw error
        }
    }
}
#endif
