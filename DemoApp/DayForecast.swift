//
//  DayForecast.swift
//  DemoApp
//
//  Created by Peace Arakunle on 28/04/2026.
//

import Foundation


import SwiftUI

struct DayForecast: View {
    let day: String
    let high: Int
    let low: Int
    let isRainy: Bool
    
    var iconName: String {
        isRainy ? "cloud.rain.fill" : "sun.max.fill"
    }
    
    var iconColor: Color {
        isRainy ? .blue : .yellow
    }
    
    var textColor: Color {
        high > 80 ? .red : .primary
    }
    
    var body: some View {
        VStack(spacing: 8) {
            Text(day)
                .font(.headline)

            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(.largeTitle)

            Text("H: \(high)")
                .fontWeight(.bold)
                .foregroundStyle(textColor)

            Text("L: \(low)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemGray6))
        )
    }
}


#Preview {
    DayForecast(day: "Monday", high: 65, low: 32, isRainy: true)
}
