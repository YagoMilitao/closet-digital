import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            PlaceholderTab(title: "Closet", systemImage: "tshirt", message: "No garments yet")
            PlaceholderTab(title: "Looks", systemImage: "person.crop.rectangle", message: "No looks yet")
            PlaceholderTab(title: "Seasons", systemImage: "leaf", message: "No seasons yet")
            PlaceholderTab(title: "Events", systemImage: "calendar", message: "No events yet")
            PlaceholderTab(title: "More", systemImage: "ellipsis", message: "More options coming soon")
        }
    }
}

private struct PlaceholderTab: View {
    let title: LocalizedStringKey
    let systemImage: String
    let message: LocalizedStringKey

    var body: some View {
        NavigationStack {
            ContentUnavailableView(message, systemImage: systemImage)
                .navigationTitle(title)
        }
        .tabItem {
            Label(title, systemImage: systemImage)
        }
    }
}

#Preview {
    RootTabView()
}

#Preview("Large text") {
    RootTabView()
        .dynamicTypeSize(.accessibility5)
}
