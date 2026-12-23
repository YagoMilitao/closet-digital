import SwiftUI
import SwiftData

@main
struct ClosetDigitalApp: App {
    #if DEBUG
    private let proof: Result<ModelContainer, Error>? = {
        let arguments = ProcessInfo.processInfo.arguments
        guard let index = arguments.firstIndex(of: "-persistenceProof") else { return nil }
        return Result {
            guard let value = arguments.dropFirst(index + 1).first,
                  let id = UUID(uuidString: value) else {
                throw CocoaError(.fileReadInvalidFileName)
            }
            return try PersistenceProofContainer.make(storeID: id)
        }
    }()
    #endif

    var body: some Scene {
        WindowGroup {
            #if DEBUG
            switch proof {
            case .success(let container):
                PersistenceProofView()
                    .modelContainer(container)
            case .failure:
                Text("Could not open the sample store.")
            case nil:
                ClosetRoot()
            }
            #else
            ClosetRoot()
            #endif
        }
    }
}

private struct ClosetRoot: View {
    @State private var repository: SwiftDataGarmentRepository?
    @State private var failed = false
    var inMemory = false

    var body: some View {
        if let repository {
            RootTabView(
                fetchGarments: FetchGarmentsUseCase(repository: repository),
                saveGarment: SaveGarmentUseCase(repository: repository),
                archiveGarment: ArchiveGarmentUseCase(repository: repository),
                deleteGarment: DeleteGarmentUseCase(repository: repository)
            )
        } else if failed {
            ContentUnavailableView {
                Label("Couldn’t open the closet", systemImage: "exclamationmark.triangle")
            } actions: {
                Button("Try again") { openStore() }
            }
        } else {
            ProgressView("Opening closet").task { openStore() }
        }
    }

    private func openStore() {
        do {
            let container = try ModelContainer(for: StoredGarment.self, configurations: configuration())
            repository = SwiftDataGarmentRepository(container: container)
        } catch {
            failed = true
        }
    }

    private func configuration() throws -> ModelConfiguration {
        #if DEBUG
        let arguments = ProcessInfo.processInfo.arguments
        if let index = arguments.firstIndex(of: "-garmentTestStore") {
            guard let value = arguments.dropFirst(index + 1).first,
                  let id = UUID(uuidString: value) else {
                throw CocoaError(.fileReadInvalidFileName)
            }
            let url = URL.temporaryDirectory.appending(path: "\(id.uuidString).store")
            return ModelConfiguration(url: url, cloudKitDatabase: .none)
        }
        #endif
        return ModelConfiguration(isStoredInMemoryOnly: inMemory, cloudKitDatabase: .none)
    }
}

#Preview {
    ClosetRoot(inMemory: true)
}

#Preview("Large text") {
    ClosetRoot(inMemory: true).dynamicTypeSize(.accessibility5)
}

#Preview("Closet in dark mode") {
    let sample = Result {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        let container = try ModelContainer(for: StoredGarment.self, configurations: configuration)
        let repository = SwiftDataGarmentRepository(container: container)
        try repository.save(Garment(name: "Sunglasses", category: .eyewear))
        try repository.save(Garment(name: "Blue shirt", category: .shirt))
        return repository
    }
    if case .success(let repository) = sample {
        ClosetView(
            fetchGarments: FetchGarmentsUseCase(repository: repository),
            saveGarment: SaveGarmentUseCase(repository: repository),
            archiveGarment: ArchiveGarmentUseCase(repository: repository),
            deleteGarment: DeleteGarmentUseCase(repository: repository)
        )
        .preferredColorScheme(.dark)
    } else {
        Text("Could not open the sample store.")
    }
}
