

import SwiftUI

struct WaitingView: View {
    
    @State var text1: Bool = true
    @State var text2: Bool = false
    @State var text3: Bool = false
    @State var text4: Bool = false
    @State var text5: Bool = false
    @State var text6: Bool = false
    
    @State var countDownTimer = 10
    @State var timerRunning = false
    @State var showTimer = false
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var numeroSquat: Int
    
    var body: some View {
        
        
        VStack{
            if showTimer {
                Text("\(countDownTimer)")
                    .onReceive(timer) { _ in
                        if countDownTimer > 0 && timerRunning {
                            countDownTimer -= 1
                        } else {
                            timerRunning = false
                        }
                    }
                    .font(.system(size: 80, weight: .bold))
                    .opacity(0.80)
            }
            
            if text1 {
                Text("Ciao!\nPreparati per fare \(numeroSquat) Squat!")
                    .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding()
                    .foregroundColor(Color.init(hex: "E82E45"))
                    .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                    .onAppear{
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 3, execute: {
                            withAnimation(.easeInOut(duration: 1.0)){
                                self.text1 = false
                                self.text2 = true
                                self.timerRunning = true
                                self.showTimer = true
                            }
                        })
                    }
            } else if text2 {
                Text("Hai 10 secondi di tempo per metterti in posizione...")
                    .multilineTextAlignment(.center)
                    .foregroundColor(Color.init(hex: "E82E45"))
                    .padding()
                    .bold()
                    .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                    .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                    .onAppear{
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 3, execute: {
                            withAnimation(.easeInOut(duration: 1.0)){
                                self.text2 = false
                                self.text3 = true
                            }
                        })
                    }
            } else if text3 {
                Text("Posa il telefono per terra appoggiato al muro")
                    .multilineTextAlignment(.center)
                    .padding()
                    .foregroundColor(Color.init(hex: "E82E45"))
                    .bold()
                    .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                    .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                    .onAppear{
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 4, execute: {
                            withAnimation(.easeInOut(duration: 1.0)){
                                self.text3 = false
                                self.text4 = true
                            }
                        })
                    }
            } else if text4 {
                Text("Inquadra tutto il tuo corpo")
                    .multilineTextAlignment(.center)
                    .padding()
                    .bold()
                    .foregroundColor(Color.init(hex: "E82E45"))
                    .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                    .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                    .onAppear{
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 4, execute: {
                            withAnimation(.easeInOut(duration: 1.0)){
                                self.text4 = false
                                self.text5 = true
                            }
                        })
                    }
            }
        }
    }
}

struct WaitingView_Previews: PreviewProvider {
    static var previews: some View {
        WaitingView(numeroSquat: 2)
    }
}
