import SwiftUI

struct ExerciseGameHandler: View {
    @State private var currentScene: SceneType = .intro
    var onCompletion: (() -> Void)? 
    
    enum SceneType {
        case intro, game, result(Int)
    }
    
    var body: some View {
        switch currentScene {
        case .intro:
            ExerciseIntroView(currentScene: $currentScene)
        case .game:
            ExerciseGameView(currentScene: $currentScene)
        case .result(let score): 
            GameResultView(gameType: .exercise, score: score)
                .onAppear {
                    onCompletion?()
                }
        }
    }
}
