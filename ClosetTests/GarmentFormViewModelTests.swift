import Testing
@testable import ClosetDigital

@MainActor
struct GarmentFormViewModelTests {
    private let repository = FormRepositorySpy()

    private func makeForm(_ garment: Garment? = nil) -> GarmentFormViewModel {
        GarmentFormViewModel(garment: garment, saveGarment: SaveGarmentUseCase(repository: repository))
    }

    @Test func requiresCategoryAndNonblankName() {
        let form = makeForm()
        form.draft.name = "Shirt"
        #expect(!form.save())
        #expect(form.errorMessage != nil)
        form.draft.category = .shirt
        form.draft.name = "  \n"
        #expect(!form.save())
        #expect(form.errorMessage != nil)
        #expect(repository.items.isEmpty)
    }

    @Test func repeatedConfirmationCreatesOnlyOneItem() {
        let form = makeForm()
        form.draft.name = "Shirt"
        form.draft.category = .shirt
        #expect(form.save())
        #expect(!form.save())
        #expect(repository.items.count == 1)
    }

    @Test func failedSaveKeepsDraftForRetry() throws {
        let form = makeForm()
        form.draft.name = " Shirt "
        form.draft.category = .shirt
        form.draft.brand = "   "
        repository.failSave = true
        #expect(!form.save())
        #expect(form.errorMessage != nil)
        #expect(repository.items.isEmpty)
        #expect(form.draft.name == " Shirt ")
        repository.failSave = false
        #expect(form.save())
        #expect(form.errorMessage == nil)
        let item = try #require(repository.items.values.first)
        #expect(item.name == "Shirt")
        #expect(item.category == .shirt)
        #expect(item.brand == nil)
        #expect(item.status == .owned)
    }

    @Test func draftDoesNotChangeStorageUntilSave() throws {
        let item = try Garment(
            name: "Shirt", category: .shirt, brand: "Example", model: "Classic",
            size: "M tall", colors: ["Blue", "White"], seasons: ["Summer"], occasions: ["Work"]
        )
        try repository.save(item)
        let form = makeForm(item)
        #expect(form.isEditing)
        form.draft.name = "Tee"
        form.draft.category = .tShirt
        #expect(try repository.fetchAll() == [item])
        #expect(form.save())
        let edited = try #require(repository.items[item.id])
        #expect(repository.items.count == 1)
        #expect(edited.name == "Tee")
        #expect(edited.category == .tShirt)
        #expect(edited.brand == item.brand)
        #expect(edited.model == item.model)
        #expect(edited.size == item.size)
        #expect(edited.colors == item.colors)
        #expect(edited.seasons == item.seasons)
        #expect(edited.occasions == item.occasions)
    }
}
