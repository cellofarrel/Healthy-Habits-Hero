import SwiftUI

struct EatGameView: View {
    @Binding var currentScene: EatGameHandler.SceneType
    @State private var foodContainer: [String] = ["", "", "", "", ""]
    @State private var selectedFood: String? = nil
    @State private var animatePop = false
    
    let foodOptions: [String: [String]] = [
        "Proteins": ["🍗", "🥩", "🍳", "🧀", "🥓", "🐟"],
        "Carbs": ["🍞", "🍚", "🥐", "🥖", "🍝", "🥞"],
        "Vegetables": ["🥦", "🥕", "🌽", "🥬", "🍆", "🫑"],
        "Fruits": ["🍎", "🍌", "🍓", "🍇", "🍍", "🥭"],
        "Drinks": ["🥤", "🧃", "☕️", "🍵", "🥛", "🍹"]
    ]
    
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
                
                Text("Create a Balanced Meal")
                    .font(.largeTitle)
                    .bold()
                
                HStack(spacing: 20) {
                    VStack {
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.green.opacity(0.3))
                                .frame(width: 400, height: 400)
                            
                            VStack(spacing: 15) {
                                HStack(spacing: 15) {
                                    foodSquare(index: 0)
                                    foodSquare(index: 1)
                                }
                                HStack(spacing: 15) {
                                    foodSquare(index: 2)
                                    foodSquare(index: 3)
                                }
                            }
                            
                            Circle()
                                .fill(Color.green.opacity(0.5))
                                .frame(width: 100, height: 100)
                                .overlay(
                                    Text(foodContainer[4])
                                        .font(.largeTitle)
                                )
                        }
                    }
                    
                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {
                            ForEach(foodOptions.keys.sorted(), id: \.self) { category in
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(category)
                                        .font(.headline)
                                    
                                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 5), count: 3), spacing: 5) {
                                        ForEach(foodOptions[category]!, id: \.self) { food in
                                            Text(food)
                                                .font(.largeTitle)
                                                .padding(10)
                                                .background(selectedFood == food ? Color.blue.opacity(0.3) : Color.white.opacity(0.5))
                                                .cornerRadius(10)
                                                .onTapGesture {
                                                    placeFood(for: category, with: food)
                                                    AudioManager.shared.playSoundEffect(named: "pop")
                                                    withAnimation(.easeOut(duration: 0.2)) {
                                                        animatePop = true
                                                        selectedFood = food
                                                    }
                                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                                                        animatePop = false
                                                    }
                                                }
                                                .scaleEffect(animatePop && selectedFood == food ? 1.2 : 1.0)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    .frame(maxHeight: 500)
                }
                .padding()
                
                Spacer()
                
                Button(action: {
                    if foodContainer.allSatisfy({ !$0.isEmpty }) {
                        currentScene = .result(20)
                    }
                }) {
                    Text("Finish Meal")
                        .bold()
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }
                .disabled(foodContainer.contains { $0.isEmpty })
            }
            .padding()
        }
    }
    
    @ViewBuilder
    private func foodSquare(index: Int) -> some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(Color.green.opacity(0.5))
            .frame(width: 150, height: 150)
            .overlay(
                Text(foodContainer[index])
                    .font(.largeTitle)
            )
    }
    
    private func placeFood(for category: String, with food: String) {
        switch category {
        case "Proteins":
            foodContainer[0] = food
        case "Carbs":
            foodContainer[1] = food
        case "Vegetables":
            foodContainer[2] = food
        case "Fruits":
            foodContainer[3] = food
        case "Drinks":
            foodContainer[4] = food
        default:
            break
        }
    }
}
