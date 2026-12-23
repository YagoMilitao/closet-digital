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
    private(set) var state = State.loading

    init(fetchGarments: FetchGarmentsUseCase) {
        self.fetchGarments = fetchGarments
    }

    func load() {
        do {
            let garments = try fetchGarments()
            state = garments.isEmpty ? .empty : .ready(garments)
        } catch {
            state = .failed
        }
    }
}
