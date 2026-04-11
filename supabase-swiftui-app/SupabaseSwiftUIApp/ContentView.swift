import SwiftUI

struct ContentView: View {
    
    @State var session: Session?
    
    var body: some View {
        if session != nil {
            AccountView(session: $session)
        } else {
            AuthView(session: $session)
        }
    }
}

#Preview {
    ContentView()
}
