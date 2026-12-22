enum ClosetError: Error {
    case missingItem(Int)
}

protocol GarmentRepository {
    func name(for id: Int) throws(ClosetError) -> String
}

struct InMemoryRepository: GarmentRepository {
    let names: [Int: String]

    func name(for id: Int) throws(ClosetError) -> String {
        guard let name = names[id] else {
            throw .missingItem(id)
        }
        return name
    }
}

struct FindGarment {
    let repository: any GarmentRepository

    func run(id: Int) {
        do {
            let name = try repository.name(for: id)
            print("Found:", name)
        } catch {
            switch error {
            case .missingItem(let id):
                print("Missing item:", id)
            }
        }
    }
}

@main
struct Lookup {
    static func main() {
        let repository = InMemoryRepository(names: [1: "Shirt"])
        let lookup = FindGarment(repository: repository)
        lookup.run(id: 1)
        lookup.run(id: 99)
    }
}
