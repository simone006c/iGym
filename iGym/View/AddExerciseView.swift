

import SwiftUI

struct AddExerciseView: View {
    @Environment(\.managedObjectContext) private var viewContext
    // variabile di dismiss della sheet
    @Binding var dismissFlag: Bool
    
    @ObservedObject var scheda: SchedaEntity
    
    @State private var selection: String = "Chin up"
    @State private var serieSelection: Int = 1
    @State private var repsSelection: Int = 1
    @State private var weigthSelection: Float = 0
    
    let excercises: [String] = [
    "Squat", "Chin up", "Push up", "Biceps", "Row"]
    
    var body: some View {
        
                VStack{
                    HStack{
                        Text("Tipo Esercizio:")
                            .fontWeight(.bold)
                        Picker(
                            
                            selection: $selection,
                            label: /*@START_MENU_TOKEN@*/Text("Picker")/*@END_MENU_TOKEN@*/,
                            content: {
                                ForEach(excercises, id: \.self) { option in
                                    Text(option)
                                        .tag(option)
                                }
                                
                            })
                        
                    }
                    HStack{
                        Text("N° serie")
                            .fontWeight(.bold)
                        Picker(selection: $serieSelection,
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
                        Picker(selection: $repsSelection,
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
                        TextField("0.0", value: $weigthSelection, formatter: NumberFormatter())
                            .keyboardType(.decimalPad)
                            .frame(width: 40, alignment: .center)
                            .foregroundColor(.red)
                        
                        Text("kg")
                            .fontWeight(.bold)
                    }.frame(alignment: .center)
                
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
    
    func salva(){
        
        let esercizio = EsercizioEntity(context: viewContext)
        esercizio.codice = UUID().uuidString
        esercizio.nome = selection
        esercizio.ripetizioni = Int16(repsSelection)
        esercizio.serie = Int16(serieSelection)
        esercizio.peso = weigthSelection 
        esercizio.scheda = scheda
        
        do{
            try self.viewContext.save()
        } catch {
            print(error.localizedDescription)
        }
        
        dismissFlag = false
    }
}

struct AddView_Previews: PreviewProvider {
    static var previews: some View {
        AddExerciseView(dismissFlag: .constant(true), scheda : SchedaEntity())
    }
}
