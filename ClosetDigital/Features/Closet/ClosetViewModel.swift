import Foundation
import Observation

@MainActor
@Observable
final class ClosetViewModel {
    enum State: Equatable {
        case loading
        case empty
        case ready([Garment])
        case failed
    }

    private let fetchGarments: FetchGarmentsUseCase
    private let archiveGarment: ArchiveGarmentUseCase
    private let deleteGarment: DeleteGarmentUseCase
    private(set) var state = State.loading
    var searchText = ""
    var selectedCategory: GarmentCategory?

    init(
        fetchGarments: FetchGarmentsUseCase,
        archiveGarment: ArchiveGarmentUseCase,
        deleteGarment: DeleteGarmentUseCase
    ) {
        self.fetchGarments = fetchGarments
        self.archiveGarment = archiveGarment
        self.deleteGarment = deleteGarment
    }

    private var garments: [Garment] {
        guard case .ready(let items) = state else { return [] }
        return items
    }

    var visibleGarments: [Garment] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        return garments.filter { garment in
            if let selectedCategory, garment.category != selectedCategory { return false }
            guard !query.isEmpty else { return true }
            return [garment.name, garment.brand, garment.model].contains { field in
                field?.range(of: query, options: [.caseInsensitive, .diacriticInsensitive]) != nil
            }
        }
    }

    func garment(id: UUID) -> Garment? {
        garments.first { $0.id == id }
    }

    func load() {
        do {
            update(try fetchGarments())
        } catch {
            state = .failed
        }
    }

    func archive(id: UUID) throws {
        try archiveGarment(id: id)
        update(garments.filter { $0.id != id })
    }

    func delete(id: UUID) throws {
        try deleteGarment(id: id)
        update(garments.filter { $0.id != id })
    }

    private func update(_ items: [Garment]) {
        if items.isEmpty {
            searchText = ""
            selectedCategory = nil
            state = .empty
        } else {
            state = .ready(items)
        }
    }
}
