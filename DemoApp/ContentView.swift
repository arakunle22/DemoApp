//
//  ContentView.swift
//  DemoApp
//
//  Created by Peace Arakunle on 28/04/2026.
//

import SwiftUI

struct DayForecastModel: Identifiable {
    let id = UUID()
    let day: String
    let high: Int
    let low: Int
    let isRainy: Bool
}

let forecasts: [DayForecastModel] = [
    DayForecastModel(day: "Mon", high: 70, low: 40, isRainy: false),
    DayForecastModel(day: "Tue", high: 86, low: 50, isRainy: false),
    DayForecastModel(day: "Wed", high: 45, low: 60, isRainy: true),
    DayForecastModel(day: "Thu", high: 82, low: 55, isRainy: false),
    DayForecastModel(day: "Fri", high: 78, low: 52, isRainy: true)
]

struct ContentView: View {
    
    @State private var showGlitter = false
    @State private var selectedForecast: DayForecastModel?
    
    var body: some View {
        Spacer()
        ZStack {
            VStack {
                Text("Weekly Forecast")
                    .font(.largeTitle)
                    .bold()
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        DayForecast(day: "Mon", high: 70, low: 40, isRainy: false)
                        DayForecast(day: "Tue", high: 86, low: 50, isRainy: false)
                        DayForecast(day: "Wed", high: 45, low: 60, isRainy: true)
                        DayForecast(day: "Thu", high: 82, low: 55, isRainy: false)
                        DayForecast(day: "Fri", high: 78, low: 52, isRainy: true)
                    }
                    .padding()
                }
                
                Spacer()
                
                Button("Refresh Weather") {
                    let today = getTodayShortName()
                    
                    if let match = forecasts.first(where: { $0.day == today }) {
                        selectedForecast = match
                    }
                    
                    showGlitter = true
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                        showGlitter = false
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .padding(.horizontal)
            }
            
           
            if showGlitter {
                WeatherParticleView(isRainy: selectedForecast?.isRainy ?? false)
                    .transition(.opacity)
            }
        }
    }
}
func getTodayShortName() -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "E" 
    return formatter.string(from: Date())
}

#Preview {
    ContentView()
}
