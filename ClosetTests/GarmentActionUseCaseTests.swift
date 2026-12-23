import Foundation
import SwiftData
import Testing
@testable import ClosetDigital

@MainActor
struct GarmentActionUseCaseTests {
    private func makeRepository() throws -> any GarmentRepository {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        let container = try ModelContainer(for: StoredGarment.self, configurations: configuration)
        return SwiftDataGarmentRepository(container: container)
    }

    @Test func archivePreservesRecordAndDeleteRemovesOnlySelectedItem() throws {
        let repository = try makeRepository()
        let glasses = try Garment(name: "Glasses", category: .eyewear)
        let shirt = try Garment(name: "Shirt", category: .shirt)
        try repository.save(glasses)
        try repository.save(shirt)

        let archive = ArchiveGarmentUseCase(repository: repository)
        try archive(id: glasses.id)
        let archived = try #require(try repository.fetch(id: glasses.id))
        #expect(archived.status == .archived)
        #expect(archived.id == glasses.id)
        #expect(try repository.fetch(id: shirt.id) == shirt)

        let delete = DeleteGarmentUseCase(repository: repository)
        try delete(id: shirt.id)
        #expect(try repository.fetch(id: shirt.id) == nil)
        #expect(try repository.fetchAll() == [archived])
    }

    @Test func missingGarmentErrorsReachCaller() throws {
        let repository = try makeRepository()
        let archive = ArchiveGarmentUseCase(repository: repository)
        let delete = DeleteGarmentUseCase(repository: repository)
        let missingID = UUID()
        #expect(throws: GarmentRepositoryError.notFound) {
            try archive(id: missingID)
        }
        #expect(throws: GarmentRepositoryError.notFound) {
            try delete(id: missingID)
        }
    }
}
