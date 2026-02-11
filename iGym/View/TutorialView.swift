

import SwiftUI
import AVKit
import AVFoundation


struct TutorialView: View {
    let exercises: [Exercise] = [
        Exercise(name: "Squat", imageName: "squat", description: "Lo squat è un esercizio che coinvolge i muscoli delle gambe e dei glutei.", video: "IMG_9158", detail: "Lo Squat consiste nel movimento di accosciata, ovvero il piegamento sulle gambe.Può essere eseguito a corpo libero o con un bilanciere posizionato sulle spalle. Si parte, inizialmente, in piedi, con spalle, bacino e caviglia allineati sullo stesso asse. Posizione eretta.Attraverso la flessione simultanea di anca, ginocchio e caviglia si raggiunge la posizione di accosciata o “affondo”.A questo movimento di discesa (fase negativa), segue quello di risalita (fase positiva).", muscles: ["Glutei", "Quadricipiti", "Femorali"], mistakes: ["Non piegare le ginocchia ma spingi indietro i glutei", "Non spingere le ginocchia indietro ma tienile in linea con le dita dei piedi", "Guarda davanti a te e non incurvare la schiena"], sug: "Assicuratevi che le gambe siano in linea con la larghezza delle spalle e portate il peso sui talloni spingendo verso l'alto"),
        Exercise(name: "Push-up", imageName: "pushup", description: "I push-up sono un esercizio per il torace, le spalle e i tricipiti.", video: "IMG_9161", detail: "Il termine “Pushup”, spinta verso l'alto, di fatto non è altro che la descrizione del movimento che si compie per fare questo esercizio, ossia sollevare il proprio corpo da terra spingendosi con le braccia verso l'alto.Molte volte vengono chiamati erroneamente flessioni, altre volte in maniera più corretta piegamenti sulle braccia.", muscles: ["Pettorali", "Deltoide","tricipite brachiale"], mistakes: ["Non piegare le ginocchia ma spingi indietro i glutei", "Non spingere le ginocchia indietro ma tienile in linea con le dita dei piedi", "Guarda davanti a te e non incurvare la schiena"], sug: " Concentrati nel mantenere una linea dritta dalla testa ai piedi attivando correttamente il core ed eseguendo il movimento nella sua interezza piegando ed estendendo completamente i gomiti"),
        Exercise(name: "Biceps", imageName: "biceps", description: "L'esercizio per i bicipiti coinvolge il sollevamento pesi per il braccio superiore.", video: "IMG_9160", detail: "Biceps curl o flessione dei bicipiti brachiali è il nome di un gruppo esercizi destinati al potenziamento muscolare che sfruttano per lo più il concetto del resistance training o sovraccarico (manubri, bilanciere, cavi, macchine isotoniche, elastici).", muscles: ["Bicipiti"], mistakes: ["Non piegare le ginocchia ma spingi indietro i glutei", "Non spingere le ginocchia indietro ma tienile in linea con le dita dei piedi", "Guarda davanti a te e non incurvare la schiena"], sug: "Concentrati nel piegare ed estendere completamente il gomito, con quest'ultimo che deve rimanere vicino al busto e non deve oscillare avanti e dietro "),
        Exercise(name: "Row", imageName: "row", description: "L'esercizio del rematore è utile per rafforzare i muscoli dorsali.", video: "IMG_9162", detail: "Quello del rematore, in inglese bent over row o barbel row, è un piccolo gruppo di esercizi appartenente all'insieme dei fondamentali per l'allenamento della schiena alta e delle spalle posteriori.Da molti inteso come fosse un singolo gesto da poter svolgere in molte varianti, la variabile esecuzione del rematore può tuttavia implicare notevoli differenze nella stimolazione neuro-muscolare e quindi di risultati.", muscles: ["Dorsali", "Deltoide posteriore", "Grande Rotondo", "Trapezio spinale"], mistakes: ["Non piegare le ginocchia ma spingi indietro i glutei", "Non spingere le ginocchia indietro ma tienile in linea con le dita dei piedi", "Guarda davanti a te e non incurvare la schiena"], sug: "Nell’esercizio rematore con il manubrio concentrarsi nel mantenere la schiena neutra e quanto più parallela al suolo possibile, pensando di tirare mentre si apre il petto"),
        Exercise(name: "Chin-up", imageName: "chinup", description: "L'esercizio del chin up allena i muscoli delle spalle e dei dorsali.", video: "IMG_9159", detail: "Le trazioni alla sbarra o pull-up o chin-up sono un esercizio callistenico multiarticolare basato sul movimento di trazione verticale, ovvero di adduzione frontale e/o laterale dell'omero, associato a flessione dell'avambraccio sul braccio.", muscles: ["Gran Dorsale", "Grande rotondo", "Bicipiti", "Romboidi", "Trapezio medio", "Trapezio inferiore"], mistakes: ["Non piegare le ginocchia ma spingi indietro i glutei", "Non spingere le ginocchia indietro ma tienile in linea con le dita dei piedi", "Guarda davanti a te e non incurvare la schiena"], sug: "concentrarsi a mantenere una linea dritta attivando correttamente il core, piegando ed estendendo completamente i gomiti mentre si cerca di superare la sbarra con il mento")
    ]
    
