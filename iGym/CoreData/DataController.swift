//
//  DataController.swift
//  iGym
//
//  Created by ALESSIO COSENZA on 09/05/23.
//

import Foundation
import CoreData

class DataController: ObservableObject {
    
    let container = NSPersistentContainer(name: "CoreData")
    
    init(){
        container.loadPersistentStores { desc, error in
            if let error = error{
                print("Failed to load the data \(error.localizedDescription)")
            }
        }
    }
    
    func save(context: NSManagedObjectContext) {
        do{
            try context.save()
            print("Data saved!!!")
        } catch {
            print("we could not save the data...")
        }
    }
}
