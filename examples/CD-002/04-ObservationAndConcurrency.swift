import Observation

enum LookupError: Error {
    case missingGarment
}

func lookupGarment(id: Int) async throws -> String {
    await Task.yield()
    try Task.checkCancellation()
    guard id == 1 else {
        throw LookupError.missingGarment
    }
    return "Blue shirt"
}

@MainActor
@Observable
final class WardrobeState {
    var status = "Ready"
}

@main
struct ObservationExample {
    @MainActor
    static func main() async {
        let state = WardrobeState()

        for id in [1, 2] {
            state.status = "Loading"
            // Tracking ends at the first change, so register for each lookup.
            withObservationTracking {
                print("Before lookup: \(state.status)")
            } onChange: {
                print("Status will change")
            }

            do {
                let garment = try await lookupGarment(id: id)
                state.status = "Found: \(garment)"
            } catch LookupError.missingGarment {
                state.status = "Garment not found"
            } catch is CancellationError {
                print("Lookup cancelled")
                return
            } catch {
                print("Unexpected lookup error")
                return
            }

            print("After lookup: \(state.status)")
        }
    }
}
