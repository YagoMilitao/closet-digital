import SwiftUI
#if DEBUG
import SwiftData
#endif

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
                RootTabView()
            }
            #else
            RootTabView()
            #endif
        }
    }
}
