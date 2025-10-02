//
//  Loader.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI

struct Loader: View {
    @State private var isAnimating = false
    @State private var rotationAngle: Double = 0
    
    var body: some View {
        ZStack {
            // Background blur
            Color.black.opacity(0.3)
                .ignoresSafeArea()
            
            // Loading indicator
            VStack(spacing: 16) {
                ZStack {
                    // Outer ring
                    Circle()
                        .stroke(Color.primaryBlue.opacity(0.3), lineWidth: 4)
                        .frame(width: 60, height: 60)
                    
                    // Inner rotating ring
                    Circle()
                        .trim(from: 0, to: 0.7)
                        .stroke(
                            LinearGradient(
                                colors: [Color.primaryBlue, Color.primaryPurple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            style: StrokeStyle(lineWidth: 4, lineCap: .round)
                        )
                        .frame(width: 60, height: 60)
                        .rotationEffect(.degrees(rotationAngle))
                        .animation(
                            .linear(duration: 1.0).repeatForever(autoreverses: false),
                            value: rotationAngle
                        )
                }
                
                Text("Processing...")
                    .font(.appCaption)
                    .foregroundColor(.textSecondary)
            }
            .padding(24)
            .background(
                RoundedRectangle(cornerRadius: Constants.CORNER_RADIUS)
                    .fill(.ultraThinMaterial)
            )
            .scaleEffect(isAnimating ? 1.0 : 0.8)
            .opacity(isAnimating ? 1.0 : 0.0)
            .animation(.easeInOut(duration: 0.3), value: isAnimating)
        }
        .onAppear {
            isAnimating = true
            rotationAngle = 360
        }
    }
}

struct RecordingLoader: View {
    @State private var isAnimating = false
    @State private var pulseScale: CGFloat = 1.0
    
    var body: some View {
        ZStack {
            // Background
            Color.black.opacity(0.2)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Animated recording indicator
                ZStack {
                    // Pulsing background
                    Circle()
                        .fill(Color.recordingActive.opacity(0.3))
                        .frame(width: 80, height: 80)
                        .scaleEffect(pulseScale)
                        .animation(
                            .easeInOut(duration: 1.0).repeatForever(autoreverses: true),
                            value: pulseScale
                        )
                    
                    // Recording icon
                    Image(systemName: "mic.fill")
                        .font(.system(size: 32, weight: .medium))
                        .foregroundColor(.recordingActive)
                }
                
                Text("Recording...")
                    .font(.recordingStatus)
                    .foregroundColor(.textPrimary)
                
                Text("Tap to stop")
                    .font(.appCaption)
                    .foregroundColor(.textSecondary)
            }
            .padding(32)
            .background(
                RoundedRectangle(cornerRadius: Constants.CORNER_RADIUS)
                    .fill(.ultraThinMaterial)
            )
            .scaleEffect(isAnimating ? 1.0 : 0.9)
            .opacity(isAnimating ? 1.0 : 0.0)
            .animation(.easeInOut(duration: 0.3), value: isAnimating)
        }
        .onAppear {
            isAnimating = true
            pulseScale = 1.2
        }
    }
}

struct ProcessingLoader: View {
    @State private var isAnimating = false
    @State private var waveOffset: CGFloat = 0
    
    var body: some View {
        ZStack {
            // Background
            Color.black.opacity(0.2)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Audio processing animation
                HStack(spacing: 4) {
                    ForEach(0..<5, id: \.self) { index in
                        RoundedRectangle(cornerRadius: 2)
                            .fill(
                                LinearGradient(
                                    colors: [Color.primaryBlue, Color.primaryPurple],
                                    startPoint: .bottom,
                                    endPoint: .top
                                )
                            )
                            .frame(width: 6, height: 20)
                            .scaleEffect(y: 1.0 + sin(waveOffset + Double(index) * 0.5) * 0.5)
                            .animation(
                                .easeInOut(duration: 0.6).repeatForever(autoreverses: true).delay(Double(index) * 0.1),
                                value: waveOffset
                            )
                    }
                }
                
                Text("Transcribing...")
                    .font(.recordingStatus)
                    .foregroundColor(.textPrimary)
                
                Text("Converting speech to text")
                    .font(.appCaption)
                    .foregroundColor(.textSecondary)
            }
            .padding(32)
            .background(
                RoundedRectangle(cornerRadius: Constants.CORNER_RADIUS)
                    .fill(.ultraThinMaterial)
            )
            .scaleEffect(isAnimating ? 1.0 : 0.9)
            .opacity(isAnimating ? 1.0 : 0.0)
            .animation(.easeInOut(duration: 0.3), value: isAnimating)
        }
        .onAppear {
            isAnimating = true
            waveOffset = 2 * .pi
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        Loader()
        RecordingLoader()
        ProcessingLoader()
    }
}
