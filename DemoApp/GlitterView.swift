//
//  GlitterView.swift
//  DemoApp
//
//  Created by Peace Arakunle on 28/04/2026.
//
import SwiftUI

struct WeatherParticleView: View {
    let isRainy: Bool
    @State private var animate = false

    var body: some View {
        GeometryReader { geo in
            ForEach(0..<60, id: \.self) { i in
                Circle()
                    .fill(particleColor)
                    .frame(width: particleSize, height: particleSize)
                    .position(
                        x: CGFloat.random(in: 0...geo.size.width),
                        y: animate ? geo.size.height + 50 : -50
                    )
                    .animation(
                        .linear(duration: Double.random(in: 1.2...2.5))
                        .repeatForever(autoreverses: false)
                        .delay(Double.random(in: 0...1)),
                        value: animate
                    )
            }
        }
        .onAppear {
            animate = true
        }
        .ignoresSafeArea()
    }

    // MARK: - Weather logic

    var particleColor: Color {
        isRainy ? Color.blue.opacity(0.7) : Color.yellow.opacity(0.8)
    }

    var particleSize: CGFloat {
        isRainy ? CGFloat.random(in: 3...5) : CGFloat.random(in: 4...8)
    }
}
