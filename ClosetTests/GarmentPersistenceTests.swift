#if DEBUG
import Foundation
import SwiftData
import Testing
@testable import ClosetDigital

@MainActor
struct GarmentPersistenceTests {
    @Test func savesSampleInMemory() throws {
        let container = try PersistenceProofContainer.make()
        let request = FetchDescriptor<GarmentRecord>()
        #expect(try container.mainContext.fetchCount(request) == 0)
        let id = try PersistenceProofContainer.saveSample(in: container.mainContext)
        let reader = ModelContext(container)
        let records = try reader.fetch(request)
        #expect(records.count == 1)
        #expect(records.first?.id == id)
        #expect(records.first?.name == "Blue T-Shirt")
    }
}
#endif
