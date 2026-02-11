
import SwiftUI

struct AddWorkoutView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @Binding var dismissFlag: Bool
    
    @State var nome: String = ""
    //controlla presenza di allert nel caso non compilo il campo
    @State var isAlertPresented : Bool = false
    
    // gestisco la modifica
    var scheda: SchedaEntity?
    
    
    var body: some View {
        VStack {
            
            Spacer()
            
            TextField("Nome scheda", text: $nome)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
                
                
                
             
            Spacer()
            
            Button(action: {
                salva()
            }, label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color.black, lineWidth: 3)
                        .background(Color.init(hex: "E82E45"))
                        .cornerRadius(6)
                        .frame(minWidth: 0, maxWidth: .infinity)
                        .frame(height: 52)
                    Text("Aggiungi scheda")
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
        .navigationTitle("Add workout")
        .accentColor(.red)
        
    }
    
    func salva(){
        if(nome.isEmpty){
            isAlertPresented = true
        } else {
            
            if let selectedScheda = self.scheda{
                // faccio la modifica
                selectedScheda.nome = nome
            } else {
                // aggiungo
                let scheda = SchedaEntity(context: viewContext)
                scheda.nome = nome
                scheda.codice = UUID().uuidString
                
            }
            do{
                try self.viewContext.save()
            } catch {
                print(error.localizedDescription)
            }
            
            dismissFlag = false
        }
        
    }
}


struct AddWorkoutView_Previews: PreviewProvider {
    static var previews: some View {
        AddWorkoutView(dismissFlag: .constant(true))
    }
}
