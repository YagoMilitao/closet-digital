#if DEBUG
import Foundation
import SwiftData

@Model
final class GarmentRecord {
    var id: UUID
    var name: String

    init(name: String) {
        id = UUID()
        self.name = name
    }
}
#endif
