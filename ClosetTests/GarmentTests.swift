import Foundation
import Testing
@testable import ClosetDigital

struct GarmentTests {
    @Test(arguments: ["", "   ", "\t\n\r", " \n "])
    func rejectsBlankNames(_ name: String) {
        #expect(throws: GarmentValidationError.emptyName) {
            try Garment(name: name, category: .shirt)
        }
    }

    @Test func createsMinimalGarment() throws {
        let item = try Garment(name: "  Blue  Shirt\n", category: .shirt)
        #expect(item.name == "Blue  Shirt")
        #expect(item.category == .shirt)
        #expect(item.status == .owned)
        #expect(item.brand == nil && item.model == nil && item.size == nil)
        #expect(item.sku == nil && item.ean == nil && item.sourceURL == nil)
        #expect(item.colors.isEmpty && item.tags.isEmpty)
        #expect(item.seasons.isEmpty && item.occasions.isEmpty)
        #expect(item.createdAt == item.updatedAt)
        let another = try Garment(name: item.name, category: .shirt)
        #expect(item.id != another.id)
    }

    @Test(arguments: ["M", "42", "XL", "Único"])
    func preservesProductDetails(_ label: String) throws {
        let id = try #require(UUID(uuidString: "00000000-0000-4000-8000-000000000001"))
        let url = try #require(URL(string: "https://example.invalid/item"))
        let created = Date(timeIntervalSince1970: 100)
        let updated = created.addingTimeInterval(60)
        let item = try Garment(
            id: id, name: "Cap", category: .headwear, status: .wishlist,
            brand: "Sample", model: "Classic", size: label, sku: "001A", ean: "0012345678905",
            colors: ["Blue"], tags: ["Sport"], seasons: ["Summer"], occasions: ["Travel"],
            sourceURL: url, createdAt: created, updatedAt: updated
        )
        #expect(item.id == id)
        #expect(item.brand == "Sample" && item.model == "Classic")
        #expect(item.size == label)
        #expect(item.sku == "001A" && item.ean == "0012345678905")
        #expect(item.colors == ["Blue"] && item.tags == ["Sport"])
        #expect(item.seasons == ["Summer"] && item.occasions == ["Travel"])
        #expect(item.sourceURL == url)
        #expect(item.createdAt == created && item.updatedAt == updated)
    }

    @Test(arguments: [OwnershipStatus.owned, .wishlist, .archived])
    func preservesStatus(_ status: OwnershipStatus) throws {
        let item = try Garment(name: "Coat", category: .outerwear, status: status)
        #expect(item.status == status)
    }

    @Test func distinguishesAccessories() {
        let accessories: Set<GarmentCategory> = [
            .headwear, .earrings, .eyewear, .necklace, .watchStrap, .otherAccessory
        ]
        let remaining: Set<GarmentCategory> = [
            .shirt, .tShirt, .pants, .shorts, .onePiece, .outerwear, .footwear, .other
        ]
        #expect(Set(GarmentCategory.allCases.filter(\.isAccessory)) == accessories)
        #expect(Set(GarmentCategory.allCases.filter { !$0.isAccessory }) == remaining)
    }
}
