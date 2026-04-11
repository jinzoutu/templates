import SwiftUI
import Supabase
import PhotosUI

struct AccountView: View {
    
    @State var username = ""
    @State var fullName = ""
    @State var website = ""
    @State var avatarUrl: String?
    @State var isLoading = false
    @State var showingAlert = false
    @State var alertMessage = ""
    @State var selectedItem: PhotosPickerItem?
    
    @Binding var session: Session?
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    if let session = session {
                        VStack(spacing: 16) {
                            AvatarView(
                                avatarUrl: $avatarUrl,
                                onUpload: { url in
                                    avatarUrl = url
                                    updateProfile()
                                }
                            )
                            
                            Text(session.user.email ?? "")
                                .foregroundColor(.secondary)
                        }
                        .padding(.top, 24)
                    }
                    
                    VStack(spacing: 16) {
                        TextField("用户名", text: $username)
                            .textContentType(.username)
                            .autocapitalization(.none)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                        
                        TextField("姓名", text: $fullName)
                            .textContentType(.name)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                        
                        TextField("网站", text: $website)
                            .textContentType(.URL)
                            .keyboardType(.URL)
                            .autocapitalization(.none)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    
                    VStack(spacing: 12) {
                        Button(action: updateProfile) {
                            Text(isLoading ? "保存中..." : "更新资料")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green)
                                .cornerRadius(10)
                        }
                        .disabled(isLoading)
                        
                        Button(role: .destructive, action: signOut) {
                            Text("退出登录")
                        }
                    }
                    .padding(.horizontal)
                }
            }
            .navigationTitle("账户设置")
            .alert("提示", isPresented: $showingAlert) {
                Button("确定", role: .cancel) { }
            } message: {
                Text(alertMessage)
            }
            .onAppear(perform: getProfile)
        }
    }
    
    func getProfile() {
        Task {
            isLoading = true
            defer { isLoading = false }
            
            do {
                guard let userId = session?.user.id else { return }
                
                let profile: Profile = try await Supabase.client
                    .from("profiles")
                    .select()
                    .eq("id", value: userId.uuidString)
                    .single()
                    .execute()
                    .value
                
                username = profile.username ?? ""
                fullName = profile.fullName ?? ""
                website = profile.website ?? ""
                avatarUrl = profile.avatarUrl
            } catch {
                print("获取资料失败: \(error)")
            }
        }
    }
    
    func updateProfile() {
        Task {
            isLoading = true
            defer { isLoading = false }
            
            do {
                guard let userId = session?.user.id else { return }
                
                let updates = Profile(
                    id: userId.uuidString,
                    username: username.isEmpty ? nil : username,
                    fullName: fullName.isEmpty ? nil : fullName,
                    website: website.isEmpty ? nil : website,
                    avatarUrl: avatarUrl,
                    updatedAt: ISO8601DateFormatter().string(from: Date())
                )
                
                try await Supabase.client
                    .from("profiles")
                    .upsert(updates)
                    .execute()
                
                alertMessage = "资料更新成功！"
                showingAlert = true
            } catch {
                alertMessage = error.localizedDescription
                showingAlert = true
            }
        }
    }
    
    func signOut() {
        Task {
            do {
                try await Supabase.client.auth.signOut()
                session = nil
            } catch {
                alertMessage = error.localizedDescription
                showingAlert = true
            }
        }
    }
}

struct Profile: Codable {
    let id: String
    let username: String?
    let fullName: String?
    let website: String?
    let avatarUrl: String?
    let updatedAt: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case username
        case fullName = "full_name"
        case website
        case avatarUrl = "avatar_url"
        case updatedAt = "updated_at"
    }
}

#Preview {
    AccountView(session: .constant(nil))
}
