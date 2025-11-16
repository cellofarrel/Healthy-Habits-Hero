import SwiftUI

struct SleepGameHandler: View {
    @State private var currentScene: SceneType = .intro
    var onCompletion: (() -> Void)? 
    
    enum SceneType {
        case intro, game, result(Int)
    }
    
    var body: some View {
        switch currentScene {
        case .intro:
            SleepIntroView(currentScene: $currentScene)
        case .game:
            SleepGameView(currentScene: $currentScene)
        case .result(let score):
            GameResultView(gameType: .sleep, score: score)
                .onAppear {
                    onCompletion?() 
                }
        }
    }
}
