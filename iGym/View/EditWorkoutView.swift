

import SwiftUI

struct EditWorkoutView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Binding var dismissFlag : Bool
    
    @State var nome: String = ""
    //controlla presenza di allert nel caso non compilo il campo
    @State var isAlertPresented : Bool = false
    
    @Binding var codice: String 
    
    @FetchRequest(entity: SchedaEntity.entity(), sortDescriptors: []) var schede: FetchedResults<SchedaEntity>
    
    
    var body: some View {
        VStack {
            ForEach(schede, id: \.self){ scheda in
                if scheda.getCodice == codice {
                    Spacer()
                    
                    TextField("Nome scheda", text: $nome)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .padding()
                        .onAppear{
                            nome = scheda.getNome
                            print(codice)
                        }
                    
                    Spacer()
                    
                    Button(action: {
                        //modifica
                        edit(scheda: scheda, nome: nome)
                        
                    }, label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 6)
                                .stroke(Color.black, lineWidth: 3)
                                .background(Color.init(hex: "E82E45"))
                                .cornerRadius(6)
                                .frame(minWidth: 0, maxWidth: .infinity)
                                .frame(height: 52)
                            Text("Modifica nome")
                                .bold()
                                .foregroundColor(.black)
                        }
                        .frame(minWidth: 0, maxWidth: .infinity, minHeight: 52)
                    })
                    .padding()
                    .alert(isPresented: $isAlertPresented, content: {
                        Alert(
                            title: Text("Attenzione!"),
                            message: Text("Inserire il nome della scheda"),
                            dismissButton: .default(Text("Ok"))
                        )
                    })
                }
            }
        }
        .navigationTitle("Edit workout")
        .accentColor(Color.init(hex: "E82E45"))
        
    }
    
    func edit(scheda: SchedaEntity, nome: String){
        if(nome.isEmpty){
            isAlertPresented = true
        } else {
            scheda.nome = nome
            do{
                try self.viewContext.save()
            } catch {
                print(error.localizedDescription)
            }
            dismissFlag = false
        }
    }
}

/*struct EditWorkoutView_Previews: PreviewProvider {
    static var previews: some View {
        EditWorkoutView(dismissFlag: .constant(true),editScheda: "si")
    }
}*/
