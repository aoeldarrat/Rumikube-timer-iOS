//
//  ContentView.swift
//  Rumikube-timer
//
//  Created by Abdulrahman Eldarrat on 11/11/25.
//

import SwiftUI

/* TODO Nov 16th 2025
 - Add flashing red to numbers on last 10 seconds
 - Add count down on last 10 numbers
 
 */
struct ContentView: View {
    @StateObject private var timerManager = TimerManager()
    @State var selectedMinutes: Int = 1
    @State var selectedSeconds: Int = 15

    var body: some View {
        ZStack {
            ZStack{
                VStack {
                    Text(timerManager.formatTime(time: timerManager.timeRemaining))
                        .font(.system(size: 80, weight: .bold, design: .monospaced))
                        .rotationEffect(.degrees(180))
                    
                    HStack {
                        Button(action: {
                            if timerManager.gameInMotion {
                                timerManager.pauseTurn()
                                
                            } else {
                                if timerManager.timeRemaining == 0 {
                                    timerManager.setInitialTime(duration: TimeInterval((selectedMinutes * 60) + selectedSeconds))
                                }
                                timerManager.startTurn()
                            }
                        }) {
                            Text(timerManager.gameInMotion ? "Pause" : (timerManager.timeRemaining > 0 ? "Resume" : "Start Game"))
                                .font(.title2)
                                .padding()
                                .background(timerManager.gameInMotion ? Color.orange : Color.green)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        
                        if (timerManager.gameInMotion) {
                            Button(action: {
                                timerManager.nextTurn()
                                
                                // Reset picker to default
                                selectedMinutes = 1
                                selectedSeconds = 15
                                
                            }) {
                                Text("Next Turn")
                                    .font(.title2)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                        }
                    }
                
                    
                    if (timerManager.gameInMotion) {
                        HStack {
                            Button(action: {
                                timerManager.endGame()
                                
                                // Reset picker to default
                                selectedSeconds = 15
                                selectedMinutes = 1
                            }) {
                                Text("End Game")
                                    .font(.title2)
                                    .padding()
                                    .background(Color.red)
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                        }.padding()
                    }
                    
                    Text(timerManager.formatTime(time: timerManager.timeRemaining))
                        .font(.system(size: 80, weight: .bold, design: .monospaced))
                    
                    if (!timerManager.gameInMotion && timerManager.timeRemaining == 0) {
                        PickerView(
                            selectedMinutes: $selectedMinutes,
                            selectedSeconds: $selectedSeconds)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                Image("RumIcon")
                    .resizable()
                    .scaledToFit()
                    .opacity(0.40)
                    .ignoresSafeArea()
                    .offset(y: 400)
            )
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Image("RumIcon")
                .resizable()
                .scaledToFit()
                .opacity(0.40)
                .rotationEffect(Angle(degrees: 180.0))
                .ignoresSafeArea()
                .offset(y: -400)
        )
    }
}

#Preview {
    ContentView()
}
