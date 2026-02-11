
import Foundation
import CoreData


extension SchedaEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<SchedaEntity> {
        return NSFetchRequest<SchedaEntity>(entityName: "SchedaEntity")
    }

    @NSManaged public var codice: String?
    @NSManaged public var nome: String?
    @NSManaged public var esercizi: NSSet?
    
    public var getCodice: String{
        codice ?? "Codice Sconosciuto"
    }
    
    public var getNome: String{
        nome ?? "Nome Sconosciuto"
    }
    
    public var getEsercizi: [EsercizioEntity]{
        let set = esercizi as? Set<EsercizioEntity> ?? []
        //ordina esercizi in base al codice
        return set.sorted{
            $0.getCodice > $1.getCodice
        }
    }
    

}

// MARK: Generated accessors for esercizi
extension SchedaEntity {

    @objc(addEserciziObject:)
    @NSManaged public func addToEsercizi(_ value: EsercizioEntity)

    @objc(removeEserciziObject:)
    @NSManaged public func removeFromEsercizi(_ value: EsercizioEntity)

    @objc(addEsercizi:)
    @NSManaged public func addToEsercizi(_ values: NSSet)

    @objc(removeEsercizi:)
    @NSManaged public func removeFromEsercizi(_ values: NSSet)

}

extension SchedaEntity : Identifiable {

}
