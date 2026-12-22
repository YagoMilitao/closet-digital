enum Category {
    case top, shoes
}

struct Garment {
    let name: String
    let category: Category
    let isAvailable: Bool

    func matches(_ requested: Category) -> Bool {
        isAvailable && category == requested
    }
}

@main
struct Models {
    static func main() {
        let closet = [
            Garment(name: "Shirt", category: .top, isAvailable: true),
            Garment(name: "Sweater", category: .top, isAvailable: false),
            Garment(name: "Sneakers", category: .shoes, isAvailable: true)
        ]
        let tops = closet.filter { $0.matches(.top) }
        print("Available tops:", tops.map(\.name))
        let categories = Set(closet.map(\.category))
        print("Categories:", categories.count)
        let groups = Dictionary(grouping: closet, by: \.category)
        print("All tops:", groups[.top]?.count ?? 0)
    }
}
