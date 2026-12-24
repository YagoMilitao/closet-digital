import PhotosUI
import SwiftUI

struct GarmentPhotoSection: View {
    let model: GarmentPhotoViewModel
    @State private var selection: PhotosPickerItem?
    @State private var cameraRequest: Task<Void, Never>?
    @State private var showingCamera = false
    @AccessibilityFocusState private var errorFocused: Bool

    var body: some View {
        Section {
            if let preview = model.preview {
                Image(uiImage: preview)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity, maxHeight: 300)
                    .accessibilityLabel("Garment photo preview")
                    .accessibilityIdentifier("garment.photo.preview")
            }

            if model.isLoading {
                ProgressView("Loading photo…")
            }

            if let error = model.error {
                Text(message(for: error))
                    .foregroundStyle(.red)
                    .accessibilityIdentifier("garment.photo.error")
                    .accessibilityFocused($errorFocused)
                    .onAppear { errorFocused = true }
            }

            PhotosPicker(selection: $selection, matching: .images) {
                Text("Choose Photo")
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            }
            .accessibilityIdentifier("garment.photo.library")
            .disabled(cameraRequest != nil)
            .onChange(of: selection) { _, item in
                guard let item else { return }
                selection = nil
                model.load {
                    guard let photo = try await item.loadTransferable(type: LibraryPhoto.self) else {
                        throw PhotoImportError.invalid
                    }
                    return photo.data
                }
            }

            Button {
                cameraRequest = Task { @MainActor in
                    let allowed = await model.requestCamera()
                    guard !Task.isCancelled else { return }
                    cameraRequest = nil
                    showingCamera = allowed
                }
            } label: {
                Text("Take Photo")
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            }
            .accessibilityIdentifier("garment.photo.camera")
            .disabled(cameraRequest != nil)
            .fullScreenCover(isPresented: $showingCamera) {
                CameraPicker { data in
                    showingCamera = false
                    guard let data else { return }
                    model.load { data }
                }
                .ignoresSafeArea()
            }
        } header: {
            Text("Photo")
        } footer: {
            Text("Preview only. Photos aren’t saved.")
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityIdentifier("garment.photo.notice")
        }
        .onDisappear {
            cameraRequest?.cancel()
            cameraRequest = nil
        }
    }

    private func message(for error: PhotoImportError) -> LocalizedStringResource {
        switch error {
        case .invalid:
            "Couldn’t read this image. Try another photo."
        case .tooLarge:
            "This photo is too large. Choose a smaller one."
        case .unavailable:
            "Couldn’t load this photo. Choose one available on this device."
        case .denied:
            "Camera access is off. Choose a photo from your library instead."
        case .cameraUnavailable:
            "The camera is unavailable. Choose a photo from your library instead."
        }
    }
}
