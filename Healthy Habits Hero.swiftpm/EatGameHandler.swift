import SwiftUI

struct EatGameHandler: View {
    @State private var currentScene: SceneType = .intro
    var onCompletion: (() -> Void)? 
    
    enum SceneType {
        case intro, game, result(Int)
    }
    
    var body: some View {
        switch currentScene {
        case .intro:
            EatIntroView(currentScene: $currentScene)
        case .game:
            EatGameView(currentScene: $currentScene)
        case .result(let score):
            GameResultView(gameType: .eat, score: score)
                .onAppear {
                    onCompletion?() 
                }
        }
    }
}
