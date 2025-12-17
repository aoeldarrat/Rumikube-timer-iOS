//
//  SoundPlayer.swift
//  Rumikube-timer
//
//  Created by Abdulrahman Eldarrat on 11/18/25.
//

import AVFoundation

class SoundPlayer {
    static let shared = SoundPlayer()
    private var player: AVAudioPlayer?

    private init() {
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
    }

    func playSound(fileName: String) {
        guard let url = Bundle.main.url(forResource: fileName, withExtension: "mp3") else {
            print("⚠️ Could not find buzzer.mp3")
            return
        }

        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.prepareToPlay()    // Makes it play instantly
            player?.play()
        } catch {
            print("⚠️ Audio error:", error)
        }
    }
    
    func pauseAllSounds() {
        player?.pause()
    }
    
    func stopAllSounds() {
        player?.stop()
    }
}
