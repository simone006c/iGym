

import SwiftUI

struct PlayView: View {
    
    @Binding var esName: String
    @Binding var dismissFlag: Bool
    
    @State var text1: Bool = true
    @State var textRow1: Bool = false
    @State var textRow2: Bool = false
    @State var textRow3: Bool = false
    @State var textChin1: Bool = false
    @State var textChin2: Bool = false
    @State var textChin3: Bool = false
    @State var textBiceps1: Bool = false
    @State var textBiceps2: Bool = false
    @State var textBiceps3: Bool = false
    @State var textPush1: Bool = false
    @State var textPush2: Bool = false
    @State var textPush3: Bool = false
    @State var textSi: Bool = false
    @State var textNo: Bool = false
    @State var textRepeat: Bool = false
    @State var textFinish: Bool = false
    @State var countDownTimer = 3
    @State var timerRunning = false
    @State var showTimer = false
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    
    var body: some View {
        
        if text1 {
            VStack{
                Text("Sei pronto per l'esercizio \(esName)?")
                    .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding()
                    .foregroundColor(Color.init(hex: "E82E45"))
                    .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                    
                HStack{
                    Button(action: {
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1, execute: {
                            withAnimation(.easeInOut(duration: 1.0)){
                                self.text1 = false
                                self.textSi = true
                                self.timerRunning = true
                                self.showTimer = true
                            }
                        })
                                }) {
                                    Text("Si")
                                        .foregroundColor(.white)
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .padding()
                                        .frame(width: 80, height: 40)
                                        .background(Color.green)
                                        .cornerRadius(20)
                                }
                    
                    Button(action: {
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1, execute: {
                            withAnimation(.easeInOut(duration: 1.0)){
                                self.text1 = false
                                self.textNo = true
                            }
                        })
                    }) {
                        Text("No")
                            .foregroundColor(.white)
                            .font(.title)
                            .fontWeight(.bold)
                            .padding()
                            .frame(width: 80, height: 40)
                            .background(Color.init(hex: "E82E45"))
                            .cornerRadius(20)
                    }
                }
            }
        } else if textSi {
            VStack{
                Text("Iniziamo!")
                    .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .padding()
                    .foregroundColor(Color.init(hex: "E82E45"))
                    .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                    .onAppear{
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 3.5, execute: {
                            withAnimation(.easeInOut(duration: 1.0)){
                                textRow1 = true
                                textChin1 = true
                                textBiceps1 = true
                                textPush1 = true
                                textSi = false
                            }
                        })
                    }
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
            }
        } else if textNo {
            Text("Peccato...")
                .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding()
                .foregroundColor(Color.init(hex: "E82E45"))
                .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                .onAppear{
                    DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 2, execute: {
                        withAnimation(.easeInOut(duration: 1.0)){
                            dismissFlag = false
                        }
                    })
                }
        }
            // ROW
            if esName == "Row" {
                if textRow1 {
                    Text("1. Posiziona sulla panca il ginocchio e la mano opposta al lato da allenare.")
                        .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding()
                        .foregroundColor(Color.init(hex: "E82E45"))
                        .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                        .onAppear{
                            DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 5, execute: {
                                withAnimation(.easeInOut(duration: 1.0)){
                                    textRow1 = false
                                    textRow2 = true
                                }
                            })
                        }
                } else if textRow2 {
                    VStack{
                        Image("row1")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 200)
                            .padding(10)
                        
                        Text("2. Inclina il tronco in avanti portandolo il più possibile parallelo al pavimento e mantenendo il bacino in linea con le spalle e sposta la gamba omolaterale più indietro per lasciare spazio al manubrio quando questo viene sollevato.")
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                            .onAppear{
                                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 8, execute: {
                                    withAnimation(.easeInOut(duration: 1.0)){
                                        textRow2 = false
                                        textRow3 = true
                                    }
                                })
                            }
                    }
                } else if textRow3 {
                    VStack{
                        Image("row2")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 200)
                            .padding(10)
                        
                        Text("3. Da questa posizione, con il gomito completamente esteso, muovi l’omero verso l’alto (estensione) enfatizzando l’adduzione della scapola.")
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                            .onAppear{
                                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 5, execute: {
                                    withAnimation(.easeInOut(duration: 1.0)){
                                        textRow3 = false
                                        textFinish = true
                                    }
                                })
                            }
                    }
                }
                //CHIN UP
            } else if esName == "Chin up" {
                    if textChin1 {
                        VStack{
                            Image("chinup")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 200)
                                .padding(10)
                            
                            Text("1. Impugna la sbarra con la presa inversa a braccia distese, con la larghezza della presa che supera di poco l’ampiezza delle spalle.")
                                .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                                .padding()
                                .foregroundColor(Color.init(hex: "E82E45"))
                                .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                                .onAppear{
                                    DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 5, execute: {
                                        withAnimation(.easeInOut(duration: 1.0)){
                                            textChin1 = false
                                            textChin2 = true
                                        }
                                    })
                                }
                        }
                    } else if textChin2 {
                        VStack{
                            
                            Text("2. Assicurati di non oscillare e di stabilizzare le tue scapole: per farlo dovrai tenere le spalle lontano dalle orecchie e il petto leggermente aperto.")
                                .font(.title)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                                .padding()
                                .foregroundColor(Color.init(hex: "E82E45"))
                                .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                                .onAppear{
                                    DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 5, execute: {
                                        withAnimation(.easeInOut(duration: 1.0)){
                                            textChin2 = false
                                            textChin3 = true
                                        }
                                    })
                                }
                        }
                    } else if textChin3 {
                        VStack{
                            Image("chinup1")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 200)
                                .padding(10)
                            
                            Text("3. A questo punto portati verso la sbarra andando con il mento sopra e avanti rispetto ad essa.")
                                .font(.title)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                                .padding()
                                .foregroundColor(Color.init(hex: "E82E45"))
                                .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                                .onAppear{
                                    DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 6, execute: {
                                        withAnimation(.easeInOut(duration: 1.0)){
                                            textChin3 = false
                                            textFinish = true
                                        }
                                    })
                                }
                        }
                    }
                //BICEPS
            } else if esName == "Biceps" {
                if textBiceps1 {
                    VStack{
                        Image("biceps1")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 200)
                            .padding(10)
                        
                        Text("1.La posizione di partenza prevede che si abbiano le braccia perpendicolari al suolo ed si impugnino i manubri con una presa neutra (palmi rivolti verso l’interno, verso il tronco)")
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                            .onAppear{
                                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 5, execute: {
                                    withAnimation(.easeInOut(duration: 1.0)){
                                        textBiceps1 = false
                                        textBiceps2 = true
                                    }
                                })
                            }
                    }
                } else if textBiceps2 {
                    VStack{
                        Image("biceps2")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 200)
                            .padding(10)
                        
                        Text("2. Fletti il gomito e continua la flessione fino al grado massimo di accorciamento muscolare del bicipite brachiale.")
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                            .onAppear{
                                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 5, execute: {
                                    withAnimation(.easeInOut(duration: 1.0)){
                                        textBiceps2 = false
                                        textBiceps3 = true
                                    }
                                })
                            }
                    }
                } else if textBiceps3 {
                    VStack{
                        HStack{
                            
                            Image("biceps1")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 200)
                                .padding(10)
                            
                            Image("biceps2")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(height: 200)
                                .padding(10)
                            
                        }
                        Text("3. Ripercorri la precedente fase ed estendi l’omero; il bicipite si oppone alla forza di gravità rallentando il movimento e mantenendo la tensione.")
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                            .onAppear{
                                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 6, execute: {
                                    withAnimation(.easeInOut(duration: 1.0)){
                                        textBiceps3 = false
                                        textFinish = true
                                    }
                                })
                            }
                    }
                }
                //PUSH UP
            } else if esName == "Push up" {
                if textPush1 {
                    VStack{
                        Text("1. L’esecuzione corretta prevede di posizionarsi in un set up da plank sulle mani:\n")
                            .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                            .onAppear{
                                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 10, execute: {
                                    withAnimation(.easeInOut(duration: 1.0)){
                                        textPush1 = false
                                        textPush2 = true
                                    }
                                })
                            }
                        Text("-mani a terra\n-gomiti in blocco articolare\n-glutei tesi\n-addome teso")
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.leading)
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                    }
                } else if textPush2 {
                    VStack{
                        Image("pushup1")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 200)
                            .padding(10)
                        
                        Text("2. Da questa posizione di partenza assicurati di allontanare le spalle dalle orecchie e di avvicinare leggermente le scapole tra loro")
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                            .onAppear{
                                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 5, execute: {
                                    withAnimation(.easeInOut(duration: 1.0)){
                                        textPush2 = false
                                        textPush3 = true
                                    }
                                })
                            }
                    }
                } else if textPush3 {
                    VStack{
                        Image("pushup2")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 200)
                            .padding(10)
                        
                        Text("3. Una volta settate le spalle, piega i gomiti e arriva a sfiorare il suolo. Ora non ti resta che spingere e ripetere per svariate volte.")
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                            .padding()
                            .foregroundColor(Color.init(hex: "E82E45"))
                            .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                            .onAppear{
                                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 6, execute: {
                                    withAnimation(.easeInOut(duration: 1.0)){
                                        textPush3 = false
                                        textFinish = true
                                    }
                                })
                            }
                    }
                }
            }
            
            if textFinish {
                VStack{
                    Text("Hai finito?")
                        .font(/*@START_MENU_TOKEN@*/.largeTitle/*@END_MENU_TOKEN@*/)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                        .padding()
                        .foregroundColor(Color.init(hex: "E82E45"))
                        .transition(.asymmetric(insertion: .opacity, removal: .opacity))
                        
                    HStack{
                        Button(action: {
                            DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1, execute: {
                                withAnimation(.easeInOut(duration: 1.0)){
                                    dismissFlag = false
                                    
                                }
                            })
                                    }) {
                                        Text("Si")
                                            .foregroundColor(.white)
                                            .font(.title)
                                            .fontWeight(.bold)
                                            .padding()
                                            .frame(width: 80, height: 40)
                                            .background(Color.green)
                                            .cornerRadius(20)
                                    }
                        
                        Button(action: {
                            DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1, execute: {
                                withAnimation(.easeInOut(duration: 1.0)){
                                    textRow1 = true
                                    textChin1 = true
                                    textBiceps1 = true
                                    textPush1 = true
                                }
                            })
                        }) {
                            Text("Ripeti")
                                .foregroundColor(.white)
                                .font(.title)
                                .fontWeight(.bold)
                                .padding()
                                .frame(width: 150, height: 40)
                                .background(Color.init(hex: "E82E45"))
                                .cornerRadius(20)
                        }
                    }
                }
            }
        
        
    }
}

struct PlayView_Previews: PreviewProvider {
    static var previews: some View {
        PlayView(esName: .constant(""), dismissFlag: .constant(true))
    }
}
