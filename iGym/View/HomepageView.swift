
import SwiftUI

struct HomepageView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    var body: some View {
        
        
        
            TabView {
                WorkoutView()
                    .environment(\.managedObjectContext, viewContext)
                    .tabItem {
                        Image(systemName: "dumbbell")
                        Text("Workouts")
                    }
                
                TutorialView()
                    .tabItem {
                        Image(systemName: "figure.strengthtraining.traditional")
                        Text("Tutorial")
                    }
                
                SettingsView()
                    .tabItem {
                        Image(systemName: "gear")
                        Text("Settings")
                    }
                
            }.navigationBarBackButtonHidden(true)
            .accentColor(Color.init(hex: "E82E45"))
        
    }
}

struct HomepageView_Previews: PreviewProvider {
    static var previews: some View {
        HomepageView()
    }
}
