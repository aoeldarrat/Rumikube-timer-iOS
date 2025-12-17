//
//  PickerView.swift
//  Rumikube-timer
//
//  Created by Abdulrahman Eldarrat on 11/18/25.
//

import SwiftUI

struct PickerView: View {
    @Binding var selectedMinutes: Int
    @Binding var selectedSeconds: Int
    
    var minuteItems: [Int] = Array(0..<6)
    var secondItems: [Int] = Array(stride(from: 0, to: 61, by: 15))
    
    var body: some View {
        HStack(spacing: 0) {
            VStack(spacing: 2) {
                Text("Min").font(.body)
                Picker("Minutes", selection: $selectedMinutes) {
                    ForEach(minuteItems, id: \.self) { minute in
                        Text("\(minute)").tag(minute)
                    }
                }
                .pickerStyle(.wheel)
                .frame(height: 125)
                .clipped()
            }
            
            VStack(spacing: 2) {
                Text("Sec").font(.body)
                Picker("Seconds", selection: $selectedSeconds) {
                    ForEach(secondItems, id: \.self) { second in
                        Text("\(second)").tag(second)
                    }
                }
                .pickerStyle(.wheel)
                .frame(height: 150)
                .clipped()
            }
        }
    }
}

