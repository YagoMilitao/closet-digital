@MainActor
struct FetchGarmentsUseCase {
    let repository: any GarmentRepository

    func callAsFunction() throws -> [Garment] {
        try repository.fetchAll()
            .filter { $0.status == .owned }
            .sorted { $0.createdAt > $1.createdAt }
    }
}
