
import SwiftUI
import PhotosUI
import UIKit

// ======================================================
// MARK: - DataImageView
// Renders an optional Data image (fallback placeholder)
// ======================================================
struct DataImageView: View {
    let data: Data?
    var body: some View {
        if let data, let uiImage = UIImage(data: data) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
        } else {
            ZStack {
                Rectangle().fill(Color.secondary.opacity(0.15))
                Image(systemName: "photo")
                    .font(.largeTitle)
                    .foregroundColor(.secondary)
            }
        }
    }
}

// ======================================================
// MARK: - DataPhotosPicker
// System photo picker that binds selection to Data?
// ======================================================
struct DataPhotosPicker: View {
    @Binding var imageData: Data?
    var label: String = "Select Image"
    @State private var selectedItem: PhotosPickerItem?

    var body: some View {
        PhotosPicker(selection: $selectedItem, matching: .images) {
            HStack {
                Image(systemName: "photo.on.rectangle.angled")
                Text(label)
            }
        }
        .onChange(of: selectedItem) { newItem in
            guard let newItem else { return }
            Task {
                if let data = try? await newItem.loadTransferable(type: Data.self) {
                    await MainActor.run { imageData = data }
                }
            }
        }
    }
}
