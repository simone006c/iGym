

import Foundation

import SwiftUI

struct SquatView: View {
    
    @StateObject var poseEstimator = PoseEstimator()
    @Binding var dismissFlag: Bool
    @State var waiting: Bool = true
    @State var completedText: Bool = false
    @Binding var numeroSquat : Int
    
    var body: some View {
        // faccio comparire una View per 10 secondi che mi spiega come posizionarmi per lo Squat
        if self.waiting {
            WaitingView(numeroSquat: numeroSquat)
                .onAppear{
                    print(numeroSquat)
                    DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 15, execute: {
                        self.waiting = false
                    })
                }
        } else {
            VStack {
                ZStack {
                    GeometryReader { geo in
                        CameraViewWrapper(poseEstimator: poseEstimator)
                        StickFigureView(poseEstimator: poseEstimator, size: geo.size)
                    }
                }.frame(width: UIScreen.main.bounds.size.width, height: UIScreen.main.bounds.size.width * 1920 / 1080, alignment: /*@START_MENU_TOKEN@*/.center/*@END_MENU_TOKEN@*/)
                HStack {
                    Text("Counter:")
                        .font(.system(size: 50))
                    Text(String(poseEstimator.squatCount))
                        .font(.system(size: 50))
                    // CONTROLLO QUANDO CHIUDERE LA SHEET
                        .onChange(of: poseEstimator.squatCount){ count in
                            if count == numeroSquat {
                                
                                completedText = true
                                // Avvia un timer per nascondere il testo dopo 2 secondi
                                Timer.scheduledTimer(withTimeInterval: 2, repeats: false) { _ in
                                    completedText = false
                                    dismissFlag = false
                                }
                            }
                        }
                    Image(systemName: "exclamationmark.triangle.fill")
                        .font(.largeTitle)
                        .foregroundColor(Color.init(hex: "E82E45"))
                        .opacity(poseEstimator.isGoodPosture ? 0.0 : 1.0)
                }
            }.overlay(Group {
                if completedText {
                    Text("Completato")
                        .foregroundColor(.green)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding()
                        .background(Color.white.opacity(0.8))
                        .cornerRadius(10)
                }
            }).padding()
        }
    }
    
    
}
