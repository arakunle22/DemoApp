//
//  ContentView.swift
//  DemoApp
//
//  Created by Peace Arakunle on 28/04/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Weekly Forecast")
                .font(.largeTitle)
                .bold()
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12, ) {
                    DayForecast(day: "Mon", high: 70, low: 40, isRainy: false)
                    DayForecast(day: "Tue", high: 86, low: 50, isRainy: false)
                    DayForecast(day: "Wed", high: 45, low: 60, isRainy: true)
                    DayForecast(day: "Thu", high: 82, low: 55, isRainy: false)
                    DayForecast(day: "Fri", high: 78, low: 52, isRainy: true)
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}
