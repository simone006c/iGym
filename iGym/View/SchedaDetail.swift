
import SwiftUI

struct SchedaDetail: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(entity: SchedaEntity.entity(), sortDescriptors: []) var schede: FetchedResults<SchedaEntity>
    // rendo le modifiche visibili in tempo reale
    @ObservedObject var scheda: SchedaEntity
    
    @State var refresh: Bool = false
    @State var isAddPresented: Bool = false
    @State var isCameraPresented: Bool = false
    @State var isPlayPresented: Bool = false
    @State var numeroSquat: Int = 1
    @State var esName : String = ""
    @State var es: String = ""
    
    var body: some View {
        List{
            ForEach(scheda.getEsercizi){ esercizio in
                NavigationLink(destination: EditExerciseView(esercizio: esercizio)){
                    HStack{
                        VStack{
                            HStack{
                                Text("Esercizio:")
                                    .bold()
                                    .foregroundColor(Color.init(hex: "E82E45"))
                                Text(esercizio.getNome)
                            }
                            HStack{
                                Text("Serie: ")
                                    .bold()
                                    .foregroundColor(Color.init(hex: "E82E45"))
                                Text("\(esercizio.serie)")
                            }
                            HStack{
                                Text("Ripetizioni: ")
                                    .bold()
                                    .foregroundColor(Color.init(hex: "E82E45"))
                                Text("\(esercizio.ripetizioni)")
                            }
                            HStack{
                                Text("Carico: ")
                                    .bold()
                                    .foregroundColor(Color.init(hex: "E82E45"))
                                Text(String(format: "%.2f", esercizio.peso))
                                Text(" kg")
                            }
                        }
                        .frame(width: 155)
                        
                        
                        
                        if (esercizio.getNome == "Squat") {
                            HStack {
                                Spacer()
                                Image(systemName: "camera").foregroundColor(Color.init(hex: "E82E45"))
                                    .padding()
                                    .contentShape(Rectangle()) // Definisce la forma interattiva come un rettangolo, corrispondente all'immagine
                                    .onTapGesture {
                                        numeroSquat = Int(esercizio.ripetizioni)
                                        isCameraPresented = true
                                        print(numeroSquat)
                                    }
                            }
                        } else {
                            HStack {
                                Spacer()
                                Image(systemName: "play")
                                    .font(.system(size: 20))
                                    .foregroundColor(Color.init(hex: "E82E45"))
                                    .padding()
                                    .contentShape(Rectangle()) // Definisce la forma interattiva come un rettangolo, corrispondente all'immagine
                                    .onTapGesture {
                                        isPlayPresented = true
                                        esName = esercizio.getNome
                                    }
                                    
                            }
                        }
                    }
                }
            }
            .onDelete(perform: cancella)
            
        }
        .sheet(isPresented: $isPlayPresented, content:{
            PlayView(esName: $esName, dismissFlag: $isPlayPresented)
        })
        .sheet(isPresented: $isAddPresented,
                content: {
            AddExerciseView(dismissFlag: $isAddPresented, scheda: scheda)
                .environment(\.managedObjectContext, viewContext)
        })
        .sheet(isPresented: $isCameraPresented, content: {
            SquatView(dismissFlag: $isCameraPresented, numeroSquat: $numeroSquat)
        })
        .navigationTitle("\(scheda.getNome)")
        .navigationBarItems(trailing: btnAdd)
    }
    
    var btnCamera: some View{
        Button(action: { isCameraPresented = true },
               label: {
            Image(systemName: "camera")
        })
    }
    
    
    var btnAdd: some View{
        Button(action: {
            isAddPresented = true
        }, label: {
            Text("Aggiungi")
                .font(.system(size: 20))
        })
    }
    
    func cancella(offsets: IndexSet){
        // cancella il singolo esercizio
        offsets.map {
            scheda.getEsercizi[$0]
        }.forEach(viewContext.delete)
        
        do{
            try self.viewContext.save()
        } catch {
            print(error.localizedDescription)
        }
    }
    
    
    
        

}

struct SchedaDetail_Previews: PreviewProvider {
    static var previews: some View {
        SchedaDetail(scheda: SchedaEntity(), numeroSquat: 1)
    }
}

