import SwiftUI

struct MainMenuView: View {
    let myBackgroundColor = Color(red: 162/255, green: 214/255, blue: 249/255)
    
    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                ZStack {
                    myBackgroundColor.ignoresSafeArea()
                    
                    Image("Menu")
                        .resizable()
                        .scaledToFit()
                        .frame(width: geometry.size.width * 0.8,
                               height: geometry.size.width * 0.8)
                        .position(x: geometry.size.width / 2.8,
                                  y: geometry.size.height / 2.13)
                    
                    HStack {
                        Spacer()
                        
                        VStack(alignment: .trailing) {
                            Text("Healthy\nHabits\nHero\n")
                                .font(.system(size: 60, weight: .bold))
                                .foregroundStyle(Color(.yellow))
                                .multilineTextAlignment(.center)
                                .shadow(radius: 4, x: 2, y: 2)
                                .padding(.top, 50)
                                .padding(.trailing, 62)
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 30) {
                                NavigationLink(destination: QuestsView()) {
                                    MainMenuButton(title: "Quests ⚔️")
                                }
                                NavigationLink(destination: AchievementsView()) {
                                    MainMenuButton(title: "Achievements 🏆")
                                }
                                NavigationLink(destination: CreditsView()) {
                                    MainMenuButton(title: "Credits 📖")
                                }
                            }
                            .padding(.trailing, 40)
                            .padding(.bottom, 150)
                        }
                    }
                }
            }
        }
    }
}

struct MainMenuButton: View {
    let title: String
    
    var body: some View {
        Text(title)
            .font(.title)
            .fontWeight(.bold)
            .foregroundColor(.black)
            .padding()
            .frame(width: 250, height: 70) 
            .background(Color.blue.opacity(0.7))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.yellow, lineWidth: 4)
            )
            .cornerRadius(16)
    }
}
