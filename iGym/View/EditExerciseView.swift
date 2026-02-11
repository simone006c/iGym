
import SwiftUI
import CoreData

struct EditExerciseView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) var dismiss
    
   @ObservedObject var esercizio: FetchedResults<EsercizioEntity>.Element
    
    @State private var name = "Squat"
    @State private var reps: Int = 1
    @State private var sets: Int = 1
    @State private var weight: Double = 0
    
    let excercises: [String] = [
        "Squat", "Chin up", "Push up", "Biceps", "Row"]
    
    var body: some View {
        VStack{
            HStack{
                Text("Tipo Esercizio:")
                    .fontWeight(.bold)
                Picker(
                    
                    selection: $name,
                    label: /*@START_MENU_TOKEN@*/Text("Picker")/*@END_MENU_TOKEN@*/,
                    content: {
                        ForEach(excercises, id: \.self) { option in
                            Text(option)
                                .tag(option)
                        }
                        
                    }).onAppear{
                        name = esercizio.getNome
                        sets = Int(esercizio.serie)
                        reps = Int(esercizio.ripetizioni)
                        weight = Double(esercizio.peso)
                    }
                
            }
            HStack{
                Text("N° serie")
                    .fontWeight(.bold)
                Picker(selection: $sets,
                       label: Text("Picker"),
                       content:{
                    ForEach(1..<6) { number in
                        Text("\(number)")
                            .tag(number)
                    }
                }).pickerStyle(MenuPickerStyle())
            }
            
            HStack{
                Text("N° ripetizioni")
                    .fontWeight(.bold)
                Picker(selection: $reps,
                       label: Text("Picker"),
                       content:{
                    ForEach(1..<20) { number in
                        Text("\(number)")
                            .tag(number)
                    }
                }).pickerStyle(MenuPickerStyle())
            }
            
            HStack{
                Text("Carico: ")
                    .fontWeight(.bold)
                TextField("0.0", value: $weight, formatter: NumberFormatter())
                    .keyboardType(.decimalPad)
                    .frame(width: 40, alignment: .center)
                    .foregroundColor(Color.init(hex: "E82E45"))
                
                Text("kg")
                    .fontWeight(.bold)
            }.frame(alignment: .center)
            
            Spacer()
            
            Button(action: {
                edit(esercizio: esercizio, nome: name, ripetizioni: reps, serie: sets, carico: Float(weight))
               
                dismiss()
            }, label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color.black, lineWidth: 3)
                        .background(Color.init(hex: "E82E45"))
                        .cornerRadius(6)
                        .frame(minWidth: 0, maxWidth: .infinity)
                        .frame(height: 52)
                    Text("Salva")
                        .bold()
                        .foregroundColor(.black)
                }
                .frame(minWidth: 0, maxWidth: .infinity, minHeight: 52)
            })
            
        }.accentColor(Color.init(hex: "E82E45"))
            .font(.title3)
            .padding()
    }
    
    func edit(esercizio: EsercizioEntity, nome: String, ripetizioni: Int, serie: Int, carico: Float){
        esercizio.nome = nome
        esercizio.ripetizioni = Int16(ripetizioni)
        esercizio.serie = Int16(serie)
        esercizio.peso = carico
        
        do{
            try self.viewContext.save()
        } catch {
            print(error.localizedDescription)
        }
        
        
    }
    
}

/*struct EditExerciseView_Previews: PreviewProvider {
    static var previews: some View {
        EditExerciseView(esercizio: EsercizioEntity())
    }
}*/
