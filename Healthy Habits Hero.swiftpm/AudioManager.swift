import AVFoundation

class AudioManager: NSObject, AVAudioPlayerDelegate {
    static let shared = AudioManager()
    private var backgroundPlayer: AVQueuePlayer?
    private var effectPlayers: [AVAudioPlayer] = []
    
    private override init() {
        super.init()
        configureAudioSession()
    }
    
    private func configureAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Failed to configure audio session: \(error.localizedDescription)")
        }
    }
    
    func playBackgroundMusic() {
        guard backgroundPlayer == nil || backgroundPlayer?.timeControlStatus != .playing else { return }
        
        guard let url = Bundle.main.url(forResource: "BackgroundMusic", withExtension: "mp3") else {
            print("Background music file not found")
            return
        }
        
        let item = AVPlayerItem(url: url)
        backgroundPlayer = AVQueuePlayer(items: [item])
        backgroundPlayer?.actionAtItemEnd = .none
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(loopBackgroundMusic),
            name: .AVPlayerItemDidPlayToEndTime,
            object: item
        )
        
        backgroundPlayer?.play()
    }
    
    @objc private func loopBackgroundMusic(notification: Notification) {
        backgroundPlayer?.seek(to: .zero)
        backgroundPlayer?.play()
    }
    
    func stopBackgroundMusic() {
        backgroundPlayer?.pause()
        backgroundPlayer = nil
    }
    
    func playSoundEffect(named name: String, withExtension ext: String = "mp3") {
        guard let url = Bundle.main.url(forResource: name, withExtension: ext) else {
            print("Sound effect file \(name).\(ext) not found")
            return
        }
        
        do {
            let effectPlayer = try AVAudioPlayer(contentsOf: url)
            effectPlayer.volume = 1.0
            effectPlayer.delegate = self
            effectPlayers.append(effectPlayer)
            effectPlayer.play()
        } catch {
            print("Failed to play sound effect: \(error.localizedDescription)")
        }
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        if let index = effectPlayers.firstIndex(of: player) {
            effectPlayers.remove(at: index)
        }
    }
}
