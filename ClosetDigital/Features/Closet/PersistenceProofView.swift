#if DEBUG
import SwiftData
import SwiftUI

struct PersistenceProofView: View {
    @Environment(\.modelContext) private var context
    @Query private var garments: [GarmentRecord]
    @State private var saveFailed = false

    var body: some View {
        NavigationStack {
            List {
                if _garments.fetchError != nil {
                    Text("Could not load the sample.")
                } else if garments.isEmpty {
                    Text("No garments yet")
                    Button("Add Sample Garment") {
                        do {
                            try PersistenceProofContainer.saveSample(in: context)
                            saveFailed = false
                        } catch {
                            saveFailed = true
                        }
                    }
                    .accessibilityIdentifier("proof.add")
                    if saveFailed {
                        Text("Could not save the sample. Try again.")
                    }
                } else {
                    ForEach(garments) { garment in
                        Text(garment.name)
                            .accessibilityIdentifier("proof.row.\(garment.id.uuidString)")
                    }
                }
            }
            .navigationTitle("Persistence Demo")
        }
    }
}
#endif
