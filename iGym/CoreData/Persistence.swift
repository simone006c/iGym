import Foundation
import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    static var preview: PersistenceController = {
        let result = PersistenceController(inMemory: true)
        let viewContext = result.container.viewContext
        
        let newScheda = SchedaEntity(context: viewContext)
        newScheda.nome = "Scheda 1"
        let esercizio = EsercizioEntity(context: viewContext)
        esercizio.nome = "Squat"
        esercizio.ripetizioni = 2
        esercizio.serie = 2
        esercizio.peso = 10
        esercizio.scheda = newScheda
        
        do {
            try viewContext.save()
        } catch {
            // Replace this implementation with code to handle the error appropriately.
            // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }
        return result
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "CoreData")
        if inMemory {
            container.persistentStoreDescriptions.first!.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores(completionHandler: { (storeDescription, error) in
            if let error = error as NSError? {
                // Replace this implementation with code to handle the error appropriately.
                // fatalError() causes the application to generate a crash log and terminate. You should not use this function in a shipping application, although it may be useful during development.

                /*
                 Typical reasons for an error here include:
                 * The parent directory does not exist, cannot be created, or disallows writing.
                 * The persistent store is not accessible, due to permissions or data protection when the device is locked.
                 * The device is out of space.
                 * The store could not be migrated to the current model version.
                 Check the error message to determine what the actual problem was.
                 */
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        })
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
    
    func fetchScheda(predicate: NSPredicate?) -> [SchedaEntity] {
            let request: NSFetchRequest<SchedaEntity> = SchedaEntity.fetchRequest()
            
            //sort order
            let sortOrder = NSSortDescriptor(key: "nome", ascending: true)
            request.sortDescriptors = [sortOrder]
            
            if let predicate = predicate {
                request.predicate = predicate
            }
            
            do {
                return try container.viewContext.fetch(request)
            } catch {
                return []
            }
        }
}
