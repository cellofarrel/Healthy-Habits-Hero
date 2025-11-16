import SwiftUI

@main
struct MyApp: App {
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    
    init() {
        AudioManager.shared.playBackgroundMusic()
    }
    
    var body: some Scene {
        WindowGroup {
            if hasSeenOnboarding {
                MainMenuView()
            } else {
                OnboardingView(hasSeenOnboarding: $hasSeenOnboarding)
            }
        }
    }
}
