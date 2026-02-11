

import SwiftUI

@main
struct iGymApp: App {
    
    let persistenceController = PersistenceController.shared
    
    @AppStorage ("isDarkMode") private var isDarkMode = false

    var body: some Scene {
        WindowGroup {
            NavigationView(){
                
                ContentView()
                .preferredColorScheme(isDarkMode ? .dark : .light)
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                
            }
        }
    }
}
