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
        let model = makeModel(repository)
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

    private func makeModel(_ repository: any GarmentRepository) -> ClosetViewModel {
        ClosetViewModel(
            fetchGarments: FetchGarmentsUseCase(repository: repository),
            archiveGarment: ArchiveGarmentUseCase(repository: repository),
            deleteGarment: DeleteGarmentUseCase(repository: repository)
        )
    }

    @Test func searchCombinesWithCategoryWithoutLosingDetail() throws {
        let repository = ClosetReadStub()
        repository.shouldFail = false
        let glasses = try Garment(name: "Óculos", category: .eyewear, brand: "Café", model: "Sól")
        let shirt = try Garment(name: "Shirt", category: .shirt)
        repository.items = [glasses, shirt]
        let model = makeModel(repository)
        model.load()
        for query in ["  OCULOS ", "cafe", "SOL"] {
            model.searchText = query
            #expect(model.visibleGarments == [glasses])
        }
        model.selectedCategory = .shirt
        #expect(model.visibleGarments.isEmpty)
        #expect(model.garment(id: glasses.id) == glasses)
        model.searchText = " "
        #expect(model.visibleGarments == [shirt])
        model.selectedCategory = nil
        #expect(model.visibleGarments.count == 2)
    }

    @Test func failedActionsPreserveDetailAndRetryRemovesOnlySelectedItem() throws {
        let repository = ClosetReadStub()
        let first = try Garment(name: "Hat", category: .headwear)
        let second = try Garment(name: "Hat", category: .headwear)
        repository.items = [first, second]
        repository.shouldFail = false
        let model = makeModel(repository)
        model.load()
        repository.shouldFail = true
        #expect(throws: GarmentRepositoryError.storage) { try model.archive(id: first.id) }
        #expect(throws: GarmentRepositoryError.storage) { try model.delete(id: second.id) }
        #expect(model.visibleGarments.count == 2)
        repository.shouldFail = false
        try model.archive(id: first.id)
        #expect(model.visibleGarments == [second])
        try model.delete(id: second.id)
        #expect(model.state == .empty)
    }

    @Test func failedReadCanBeRetried() {
        let repository = ClosetReadStub()
        let model = makeModel(repository)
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
    var items: [Garment] = []

    func fetchAll() throws -> [Garment] {
        if shouldFail { throw GarmentRepositoryError.storage }
        return items
    }

    private func remove(_ id: UUID) throws {
        if shouldFail { throw GarmentRepositoryError.storage }
        items.removeAll { $0.id == id }
    }

    func save(_ garment: Garment) throws { Issue.record("Unexpected save") }
    func fetch(id: UUID) throws -> Garment? { throw GarmentRepositoryError.notFound }
    func archive(id: UUID) throws { try remove(id) }
    func delete(id: UUID) throws { try remove(id) }
}
