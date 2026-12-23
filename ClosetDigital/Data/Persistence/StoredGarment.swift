import Foundation
import SwiftData

@Model
final class StoredGarment {
    @Attribute(.unique) var id: UUID
    var name: String
    var category: String
    var status: String
    var brand: String?
    var model: String?
    var size: String?
    var sku: String?
    var ean: String?
    var colors: [String]
    var tags: [String]
    var seasons: [String]
    var occasions: [String]
    var sourceURL: URL?
    var createdAt: Date
    var updatedAt: Date

    init(garment: Garment) {
        id = garment.id
        name = garment.name
        category = garment.category.storageCode
        status = garment.status.storageCode
        brand = garment.brand
        model = garment.model
        size = garment.size
        sku = garment.sku
        ean = garment.ean
        colors = garment.colors
        tags = garment.tags
        seasons = garment.seasons
        occasions = garment.occasions
        sourceURL = garment.sourceURL
        createdAt = garment.createdAt
        updatedAt = garment.updatedAt
    }

    func update(from garment: Garment) {
        name = garment.name
        category = garment.category.storageCode
        status = garment.status.storageCode
        brand = garment.brand
        model = garment.model
        size = garment.size
        sku = garment.sku
        ean = garment.ean
        colors = garment.colors
        tags = garment.tags
        seasons = garment.seasons
        occasions = garment.occasions
        sourceURL = garment.sourceURL
        createdAt = garment.createdAt
        updatedAt = garment.updatedAt
    }

    func garment() throws -> Garment {
        guard let category = GarmentCategory.allCases.first(where: { $0.storageCode == self.category }),
              let status = OwnershipStatus(storageCode: status) else {
            throw GarmentRepositoryError.invalidRecord
        }
        do {
            return try Garment(
                id: id, name: name, category: category, status: status,
                brand: brand, model: model, size: size, sku: sku, ean: ean,
                colors: colors, tags: tags, seasons: seasons, occasions: occasions,
                sourceURL: sourceURL, createdAt: createdAt, updatedAt: updatedAt
            )
        } catch {
            throw GarmentRepositoryError.invalidRecord
        }
    }
}

// Keep persisted codes independent of Swift case names.
private extension GarmentCategory {
    var storageCode: String {
        switch self {
        case .shirt: "shirt"
        case .tShirt: "tShirt"
        case .pants: "pants"
        case .shorts: "shorts"
        case .onePiece: "onePiece"
        case .outerwear: "outerwear"
        case .footwear: "footwear"
        case .headwear: "headwear"
        case .earrings: "earrings"
        case .eyewear: "eyewear"
        case .necklace: "necklace"
        case .watchStrap: "watchStrap"
        case .otherAccessory: "otherAccessory"
        case .other: "other"
        }
    }
}

extension OwnershipStatus {
    var storageCode: String {
        switch self {
        case .owned: "owned"
        case .wishlist: "wishlist"
        case .archived: "archived"
        }
    }

    fileprivate init?(storageCode: String) {
        switch storageCode {
        case "owned": self = .owned
        case "wishlist": self = .wishlist
        case "archived": self = .archived
        default: return nil
        }
    }
}
