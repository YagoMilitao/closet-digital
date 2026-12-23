import Foundation
import Observation

@MainActor
@Observable
final class GarmentFormViewModel {
    var draft: GarmentDraft
    private(set) var errorMessage: String?
    private var didSave = false
    private let garmentID: UUID?
    private let saveGarment: SaveGarmentUseCase

    var isEditing: Bool { garmentID != nil }

    init(garment: Garment?, saveGarment: SaveGarmentUseCase) {
        garmentID = garment?.id
        draft = GarmentDraft(garment: garment)
        self.saveGarment = saveGarment
    }

    func save() -> Bool {
        guard !didSave else { return false }
        guard let category = draft.category else {
            errorMessage = String(localized: "Select a category.")
            return false
        }

        do {
            try saveGarment(
                id: garmentID,
                name: draft.name,
                category: category,
                brand: cleaned(draft.brand),
                model: cleaned(draft.model),
                size: cleaned(draft.size),
                colors: draft.colors.compactMap { cleaned($0) },
                seasons: draft.seasons.compactMap { cleaned($0) },
                occasions: draft.occasions.compactMap { cleaned($0) }
            )
            didSave = true
            errorMessage = nil
            return true
        } catch GarmentValidationError.emptyName {
            errorMessage = String(localized: "Enter a garment name.")
        } catch GarmentRepositoryError.notFound {
            errorMessage = String(localized: "This garment no longer exists.")
        } catch {
            errorMessage = String(localized: "Could not save the garment. Try again.")
        }
        return false
    }

    private func cleaned(_ text: String) -> String? {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? nil : trimmed
    }
}
