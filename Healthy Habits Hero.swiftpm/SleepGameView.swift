import SwiftUI

struct SleepGameView: View {
    @Binding var currentScene: SleepGameHandler.SceneType
    @State private var score = 0
    @State private var timeLeft = 30
    @State private var showSheep = false
    var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            Color(red: 162/255, green: 214/255, blue: 249/255).ignoresSafeArea()
            
            VStack {
                HStack {
                    Button(action: {
                        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                           let window = windowScene.windows.first {
                            window.rootViewController = UIHostingController(rootView: QuestsView())
                            window.makeKeyAndVisible()
                        }
                    }) {
                        Image(systemName: "arrow.left.circle.fill")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.yellow)
                            .padding()
                    }
                    Spacer()
                }
                
                Text("Sleep")
                    .font(.largeTitle)
                    .bold()
                
                HStack {
                    Text("Score: \(score)")
                        .font(.title)
                        .bold()
                    Spacer()
                    Text("Time Left: \(timeLeft)")
                        .font(.title)
                        .bold()
                }
                .padding(.horizontal, 40)
                
                Spacer()
                
                GeometryReader { geometry in
                    ZStack {
                        Color.white.opacity(0.5)
                            .cornerRadius(20)
                            .onTapGesture {
                                showSheep = true
                            }
                        
                        if showSheep {
                            SheepGameArea(
                                score: $score,
                                showSheep: $showSheep,
                                playAreaSize: CGSize(
                                    width: geometry.size.width * 0.9,
                                    height: geometry.size.height * 0.7
                                )
                            )
                        }
                    }
                    .frame(width: geometry.size.width * 0.9, height: geometry.size.height * 0.7)
                    .clipped()
                    .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                }
                
                Spacer()
                
                Text("Tap on the sheep to gain score")
                    .foregroundColor(.gray)
                    .padding()
            }
        }
        .onReceive(timer) { _ in
            if timeLeft > 0 {
                timeLeft -= 1
                showSheep = true
            } else {
                currentScene = .result(score)
            }
        }
    }
}

struct SheepGameArea: View {
    @Binding var score: Int
    @Binding var showSheep: Bool
    var playAreaSize: CGSize
    @State private var sheepPosition = CGPoint(x: 100, y: 100)
    @State private var showPop = false
    let padding: CGFloat = 150
    
    var body: some View {
        ZStack {
            if !showPop {
                Image("Sheep")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .position(sheepPosition)
                    .onAppear {
                        sheepPosition = CGPoint(
                            x: CGFloat.random(in: padding...(playAreaSize.width - padding)),
                            y: CGFloat.random(in: padding...(playAreaSize.height - padding))
                        )
                    }
                    .onTapGesture {
                        score += 1
                        AudioManager.shared.playSoundEffect(named: "pop")
                        showPopEffect()
                    }
            }
            
            if showPop {
                Image("Pop")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .position(sheepPosition)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                            showPop = false
                            showSheep = false
                        }
                    }
            }
        }
    }
    
    private func showPopEffect() {
        showPop = true
    }
}
