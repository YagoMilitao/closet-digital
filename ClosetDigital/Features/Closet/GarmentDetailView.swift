import SwiftUI

struct GarmentDetailView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var confirmingArchive = false
    @State private var confirmingDelete = false
    @State private var actionFailed = false
    @State private var photoModel = GarmentPhotoViewModel()

    let id: UUID
    let model: ClosetViewModel
    let edit: (Garment) -> Void

    var body: some View {
        Group {
            if let garment = model.garment(id: id) {
                List {
                    GarmentPhotoSection(model: photoModel)
                    GarmentInformation(garment: garment)
                    Section {
                        if actionFailed {
                            Label("Couldn’t update garment. Try again.", systemImage: "exclamationmark.triangle")
                                .foregroundStyle(.red)
                        }

                        Button("Archive garment", systemImage: "archivebox") {
                            confirmingArchive = true
                        }
                        .accessibilityIdentifier("garment.detail.archive")
                        .alert("Archive garment?", isPresented: $confirmingArchive) {
                            Button("Archive") { perform { try model.archive(id: id) } }
                            Button("Cancel", role: .cancel) {}
                        } message: {
                            Text("“\(garment.name)” will leave your closet but stay saved on this device.")
                        }

                        Button("Delete garment", systemImage: "trash", role: .destructive) {
                            confirmingDelete = true
                        }
                        .accessibilityIdentifier("garment.detail.delete")
                        .alert("Delete garment?", isPresented: $confirmingDelete) {
                            Button("Delete", role: .destructive) { perform { try model.delete(id: id) } }
                            Button("Cancel", role: .cancel) {}
                        } message: {
                            Text("This permanently deletes “\(garment.name)”. This can’t be undone.")
                        }
                    }
                }
                .toolbar {
                    Button("Edit") { edit(garment) }
                        .accessibilityIdentifier("garment.detail.edit")
                }
            } else if case .failed = model.state {
                ContentUnavailableView {
                    Label("Couldn’t load garment", systemImage: "exclamationmark.triangle")
                } actions: {
                    Button("Try again") { model.load() }
                }
            } else {
                ContentUnavailableView("Garment unavailable", systemImage: "tshirt")
            }
        }
        .onDisappear { photoModel.cancel() }
        .navigationTitle("Garment Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func perform(_ action: () throws -> Void) {
        do {
            try action()
            dismiss()
        } catch {
            actionFailed = true
        }
    }
}

private struct GarmentInformation: View {
    let garment: Garment

    var body: some View {
        Section {
            Text(garment.name)
                .font(.title2.bold())
                .accessibilityAddTraits(.isHeader)
            LabeledContent("Category", value: garment.category.displayName)
            if let brand = garment.brand { LabeledContent("Brand", value: brand) }
            if let model = garment.model { LabeledContent("Model", value: model) }
            if let size = garment.size { LabeledContent("Size", value: size) }
            if !garment.colors.isEmpty {
                LabeledContent("Colors", value: garment.colors.formatted())
            }
            if !garment.seasons.isEmpty {
                LabeledContent("Seasons", value: garment.seasons.formatted())
            }
            if !garment.occasions.isEmpty {
                LabeledContent("Occasions", value: garment.occasions.formatted())
            }
            if !garment.tags.isEmpty {
                LabeledContent("Tags", value: garment.tags.formatted())
            }
            if let sku = garment.sku { LabeledContent("SKU", value: sku) }
            if let ean = garment.ean { LabeledContent("EAN", value: ean) }
        }
    }
}
