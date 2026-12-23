import SwiftUI

struct GarmentFormView: View {
    @Environment(\.dismiss) private var dismiss
    @AccessibilityFocusState private var errorFocused: Bool
    @Bindable var viewModel: GarmentFormViewModel
    let onSaved: () -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Name", text: $viewModel.draft.name)
                        .accessibilityIdentifier("garment.name")
                    Picker("Category", selection: $viewModel.draft.category) {
                        Text("Select").tag(nil as GarmentCategory?)
                        ForEach(GarmentCategory.allCases, id: \.self) { category in
                            Text(category.displayName).tag(Optional(category))
                        }
                    }
                    .pickerStyle(.menu)
                    .accessibilityIdentifier("garment.category")
                } header: {
                    Text("Identification")
                } footer: {
                    Text("Name and category are required.")
                }

                Section("Details") {
                    TextField("Brand", text: $viewModel.draft.brand)
                        .accessibilityIdentifier("garment.brand")
                    TextField("Model", text: $viewModel.draft.model)
                        .accessibilityIdentifier("garment.model")
                    TextField("Size", text: $viewModel.draft.size)
                        .accessibilityIdentifier("garment.size")
                }

                Section {
                    TextField("Colors", text: $viewModel.draft.colors.commaSeparated, axis: .vertical)
                        .accessibilityIdentifier("garment.colors")
                    TextField("Occasions", text: $viewModel.draft.occasions.commaSeparated, axis: .vertical)
                        .accessibilityIdentifier("garment.occasions")
                } header: {
                    Text("Classification")
                } footer: {
                    Text("Separate multiple colors or occasions with commas.")
                }

                SeasonSelection(seasons: $viewModel.draft.seasons)
            }
            .scrollDismissesKeyboard(.interactively)
            .safeAreaInset(edge: .top) {
                if let message = viewModel.errorMessage {
                    Text(message)
                        .padding()
                        .accessibilityIdentifier("garment.error")
                        .accessibilityFocused($errorFocused)
                        .onAppear { errorFocused = true }
                }
            }
            .navigationTitle(viewModel.isEditing ? Text("Edit Garment") : Text("New Garment"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .accessibilityIdentifier("garment.cancel")
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if viewModel.save() {
                            onSaved()
                            dismiss()
                        } else {
                            errorFocused = true
                        }
                    }
                    .accessibilityIdentifier("garment.save")
                }
            }
        }
    }
}

private extension Array where Element == String {
    // Preserve unfinished entries and spaces while typing. The draft cleans them on save.
    var commaSeparated: String {
        get { joined(separator: ",") }
        set { self = newValue.components(separatedBy: ",") }
    }

    subscript(includes value: String) -> Bool {
        get { contains(value) }
        set {
            if newValue {
                if !contains(value) { append(value) }
            } else {
                removeAll { $0 == value }
            }
        }
    }
}

private struct SeasonSelection: View {
    @Binding var seasons: [String]

    var body: some View {
        Section("Seasons") {
            Toggle("Spring", isOn: $seasons[includes: "Spring"])
            Toggle("Summer", isOn: $seasons[includes: "Summer"])
            Toggle("Autumn", isOn: $seasons[includes: "Autumn"])
            Toggle("Winter", isOn: $seasons[includes: "Winter"])
        }
    }
}

extension GarmentCategory {
    var displayName: String {
        switch self {
        case .shirt: String(localized: "Shirt")
        case .tShirt: String(localized: "T-shirt")
        case .pants: String(localized: "Pants")
        case .shorts: String(localized: "Shorts")
        case .onePiece: String(localized: "One-piece")
        case .outerwear: String(localized: "Outerwear")
        case .footwear: String(localized: "Footwear")
        case .headwear: String(localized: "Headwear")
        case .earrings: String(localized: "Earrings")
        case .eyewear: String(localized: "Eyewear")
        case .necklace: String(localized: "Necklace")
        case .watchStrap: String(localized: "Watch strap")
        case .otherAccessory: String(localized: "Other accessory")
        case .other: String(localized: "Other")
        }
    }
}
