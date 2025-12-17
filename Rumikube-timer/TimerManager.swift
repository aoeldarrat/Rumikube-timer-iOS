//
//  TimerManager.swift
//  Rumikube-timer
//
//  Created by Abdulrahman Eldarrat on 11/16/25.
//

import Foundation
import Combine
import OSLog

let rtLog = Logger(subsystem: "com.yourcompany.Rumikube-timer", category: "GameTimer")

class TimerManager: ObservableObject {
    @Published var timeRemaining: TimeInterval = TimeInterval(0)
    @Published var gameInMotion: Bool = false
    
    private var timer: Timer?
    private var initialDuration: TimeInterval = TimeInterval(60.0)
    
    func setInitialTime(duration: TimeInterval) {
        rtLog.debug("initial time set to \(duration)")
        initialDuration = duration
        timeRemaining = duration
    }
    
    func startTurn() {
        guard !gameInMotion else { return }
        rtLog.info("user started turn")
        gameInMotion = true
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self else { return }
            if (timeRemaining > 0) {
                timeRemaining -= 1
                
                if timeRemaining == 8 {
                    SoundPlayer.shared.playSound(fileName: "clock-ticking-down")
                }

                if timeRemaining == 0 {
                    SoundPlayer.shared.playSound(fileName: "buzzer")
                }

                
            } else {
                timeRemaining = initialDuration
            }
        }
    }
    
    func pauseTurn() {
        rtLog.info("user paused turn")
        stopTimer()
        SoundPlayer.shared.pauseAllSounds()
    }
    
    func nextTurn() {
        rtLog.info("user started next turn")
        timeRemaining = initialDuration
        SoundPlayer.shared.stopAllSounds()
        startTurn()
    }
    
    func endGame() {
        rtLog.info("user ended game")
        stopTimer()
        SoundPlayer.shared.stopAllSounds()
        timeRemaining = TimeInterval(0)
    }
    
    
    /* Helper functions */
    private func stopTimer() {
        rtLog.debug("timer stopped")
        timer?.invalidate()
        timer = nil
        gameInMotion = false
    }
    
    func formatTime(time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        let formattedTime = String(format: "%02d:%02d", minutes, seconds)
        rtLog.debug("\(formattedTime)")
        return formattedTime
    }
    
}

private let itemFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .short
    formatter.timeStyle = .medium
    return formatter
}()
