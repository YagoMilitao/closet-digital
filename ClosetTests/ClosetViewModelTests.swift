import Foundation
import SwiftData
import Testing
@testable import ClosetDigital

@MainActor
struct ClosetViewModelTests {
    @Test func refreshShowsOnlyOwnedGarmentsAndReplacesEditedCards() throws {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        let container = try ModelContainer(for: StoredGarment.self, configurations: configuration)
        let repository = SwiftDataGarmentRepository(container: container)
        let model = ClosetViewModel(fetchGarments: FetchGarmentsUseCase(repository: repository))
        #expect(model.state == .loading)
        model.load()
        #expect(model.state == .empty)

        let shirt = try Garment(name: "White shirt", category: .shirt)
        try repository.save(shirt)
        try repository.save(Garment(name: "Future", category: .pants, status: .wishlist))
        try repository.save(Garment(name: "Old", category: .pants, status: .archived))
        model.load()
        #expect(model.state == .ready([shirt]))

        let edited = try Garment(id: shirt.id, name: "Blue shirt", category: .shirt)
        try repository.save(edited)
        model.load()
        #expect(model.state == .ready([edited]))
    }

    @Test func failedReadCanBeRetried() {
        let repository = ClosetReadStub()
        let model = ClosetViewModel(fetchGarments: FetchGarmentsUseCase(repository: repository))
        model.load()
        #expect(model.state == .failed)
        repository.shouldFail = false
        model.load()
        #expect(model.state == .empty)
    }
}

@MainActor
private final class ClosetReadStub: GarmentRepository {
    var shouldFail = true

    func fetchAll() throws -> [Garment] {
        if shouldFail { throw GarmentRepositoryError.storage }
        return []
    }

    func save(_ garment: Garment) throws { Issue.record("Unexpected save") }
    func fetch(id: UUID) throws -> Garment? { throw GarmentRepositoryError.notFound }
    func archive(id: UUID) throws { Issue.record("Unexpected archive") }
    func delete(id: UUID) throws { Issue.record("Unexpected delete") }
}
