import SwiftUI
import Supabase

struct AuthView: View {
    
    @State var email = ""
    @State var password = ""
    @State var isLoading = false
    @State var isSignUp = false
    @State var showingAlert = false
    @State var alertMessage = ""
    
    @Binding var session: Session?
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Text(isSignUp ? "创建账户" : "登录")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            VStack(spacing: 16) {
                TextField("邮箱", text: $email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                
                SecureField("密码", text: $password)
                    .textContentType(.password)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
            }
            .padding(.horizontal)
            
            VStack(spacing: 12) {
                Button(action: {
                    if isSignUp {
                        signUp()
                    } else {
                        signIn()
                    }
                }) {
                    Text(isSignUp ? "注册" : "登录")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                }
                .disabled(isLoading)
                
                Button(action: {
                    isSignUp.toggle()
                }) {
                    Text(isSignUp ? "已有账户？登录" : "没有账户？注册")
                        .foregroundColor(.accentColor)
                }
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .alert("提示", isPresented: $showingAlert) {
            Button("确定", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
        .onAppear {
            Task {
                session = try? await Supabase.client.auth.session
            }
        }
    }
    
    func signIn() {
        Task {
            isLoading = true
            defer { isLoading = false }
            
            do {
                let response = try await Supabase.client.auth.signIn(
                    email: email,
                    password: password
                )
                session = response.session
            } catch {
                alertMessage = error.localizedDescription
                showingAlert = true
            }
        }
    }
    
    func signUp() {
        Task {
            isLoading = true
            defer { isLoading = false }
            
            do {
                _ = try await Supabase.client.auth.signUp(
                    email: email,
                    password: password
                )
                alertMessage = "注册成功！请检查邮箱验证"
                showingAlert = true
                email = ""
                password = ""
            } catch {
                alertMessage = error.localizedDescription
                showingAlert = true
            }
        }
    }
}

#Preview {
    AuthView(session: .constant(nil))
}
