import SwiftUI

struct ContentView: View {
    @AppStorage("loggedInUserId") private var loggedInUserId: String = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                Backgrounds.gradient1.ignoresSafeArea()
                
                
                VStack {
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    
                    Text("Hello, world!")
                        .foregroundStyle(Color(hex: "#FF0000"))
                    
                }
                .padding()
            }
            .navigationTitle("Home page")
            .toolbar {
                ToolbarItem(placement:.topBarTrailing) {
                    Button(action: { loggedInUserId = "" }){
                        Label("Logout", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
