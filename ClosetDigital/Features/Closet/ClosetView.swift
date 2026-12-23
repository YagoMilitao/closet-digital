import SwiftUI

struct ClosetView: View {
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var model: ClosetViewModel
    @State private var editor: Editor?
    private let saveGarment: SaveGarmentUseCase

    private struct Editor: Identifiable {
        let id = UUID()
        let model: GarmentFormViewModel
    }

    init(fetchGarments: FetchGarmentsUseCase, saveGarment: SaveGarmentUseCase) {
        _model = State(initialValue: ClosetViewModel(fetchGarments: fetchGarments))
        self.saveGarment = saveGarment
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Closet")
                .toolbar {
                    Button("Add garment", systemImage: "plus") { openForm() }
                        .accessibilityIdentifier("closet.add")
                }
                .sheet(item: $editor) { editor in
                    GarmentFormView(viewModel: editor.model) { model.load() }
                }
                .task { model.load() }
        }
    }

    private func openForm(_ garment: Garment? = nil) {
        editor = Editor(model: GarmentFormViewModel(garment: garment, saveGarment: saveGarment))
    }

    @ViewBuilder
    private var content: some View {
        switch model.state {
        case .loading:
            ProgressView("Loading garments")
        case .empty:
            ContentUnavailableView("No garments yet", systemImage: "tshirt",
                                   description: Text("Use the Add button to add your first garment."))
        case .failed:
            ContentUnavailableView {
                Label("Couldn’t load garments", systemImage: "exclamationmark.triangle")
            } actions: {
                Button("Try again") { model.load() }
            }
        case .ready(let garments):
            ScrollView {
                LazyVGrid(columns: [GridItem(typeSize.isAccessibilitySize ? .flexible() : .adaptive(minimum: 150))],
                          spacing: 16) {
                    ForEach(garments) { garment in
                        Button {
                            openForm(garment)
                        } label: {
                            VStack(spacing: 8) {
                                Image(systemName: garment.category.isAccessory ? "tag" : "tshirt")
                                    .font(.largeTitle)
                                    .foregroundStyle(.tint)
                                    .accessibilityHidden(true)
                                Text(garment.name).font(.headline)
                                Text(garment.category.displayName).font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.quaternary, in: RoundedRectangle(cornerRadius: 16))
                        }
                        .buttonStyle(.plain)
                        .accessibilityHint("Edit garment")
                        .accessibilityIdentifier("closet.garment.\(garment.id.uuidString)")
                    }
                }
                .padding()
            }
        }
    }
}
