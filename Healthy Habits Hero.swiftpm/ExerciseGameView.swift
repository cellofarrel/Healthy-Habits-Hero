import SwiftUI

struct ExerciseGameView: View {
    @Binding var currentScene: ExerciseGameHandler.SceneType
    @Environment(\.dismiss) var dismiss
    
    @State private var timerProgress: CGFloat = 0.0
    @State private var score = 0
    @State private var timeLeft = 30
    @State private var animateImage = false
    
    let timer = Timer.publish(every: 0.005, on: .main, in: .common).autoconnect()
    let countdownTimer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            Color(red: 162/255, green: 214/255, blue: 249/255)
                .ignoresSafeArea()
                .onTapGesture {
                    handleTap()
                }
            
            VStack {
                HStack {
                    Button(action: { dismiss() }) {
                        Image(systemName: "arrow.left.circle.fill")
                            .resizable()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.yellow)
                            .padding()
                    }
                    Spacer()
                }
                
                Text("Exercise")
                    .font(.largeTitle)
                    .bold()
                
                HStack(alignment: .center, spacing: 50) {
                    Image("Exercise")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 0.4 * UIScreen.main.bounds.width)
                        .scaleEffect(animateImage ? 1.2 : 1.0)
                        .animation(.easeInOut(duration: 0.2), value: animateImage)
                    
                    VStack {
                        Text("Score: \(score)")
                            .font(.title)
                            .bold()
                        
                        Text("Time Left: \(timeLeft)")
                            .font(.title)
                            .bold()
                    }
                }
                .padding()
                
                GeometryReader { geometry in
                    let barWidth = geometry.size.width * 0.4
                    let greenZoneWidth = barWidth * 0.2
                    let greenZoneStart = barWidth * 0.4
                    
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 6)
                            .frame(width: barWidth, height: 6)
                            .foregroundColor(.red)
                        
                        Rectangle()
                            .fill(Color.green)
                            .frame(width: greenZoneWidth, height: 6)
                            .offset(x: greenZoneStart)
                        
                        Rectangle()
                            .fill(Color.white)
                            .frame(width: 3, height: 6)
                            .offset(x: timerProgress * barWidth)
                            .animation(.linear(duration: 0.005), value: timerProgress)
                    }
                    .frame(width: barWidth)
                    .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                }
                .frame(height: 40)
                
                Spacer()
                
                Text("Tap anywhere when the bar is in the green zone!")
                    .foregroundColor(.gray)
                    .padding(.bottom, 20)
            }
            .onReceive(timer) { _ in
                timerProgress += 0.0025
                if timerProgress > 1.0 {
                    timerProgress = 0.0
                }
            }
            .onReceive(countdownTimer) { _ in
                if timeLeft > 0 {
                    timeLeft -= 1
                } else {
                    currentScene = .result(score)
                }
            }
        }
    }
    
    private func handleTap() {
        let greenStart = 0.4
        let greenEnd = 0.65
        
        if timerProgress >= greenStart && timerProgress <= greenEnd {
            score += 1
            triggerImageAnimation()
            AudioManager.shared.playSoundEffect(named: "pop")
        }
    }
    
    private func triggerImageAnimation() {
        animateImage = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            animateImage = false
        }
    }
}
