import Foundation

enum GarmentCategory: CaseIterable, Hashable, Sendable {
    case shirt, tShirt, pants, shorts, onePiece, outerwear, footwear
    case headwear, earrings, eyewear, necklace, watchStrap, otherAccessory
    case other

    var isAccessory: Bool {
        switch self {
        case .headwear, .earrings, .eyewear, .necklace, .watchStrap, .otherAccessory:
            true
        case .shirt, .tShirt, .pants, .shorts, .onePiece, .outerwear, .footwear, .other:
            false
        }
    }
}

enum OwnershipStatus: Equatable, Sendable {
    case owned, wishlist, archived
}

enum GarmentValidationError: Error, Equatable {
    case emptyName
}

struct Garment: Identifiable, Equatable, Sendable {
    let id: UUID
    let name: String
    let category: GarmentCategory
    let status: OwnershipStatus
    let brand: String?
    let model: String?
    let size: String?
    let sku: String?
    let ean: String?
    let colors: [String]
    let tags: [String]
    let seasons: [String]
    let occasions: [String]
    let sourceURL: URL?
    let createdAt: Date
    let updatedAt: Date

    init(
        id: UUID = UUID(),
        name: String,
        category: GarmentCategory,
        status: OwnershipStatus = .owned,
        brand: String? = nil,
        model: String? = nil,
        size: String? = nil,
        sku: String? = nil,
        ean: String? = nil,
        colors: [String] = [],
        tags: [String] = [],
        seasons: [String] = [],
        occasions: [String] = [],
        sourceURL: URL? = nil,
        createdAt: Date = .now,
        updatedAt: Date? = nil
    ) throws {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedName.isEmpty else {
            throw GarmentValidationError.emptyName
        }

        self.id = id
        self.name = trimmedName
        self.category = category
        self.status = status
        self.brand = brand
        self.model = model
        self.size = size
        self.sku = sku
        self.ean = ean
        self.colors = colors
        self.tags = tags
        self.seasons = seasons
        self.occasions = occasions
        self.sourceURL = sourceURL
        self.createdAt = createdAt
        self.updatedAt = updatedAt ?? createdAt
    }
}
