import SwiftUI

enum QuestType: String, CaseIterable, Identifiable, Codable {
    case sleep = "Sleep"
    case eat = "Eat"
    case exercise = "Exercise"
    
    var id: Self { self }
}

struct QuestsView: View {
    let backgroundColor = Color(red: 162/255, green: 214/255, blue: 249/255)
    
    let quests: [(quest: QuestType, description: String)] = [
        (.sleep, "Help your character get a good sleep by setting a good sleep routine and protecting him from bad dreams at night"),
        (.eat, "Help your character eat well by giving him healthy yet delicious foods that you can customize"),
        (.exercise, "Help your character move and stay active so he becomes stronger and healthier by playing exercise mini-games")
    ]
    
    @State private var selectedQuest: QuestType? = nil
    @AppStorage("questCompletionStatus") private var questCompletionStatusData: Data = Data()
    @State private var questCompletionStatus: [QuestType: Bool] = [
        .sleep: false,
        .eat: false,
        .exercise: false
    ]
    
    var body: some View {
        ZStack {
            backgroundColor.ignoresSafeArea()
            
            VStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white.opacity(0.6))
                    .frame(width: UIScreen.main.bounds.width * 0.9,
                           height: UIScreen.main.bounds.height * 0.8)
                    .overlay(
                        VStack {
                            Text("Quest")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .padding(.top, 5)
                                .foregroundColor(.black)
                            
                            HStack(spacing: 10) {
                                ForEach(quests, id: \.quest) { quest in
                                    Button(action: {
                                        selectedQuest = quest.quest
                                    }) {
                                        QuestCard(
                                            title: quest.quest.rawValue,
                                            description: quest.description,
                                            isCompleted: questCompletionStatus[quest.quest] ?? false
                                        )
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                            .padding(.horizontal)
                        }
                            .padding()
                    )
            }
        }
        .onAppear(perform: loadCompletionStatus)
        .fullScreenCover(item: $selectedQuest, content: { quest in
            switch quest {
            case .sleep:
                SleepGameHandler(onCompletion: {
                    completeQuest(quest: .sleep)
                })
            case .eat:
                EatGameHandler(onCompletion: {
                    completeQuest(quest: .eat)
                })
            case .exercise:
                ExerciseGameHandler(onCompletion: {
                    completeQuest(quest: .exercise)
                })
            }
        })
    }
    
    private func completeQuest(quest: QuestType) {
        DispatchQueue.main.async {
            questCompletionStatus[quest] = true
            saveCompletionStatus()
        }
    }
    
    private func saveCompletionStatus() {
        if let data = try? JSONEncoder().encode(questCompletionStatus) {
            questCompletionStatusData = data
        }
    }
    
    private func loadCompletionStatus() {
        if let savedStatus = try? JSONDecoder().decode([QuestType: Bool].self, from: questCompletionStatusData) {
            questCompletionStatus = savedStatus
        }
    }
}

struct QuestCard: View {
    let title: String
    let description: String
    let isCompleted: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            
            if let image = getImageForQuest() {
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 200, height: 200)
                    .padding(.top)
                
            } else {
                Text("Image not found")
                    .foregroundColor(.red)
            }
            
            Text(title)
                .font(.headline)
                .fontWeight(.bold)
            
            Text(description)
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
                .padding(.horizontal, 5)
            
            Spacer()
            
            Text(isCompleted ? "Completed ✅" : "Not Completed ❌")
                .font(.footnote)
                .fontWeight(.bold)
                .foregroundColor(isCompleted ? .green : .red)
        }
        .padding()
        .frame(width: 300, height: 500)
        .background(
            RoundedRectangle(cornerRadius: 15)
                .fill(Color.white.opacity(0.8))
        )
        .shadow(radius: 5)
    }
    
    private func getImageForQuest() -> Image? {
        switch title {
        case "Sleep":
            return Image("QuestSleep")
        case "Eat":
            return Image("QuestFood")
        case "Exercise":
            return Image("QuestExercise")
        default:
            return nil
        }
    }
}
