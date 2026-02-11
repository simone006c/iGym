

import SwiftUI
import CoreData

struct ContentView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @AppStorage("isDarkMode") private var isDarkMode = false
    
    var body: some View {
        ScrollView{
            ZStack{
                Image( "logoNero" )
                    .resizable(capInsets: .init(top: 90, leading: 50, bottom: 50, trailing: 50),resizingMode: .stretch)
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 476)
                    
                    
                
                LinearGradient(gradient: Gradient(colors: [.clear, .clear, Color(.systemBackground)]), startPoint: .top, endPoint: .bottom)
                    .overlay(alignment: .bottom){
                        Text("Welcome to iGym")
                            .font(.system(size: 40))
                            .fontWeight(.heavy)
                    }
            }
            VStack{
                Text("The app every beginner must have!")
                    .padding(35)
                Image(systemName: "figure.strengthtraining.traditional")
                    .resizable()
                        .frame(width: 80, height: 80)
                        .foregroundColor(.gray)
                        .imageScale(.large)
                        .padding()
            }
        }
        .edgesIgnoringSafeArea(.top)
        .overlay(alignment: .bottom){
            NavigationLink(destination: HomepageView().environment(\.managedObjectContext,viewContext)) {
                ZStack {
                    Capsule().foregroundColor(Color.init(hex: "E82E45"))
                    Text("Start!")
                        .foregroundColor(.white)
                        .font(.title)
                        .fontWeight(.bold)
                }
                .frame(width: 200, height: 50)
                .padding(20)
            }
        }
    }
}

        
        
        
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
    }
}

