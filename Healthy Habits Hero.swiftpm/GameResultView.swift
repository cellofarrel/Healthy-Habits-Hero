import SwiftUI

enum GameType {
    case sleep, eat, exercise
    
    var title: String {
        switch self {
        case .sleep: return "Sleep Result"
        case .eat: return "Eat Result"
        case .exercise: return "Exercise Result"
        }
    }
    
    var message: String {
        switch self {
        case .sleep:
            return "Great job! 🎉 You helped Rayne sleep well by helping him count sheep, and now he feels strong and energized. Rayne feels stronger and ready to start his day and adventures!"
        case .eat:
            return "Nice work! You learned how to spot a balanced meal and guided Rayne to make healthier food choices. Now, he has the energy to take on new challenges!"
        case .exercise:
            return "Well done! 🏃‍♂️ You helped Rayne stay active by doing exercise with him. His body feels strong, and he’s ready for more adventures!"
        }
    }
}

struct GameResultView: View {
    let gameType: GameType
    let score: Int
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 162/255, green: 214/255, blue: 249/255)
                    .ignoresSafeArea()
                
                VStack {
                    Text(gameType.title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.top, 20)
                    
                    if gameType == .eat {
                        Text("Success")
                            .font(.title)
                            .fontWeight(.bold)
                    } else {
                        Text("Score: \(score)")
                            .font(.title)
                            .fontWeight(.bold)
                    }
                    
                    Image("Result")
                        .resizable()
                        .scaledToFit()
                        .frame(width: UIScreen.main.bounds.width * 0.8)
                    
                    Text(gameType.message)
                        .font(.body)
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 12).fill(Color.white))
                        .shadow(radius: 3)
                        .padding()
                    
                    HStack(spacing: 20) {
                        NavigationLink(destination: QuestsView()) {
                            MainMenuButton(title: "Quests ⚔️")
                        }
                        NavigationLink(destination: AchievementsView()) {
                            MainMenuButton(title: "Achievements 🏆")
                        }
                        NavigationLink(destination: MainMenuView()) {
                            MainMenuButton(title: "Home 🏠")
                        }
                    }
                    .padding(.bottom, 20)
                }
            }
        }
    }
}
