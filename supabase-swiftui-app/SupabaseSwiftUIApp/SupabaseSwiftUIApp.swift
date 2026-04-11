import SwiftUI
import Supabase

@main
struct SupabaseSwiftUIApp: App {
    
    init() {
        let supabaseURL = URL(string: Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as! String)!
        let supabaseAnonKey = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as! String
        
        Supabase.initialize(
            url: supabaseURL,
            anonKey: supabaseAnonKey
        )
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
