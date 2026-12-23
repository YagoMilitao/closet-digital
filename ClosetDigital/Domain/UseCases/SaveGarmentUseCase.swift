import Foundation

@MainActor
struct SaveGarmentUseCase {
    let repository: any GarmentRepository
    var now: () -> Date = { .now }

    func callAsFunction(
        id: UUID?,
        name: String,
        category: GarmentCategory,
        brand: String? = nil,
        model: String? = nil,
        size: String? = nil,
        colors: [String] = [],
        seasons: [String] = [],
        occasions: [String] = []
    ) throws {
        // The repository inserts unknown IDs. A stale edit must never recreate a deleted item.
        let stored: Garment?
        if let id {
            guard let current = try repository.fetch(id: id) else {
                throw GarmentRepositoryError.notFound
            }
            stored = current
        } else {
            stored = nil
        }

        let timestamp = now()
        let garment = try Garment(
            id: stored?.id ?? UUID(),
            name: name,
            category: category,
            status: stored?.status ?? .owned,
            brand: brand,
            model: model,
            size: size,
            sku: stored?.sku,
            ean: stored?.ean,
            colors: colors,
            tags: stored?.tags ?? [],
            seasons: seasons,
            occasions: occasions,
            sourceURL: stored?.sourceURL,
            createdAt: stored?.createdAt ?? timestamp,
            updatedAt: timestamp
        )
        try repository.save(garment)
    }
}
