import SwiftUI
import Supabase
import PhotosUI

struct AvatarView: View {
    
    @Binding var avatarUrl: String?
    let onUpload: (String) -> Void
    
    @State private var selectedItem: PhotosPickerItem?
    @State private var avatarImage: Image?
    @State private var isLoading = false
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                if let avatarImage = avatarImage {
                    avatarImage
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100, height: 100)
                        .clipShape(Circle())
                } else if let avatarUrl = avatarUrl, !avatarUrl.isEmpty {
                    AsyncImage(url: URL(string: avatarUrl)) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 100, height: 100)
                                .clipShape(Circle())
                        case .failure:
                            placeholder
                        case .empty:
                            placeholder
                        @unknown default:
                            placeholder
                        }
                    }
                } else {
                    placeholder
                }
                
                if isLoading {
                    ProgressView()
                        .frame(width: 100, height: 100)
                        .background(Color.black.opacity(0.3))
                        .clipShape(Circle())
                }
            }
            .overlay(alignment: .bottomTrailing) {
                PhotosPicker(selection: $selectedItem, matching: .images) {
                    Image(systemName: "camera.fill")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                        .padding(8)
                        .background(Color.accentColor)
                        .clipShape(Circle())
                }
            }
            
            Text("点击更换头像")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .onChange(of: selectedItem) { _ in
            Task {
                if let data = try? await selectedItem?.loadTransferable(type: Data.self) {
                    if let uiImage = UIImage(data: data) {
                        avatarImage = Image(uiImage: uiImage)
                        await uploadAvatar(data: data)
                    }
                }
            }
        }
    }
    
    var placeholder: some View {
        Image(systemName: "person.circle.fill")
            .font(.system(size: 100))
            .foregroundColor(.gray)
    }
    
    func uploadAvatar(data: Data) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let fileName = "\(UUID().uuidString).jpg"
            let fileExtension = "jpg"
            
            try await Supabase.client.storage
                .from("avatars")
                .upload(
                    path: fileName,
                    file: data,
                    options: FileOptions(
                        cacheControl: "3600",
                        contentType: "image/\(fileExtension)",
                        upsert: false
                    )
                )
            
            onUpload(fileName)
        } catch {
            print("上传头像失败: \(error)")
        }
    }
}

#Preview {
    AvatarView(avatarUrl: .constant(nil), onUpload: { _ in })
}
