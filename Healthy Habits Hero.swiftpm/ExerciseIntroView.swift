import SwiftUI

struct ExerciseIntroView: View {
    @Binding var currentScene: ExerciseGameHandler.SceneType
    
    var body: some View {
        ZStack {
            Color(red: 162/255, green: 214/255, blue: 249/255)
                .ignoresSafeArea()
            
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
                
                Text("Exercise")
                    .font(.largeTitle)
                    .bold()
                
                HStack(alignment: .center, spacing: 200) {
                    Image("Exercise")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 0.4 * UIScreen.main.bounds.width)
                    
                    Text("""
                    It’s time to help Rayne stay active and energized! Tap the screen when the timing bar is in the green to keep Rayne running at the perfect pace.
                    
                    The goal is to hit as many green zones as possible to complete the run and give Rayne a boost of energy and strength.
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
