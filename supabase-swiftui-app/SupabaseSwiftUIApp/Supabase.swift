import SwiftUI
import Supabase

class Supabase {
    static let client = SupabaseClient(
        supabaseURL: URL(string: Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as! String)!,
        supabaseKey: Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as! String
    )
    
    static func initialize(url: URL, anonKey: String) {
        // Already initialized via static client
    }
}
