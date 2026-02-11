
import SwiftUI

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    var body: some View {
        NavigationView {
            
            VStack(alignment: .trailing){
                Toggle("Dark Mode", isOn: $isDarkMode)
                    .padding()
            }.navigationTitle("Settings")
                
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
