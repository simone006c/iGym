

import SwiftUI
import CoreData

struct WorkoutView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    // creo variabile che gestisce apertura e chiusura della sheet
    @State var isAddPresented: Bool = false
    @State var isUpdatePresented : Bool = false
    @State var codice: String = ""
    
    
    @FetchRequest(entity: SchedaEntity.entity(), sortDescriptors: [NSSortDescriptor(keyPath: \SchedaEntity.nome, ascending: true)]) var schede: FetchedResults<SchedaEntity>
    
    
    
    var title: some View{
        
        Text("Schede")
            .foregroundColor(.red)
        
    }
    
    //creo il bottone per aggiungere
    var btnAdd: some View{
        Button(action: {
            isAddPresented = true
        }, label: {
            Image(systemName: "plus")
                .font(.system(size: 20))
        })
    }
    
    // bottone per modificare
    var btnUpdate: some View{
        Button(action:{
            self.isUpdatePresented.toggle()
        }, label: {
            Text("Update")
        })
    }
    
    var body: some View {
        NavigationView {
            List{
                ForEach(schede, id: \.self){ scheda in
                    NavigationLink(
                        destination: SchedaDetail(scheda: scheda),
                        label: {
                            HStack{
                                SchedaPreview(scheda: scheda)
                            }
                        }).onLongPressGesture(perform: {
                            codice = scheda.getCodice
                            print(codice)
                        })
                }.onDelete(perform: cancella)
                    .contextMenu(menuItems: {
                        Button(action: {
                            isUpdatePresented = true
                            
                        },
                               label: {
                            Label("Rinomina", systemImage: "pencil")
                        })
                    })
            }.sheet(isPresented: $isAddPresented, content: {
                AddWorkoutView(dismissFlag: $isAddPresented)
                    .environment(\.managedObjectContext, viewContext)
                
            })
            .sheet(isPresented: $isUpdatePresented, content: {
                EditWorkoutView(dismissFlag: $isUpdatePresented, codice: $codice)
                    .environment(\.managedObjectContext, viewContext)
            })
            
            
            .navigationBarTitle("Schede")
            // inserisco nella navigationBar il bottone
            .navigationBarItems(trailing: btnAdd)
            .navigationBarItems(leading: EditButton())
            
        }.accentColor(Color.init(hex: "E82E45"))
    }
    
    func cancella(as offsets: IndexSet){
        for index in offsets{
            let scheda = schede[index]
            // elimino esercizi nella scheda
            for es in scheda.getEsercizi{
                viewContext.delete(es)
            }
            // elimino scheda
            viewContext.delete(scheda)
            
            do{
                try self.viewContext.save()
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    
    struct SchedaPreview: View{
        @ObservedObject var scheda: SchedaEntity
        
        var body: some View{
            VStack(alignment: .leading) {
                Text(scheda.getNome)
                    .font(.title2)
                    .foregroundColor(Color.init(hex: "E82E45"))
                Text("\(scheda.getEsercizi.count) esercizi")
                    .foregroundColor(.gray)
            }
        }
    }
}



struct WorkoutView_Previews: PreviewProvider {
    static var previews: some View {
        WorkoutView()
    }
}