    var body: some View {
        NavigationView {
            List(exercises) { exercise in
                NavigationLink(destination: ExerciseDetailView(exercise: exercise)) {
                    HStack {
                        Image(exercise.imageName)
                            .resizable()
                            .frame(width: 50, height: 50)
                            .background(Color.clear)
                        VStack(alignment: .leading) {
                            Text(exercise.name)
                                .font(.title3)
                                .bold()
                                .foregroundColor(Color.init(hex: "E82E45"))
                            Text(exercise.description)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }.background(Color.clear)
                }
            }
            .navigationTitle("Tutorial")
        }.accentColor(Color.init(hex: "E82E45"))
    }
}



struct Exercise: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let description: String
    let video: String
    let detail: String
    let muscles: [String]
    let mistakes: [String]
    let sug: String
}


struct ExerciseDetailView: View {
    @AppStorage ("isDarkMode") private var isDarkMode = false
    let exercise: Exercise
   
    
    @State var playerSquat: AVPlayer?
    private let videoPlayerSize: CGSize = CGSize(width: 400, height: 300)
    @State private var currentPage = 0
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                
                Spacer(minLength: 280)
                
                VStack(alignment: .leading, spacing: 2){
                    
                    Text("Descrizione")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(Color.init(hex: "E82E45"))
                        .multilineTextAlignment(.leading)
                    
                    Divider()
                        .overlay(Color.init(hex: "E82E45"))
                    
                    Text(exercise.detail)
                        .font(.body)
                    
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 5)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.init(hex: "EFB7BF")!)
                            .shadow(color: (isDarkMode ? Color.white.opacity(0.5) : Color.gray.opacity(0.4)), radius: 3, x: 0, y: 3)
                    }
                )
                
                VStack(alignment: .leading, spacing: 2){
                    
                    Text("Muscoli allenati")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(Color.init(hex: "E82E45"))
                        .multilineTextAlignment(.leading)
                    
                    Divider()
                        .overlay(Color.init(hex: "E82E45"))
                    ForEach(0..<exercise.muscles.count){ index in
                        Text("-\(exercise.muscles[index])")
                            .font(.body)
                            .fontWeight(.bold)
                    }
                    
                    
                    
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 5)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(isDarkMode ? Color.init(hex: "1C1C1E")! : Color.white)
                            .shadow(color: (isDarkMode ? Color.white.opacity(0.5) : Color.gray.opacity(0.4)), radius: 3, x: 0, y: 3)
                    }
                )
                
                VStack(alignment: .leading, spacing: 2){
                    
                    Text("Errori da evitare")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(Color.init(hex: "E82E45"))
                        .multilineTextAlignment(.leading)
                    
                    Divider()
                        .overlay(Color.init(hex: "E82E45"))
                    
                    ForEach(0..<exercise.mistakes.count){ index in
                        HStack(spacing: 5){
                            Text("\(index+1)")
                                .font(.system(size: 20))
                                .fontWeight(.bold)
                                .foregroundColor(Color.init(hex: "E82E45"))
                                
                            
                            Divider()
                                .frame(width: 1.5)
                                .overlay(Color.init(hex: "E82E45"))
                            
                            Text("\(exercise.mistakes[index])")
                                .font(.body)
                        }
                        .padding(4)
                    }
                    
                    
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 5)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.init(hex: "EFB7BF")!)
                            .shadow(color: (isDarkMode ? Color.white.opacity(0.5) : Color.gray.opacity(0.4)), radius: 3, x: 0, y: 3)
                    }
                )
                
            
                
                VStack(alignment: .leading, spacing: 2){
                    
                    Text("Consigli")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(Color.init(hex: "E82E45"))
                        .multilineTextAlignment(.leading)
                    
                    Divider()
                        .overlay(Color.init(hex: "E82E45"))
                    
                    Text(exercise.sug)
                        .font(.body)
                    
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 5)
                .background(
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(isDarkMode ? Color.init(hex: "1C1C1E")! : Color.white)
                            .shadow(color: (isDarkMode ? Color.white.opacity(0.5) : Color.gray.opacity(0.4)), radius: 3, x: 0, y: 3)
                    }
                )
                
            }
            .padding()
        }
        .accentColor(Color.init(hex: "E82E45"))
        .navigationTitle("Tutorial \(exercise.name)")
        .overlay(alignment: .top) {
            if let player = playerSquat {
                VideoPlayer(player: player)
                    .frame(width: videoPlayerSize.width, height: videoPlayerSize.height)
                    .cornerRadius(10)
                    .onAppear {
                        player.play()
                        player.isMuted = true
                        addObserver()
                    }
                    .onDisappear {
                        player.pause()
                        removeObserver()
                    }
            }
        }
        .onAppear {
            guard let videoURL = Bundle.main.url(forResource: "\(exercise.video)", withExtension: "MOV") else {
                return
            }
            playerSquat = AVPlayer(url: videoURL)
        }
    }
    
    func addObserver() {
        
        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime,
                                               object: playerSquat?.currentItem,
                                               queue: nil) { notif in // 3
            playerSquat?.seek(to: .zero) // 4
            playerSquat?.play() // 5
        }
    }
    
    func removeObserver() {
        NotificationCenter.default.removeObserver(self,  // 6
                                                  name: .AVPlayerItemDidPlayToEndTime,
                                                  object: nil)
        
    }
    
}







struct TutorialView_Previews: PreviewProvider {
    static var previews: some View {
        TutorialView()
    }
}
