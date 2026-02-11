import Foundation
import CoreData


extension EsercizioEntity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<EsercizioEntity> {
        return NSFetchRequest<EsercizioEntity>(entityName: "EsercizioEntity")
    }

    @NSManaged public var codice: String?
    @NSManaged public var nome: String?
    @NSManaged public var peso: Float
    @NSManaged public var ripetizioni: Int16
    @NSManaged public var serie: Int16
    @NSManaged public var scheda: SchedaEntity?

    public var getCodice: String{
        codice ?? "Codice Sconosciuto"
    }
    
    public var getNome: String{
        nome ?? "Nome Sconosciuto"
    }
}

extension EsercizioEntity : Identifiable {

}
