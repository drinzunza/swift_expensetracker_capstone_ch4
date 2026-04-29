import SwiftUI
import SwiftData

@main
struct MainView: App {
    @AppStorage("loggedInUserId") private var loggedInUserId: String = ""
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            // list your models here
            User.self
        ])
            
        do {
            let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
            let container = try  ModelContainer(for: schema, configurations: [modelConfiguration])
            
            return container
        }
        catch {
           fatalError("Error setting up SwiftData: \(error)")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            if loggedInUserId.isEmpty {
                LoginView()
            } else {
                ContentView()
            }
        }
        .modelContainer(sharedModelContainer)
    }
}
