import SwiftUI

struct SleepIntroView: View {
    @Binding var currentScene: SleepGameHandler.SceneType
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color(red: 162/255, green: 214/255, blue: 249/255)
                .ignoresSafeArea()
            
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
                
                Text("Sleep")
                    .font(.largeTitle)
                    .bold()
                
                HStack(alignment: .center, spacing: 200) {
                    Image("Sleep")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 0.4 * UIScreen.main.bounds.width)
                    
                    Text("""
                    In this quest, you will help Rayne sleep. In Rayne's dream, sheep will pop up, and it’s your job to help him count them. Tap on each sheep as they appear to guide Rayne toward a peaceful and healthy sleep.
                    """)
                    .font(.title2)
                    .multilineTextAlignment(.leading)
                    .padding()
                    .background(Color.white.opacity(0.5))
                    .cornerRadius(12)
                    .frame(maxWidth: 300)
                }
                .padding()
                
                Spacer()
                
                Text("Press anywhere to continue...")
                    .foregroundColor(.gray)
                    .padding()
            }
            
            Color.clear
                .contentShape(Rectangle())
                .onTapGesture {
                    currentScene = .game
                }
        }
    }
}
