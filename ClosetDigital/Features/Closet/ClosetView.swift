import SwiftUI

struct ClosetView: View {
    @State private var model: ClosetViewModel
    @State private var editor: Editor?
    private let saveGarment: SaveGarmentUseCase

    private struct Editor: Identifiable {
        let id = UUID()
        let model: GarmentFormViewModel
    }

    init(
        fetchGarments: FetchGarmentsUseCase,
        saveGarment: SaveGarmentUseCase,
        archiveGarment: ArchiveGarmentUseCase,
        deleteGarment: DeleteGarmentUseCase
    ) {
        _model = State(initialValue: ClosetViewModel(
            fetchGarments: fetchGarments,
            archiveGarment: archiveGarment,
            deleteGarment: deleteGarment
        ))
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
                .navigationDestination(for: UUID.self) { id in
                    GarmentDetailView(id: id, model: model) { openForm($0) }
                }
        }
        .sheet(item: $editor) { editor in
            GarmentFormView(viewModel: editor.model) { model.load() }
        }
        .task { model.load() }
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
        case .ready:
            ClosetGrid(model: model)
        }
    }
}

private struct ClosetGrid: View {
    @Environment(\.dynamicTypeSize) private var typeSize
    @Bindable var model: ClosetViewModel

    var body: some View {
        let garments = model.visibleGarments
        ScrollView {
            ViewThatFits(in: .horizontal) {
                HStack { filters }
                VStack { filters }
            }
            .padding(.horizontal)

            if garments.isEmpty {
                ContentUnavailableView("No matching garments", systemImage: "magnifyingglass",
                                       description: Text("Try a different search or category."))
            } else {
                LazyVGrid(columns: [GridItem(typeSize.isAccessibilitySize ? .flexible() : .adaptive(minimum: 150))],
                          spacing: 16) {
                    ForEach(garments) { garment in
                        NavigationLink(value: garment.id) {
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
                        .accessibilityHint("View garment details")
                        .accessibilityIdentifier("closet.garment.\(garment.id.uuidString)")
                    }
                }
                .padding()
            }
        }
        .searchable(text: $model.searchText, placement: .navigationBarDrawer(displayMode: .always),
                    prompt: "Search")
    }

    @ViewBuilder
    private var filters: some View {
        Picker("Category", selection: $model.selectedCategory) {
            Text("All categories").tag(nil as GarmentCategory?)
            ForEach(GarmentCategory.allCases, id: \.self) { category in
                Text(category.displayName).tag(Optional(category))
            }
        }
        .pickerStyle(.menu)
        .accessibilityIdentifier("closet.category")

        if model.selectedCategory != nil || !model.searchText.isEmpty {
            Button("Clear filters") {
                model.searchText = ""
                model.selectedCategory = nil
            }
            .frame(minHeight: 44)
            .accessibilityIdentifier("closet.clearFilters")
        }
    }
}
