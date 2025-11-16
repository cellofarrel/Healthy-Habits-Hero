import SwiftUI
import AVFoundation

struct OnboardingView: View {
    @Binding var hasSeenOnboarding: Bool
    @State private var pageIndex = 0
    
    let pages: [(image: String, text: String)] = [
        ("Intro1", "Meet Rayne, a curious and imaginative student who loves exploring books, games, and adventures."),
        ("Intro2", "But when it comes to his own health? Things feel different. Eating healthy? Going to bed early? Staying active? That doesn't sound fun."),
        ("Intro3", "Deep down, Rayne knows these things are supposed to be important—teachers talk about it, his parents remind him, and posters in the school hallway mention it. “Why does it really matter?” he wonders."),
        ("Intro4", "Now it’s your turn! Rayne needs your help. Can you show him that living healthy can be fun and easy too? As a true Healthy Habits Hero, your mission is to help Rayne discover the joy in taking care of himself.")
    ]
    
    let myBackgroundColor = Color(red: 162/255, green: 214/255, blue: 249/255)
    
    var body: some View {
        TabView(selection: $pageIndex) {
            ForEach(0..<pages.count, id: \.self) { index in
                VStack {
                    Spacer()
                    
                    Image(pages[index].image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 500)
                        .padding(.horizontal, 20)
                    
                    Spacer()
                    
                    Text(pages[index].text)
                        .font(.title)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                    
                    Spacer()
                    
                    if index == pages.count - 1 {
                        Button(action: {
                            hasSeenOnboarding = true
                        }) {
                            Text("Start")
                                .fontWeight(.bold)
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                                .padding(.horizontal, 40)
                        }
                        .padding(.bottom, 50)
                    }
                }
                .tag(index)
            }
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
        .background(myBackgroundColor.ignoresSafeArea())
    }
}
