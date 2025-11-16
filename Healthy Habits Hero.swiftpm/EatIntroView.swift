import SwiftUI

struct EatIntroView: View {
    @Binding var currentScene: EatGameHandler.SceneType
    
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
                
                Text("Eat")
                    .font(.largeTitle)
                    .bold()
                
                HStack(alignment: .center, spacing: 200) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.green.opacity(0.3))
                            .frame(width: 400, height: 400)
                        
                        VStack(spacing: 15) {
                            HStack(spacing: 15) {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.green.opacity(0.5))
                                    .frame(width: 150, height: 150)
                                
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.green.opacity(0.5))
                                    .frame(width: 150, height: 150)
                            }
                            HStack(spacing: 15) {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.green.opacity(0.5))
                                    .frame(width: 150, height: 150)
                                
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.green.opacity(0.5))
                                    .frame(width: 150, height: 150)
                            }
                        }
                        
                        Circle()
                            .fill(Color.green.opacity(0.5))
                            .frame(width: 100, height: 100)
                    }
                    Text("""
                    At this desk, you have the opportunity to create a balanced meal for Rayne. From a selection of proteins, carbohydrates, vegetables, fruits, and drinks, you must include one item from each category to craft a complete, nutritious, and delicious meal.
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
