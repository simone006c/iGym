//
//  iGymApp.swift
//  iGym
//
//  Created by ALESSIO COSENZA on 28/04/23.
//

import SwiftUI

@main
struct iGymApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
