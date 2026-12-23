struct GarmentDraft {
    var name: String
    var category: GarmentCategory?
    var brand: String
    var model: String
    var size: String
    var colors: [String]
    var seasons: [String]
    var occasions: [String]

    init(garment: Garment? = nil) {
        name = garment?.name ?? ""
        category = garment?.category
        brand = garment?.brand ?? ""
        model = garment?.model ?? ""
        size = garment?.size ?? ""
        colors = garment?.colors ?? []
        seasons = garment?.seasons ?? []
        occasions = garment?.occasions ?? []
    }
}
