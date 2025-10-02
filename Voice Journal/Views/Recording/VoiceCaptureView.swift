//
//  VoiceCaptureView.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI

struct VoiceCaptureView: View {
    @Bindable var appState: AppState
    @Bindable var audioRecorder: AudioRecorder
    @Bindable var transcriptionService: TranscriptionService
    let onEntryCreated: (JournalEntry) -> Void
    
    @State private var isAnimating = false
    @State private var waveOffset: CGFloat = 0
    @State private var liveActivityManager = LiveActivityManager()
    @State private var showingError = false
    @State private var isLongPressing = false
    @State private var showingSuccessAlert = false
    @State private var themeManager = ThemeManager.shared
    
    private var backgroundCircles: some View {
        Group {
            Circle()
                .stroke(themeManager.currentTheme.primaryColor.opacity(0.3), lineWidth: 2)
                .frame(width: 200, height: 200)
                .scaleEffect(getAudioReactiveScale(baseScale: 1.2, audioLevel: audioRecorder.audioLevel))
                .opacity(getAudioReactiveOpacity(baseOpacity: 0.6, audioLevel: audioRecorder.audioLevel))
                .animation(.easeInOut(duration: 0.1), value: audioRecorder.audioLevel)
            
            Circle()
                .stroke(themeManager.currentTheme.secondaryColor.opacity(0.3), lineWidth: 2)
                .frame(width: 240, height: 240)
                .scaleEffect(getAudioReactiveScale(baseScale: 1.3, audioLevel: audioRecorder.audioLevel))
                .opacity(getAudioReactiveOpacity(baseOpacity: 0.4, audioLevel: audioRecorder.audioLevel))
                .animation(.easeInOut(duration: 0.1), value: audioRecorder.audioLevel)
            
            Circle()
                .stroke(themeManager.currentTheme.primaryColor.opacity(0.2), lineWidth: 2)
                .frame(width: 280, height: 280)
                .scaleEffect(getAudioReactiveScale(baseScale: 1.4, audioLevel: audioRecorder.audioLevel))
                .opacity(getAudioReactiveOpacity(baseOpacity: 0.2, audioLevel: audioRecorder.audioLevel))
                .animation(.easeInOut(duration: 0.1), value: audioRecorder.audioLevel)
        }
    }
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            // Main voice capture interface
            ZStack {
                // Background circles for animation
                backgroundCircles
                
                // Audio visualization waves
                if audioRecorder.isRecording && !audioRecorder.isPaused {
                    AudioVisualizationView(audioLevel: audioRecorder.audioLevel)
                        .frame(width: 120, height: 120)
                }
                
                // Main capture button
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: getButtonColors(),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 100, height: 100)
                        .scaleEffect(getButtonScale())
                        .animation(
                            .easeInOut(duration: 0.1),
                            value: audioRecorder.audioLevel
                        )
                    
                    Image(systemName: getButtonIcon())
                        .font(.system(size: 32, weight: .medium))
                        .foregroundColor(.white)
                }
                .disabled(appState.isProcessing)
                .scaleEffect(audioRecorder.isRecording ? 1.1 : 1.0)
                .animation(.easeInOut(duration: 0.2), value: audioRecorder.isRecording)
                .onTapGesture {
                    handleMainButtonTap()
                }
                .onLongPressGesture(minimumDuration: 0.8, maximumDistance: 100, pressing: { pressing in
                    isLongPressing = pressing
                    if pressing && audioRecorder.isRecording {
                        // Provide haptic feedback when long press starts
                        CommonMethods.hapticFeedback(.medium)
                    }
                }, perform: {
                    if audioRecorder.isRecording {
                        stopRecording()
                    }
                })
            }
            
            // Status text
            VStack(spacing: 8) {
                if appState.isProcessing {
                    Text("Processing...")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)
                    
                    ProgressView()
                        .scaleEffect(1.2)
                } else if audioRecorder.isRecording {
                    if audioRecorder.isPaused {
                        Text("Recording Paused")
                            .font(.title2)
                            .fontWeight(.medium)
                            .foregroundColor(.orange)
                        
                        Text("Tap to resume • Hold 0.8s to stop")
                            .font(.body)
                            .foregroundColor(.secondary)
                    } else {
                        Text("Listening...")
                            .font(.title2)
                            .fontWeight(.medium)
                            .foregroundColor(.primary)
                        
                        Text("Tap to pause • Hold 0.8s to stop")
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    
                    Text(formatDuration(audioRecorder.recordingDuration))
                        .font(.title3)
                        .foregroundColor(.secondary)
                        .monospacedDigit()
                } else {
                    Text("Tap to start recording")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)
                    
                    Text("Speak your thoughts freely")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
        .padding(.horizontal, 32)
        .onAppear {
            // Initialize any needed state
        }
        .onChange(of: audioRecorder.recordingDuration) { _, duration in
            if audioRecorder.isRecording {
                liveActivityManager.updateRecordingActivity(
                    duration: duration,
                    audioLevel: audioRecorder.audioLevel,
                    isPaused: audioRecorder.isPaused
                )
            }
        }
        .onChange(of: audioRecorder.isPaused) { _, isPaused in
            if audioRecorder.isRecording {
                liveActivityManager.updateRecordingActivity(
                    duration: audioRecorder.recordingDuration,
                    audioLevel: audioRecorder.audioLevel,
                    isPaused: isPaused
                )
            }
        }
        .onChange(of: appState.recordingError) { _, error in
            if error != nil {
                showingError = true
            }
        }
                .overlay {
                    if showingError, let error = appState.recordingError {
                        ZStack {
                            Color.black.opacity(0.3)
                                .ignoresSafeArea()
                            
                            ErrorView(error: error) {
                                showingError = false
                                appState.recordingError = nil
                            }
                        }
                    }
                }
                .alert("Successfully Transcribed!", isPresented: $showingSuccessAlert) {
                    Button("OK") {
                        showingSuccessAlert = false
                    }
                } message: {
                    Text("Your voice journal entry has been transcribed and saved. Check the Journal tab to view your entry.")
                }
    }
    
    private func handleMainButtonTap() {
        print("🔘 Button tapped - isRecording: \(audioRecorder.isRecording), isPaused: \(audioRecorder.isPaused)")
        if audioRecorder.isRecording {
            if audioRecorder.isPaused {
                print("▶️ Resuming recording...")
                resumeRecording()
            } else {
                print("⏸️ Pausing recording...")
                pauseRecording()
            }
        } else {
            print("🎙️ Starting new recording...")
            startRecording()
        }
    }
    
    private func pauseRecording() {
        audioRecorder.pauseRecording()
    }
    
    private func resumeRecording() {
        audioRecorder.resumeRecording()
    }
    
    private func getButtonColors() -> [Color] {
        if audioRecorder.isRecording {
            if audioRecorder.isPaused {
                return [Color.orange, Color.orange.opacity(0.8)]
            } else {
                return [Color.red, Color.red.opacity(0.8)]
            }
        } else {
            return [themeManager.currentTheme.primaryColor, themeManager.currentTheme.secondaryColor]
        }
    }
    
    private func getButtonIcon() -> String {
        if audioRecorder.isRecording {
            if audioRecorder.isPaused {
                return "play.fill"
            } else {
                return "pause.fill"
            }
        } else {
            return "mic.fill"
        }
    }
    
    private func getAudioReactiveScale(baseScale: CGFloat, audioLevel: Float) -> CGFloat {
        guard audioRecorder.isRecording && !audioRecorder.isPaused else {
            return 1.0
        }
        
        // More sensitive audio level detection (-50 to 0 dB range)
        let adjustedLevel = max(-50, min(0, audioLevel))
        let normalizedLevel = max(0, min(1, (adjustedLevel + 50) / 50))
        
        // More dramatic scaling (0.6 to 2.0)
        let scaleMultiplier = CGFloat(0.6 + (normalizedLevel * 1.4))
        return baseScale * scaleMultiplier
    }
    
    private func getAudioReactiveOpacity(baseOpacity: CGFloat, audioLevel: Float) -> CGFloat {
        guard audioRecorder.isRecording && !audioRecorder.isPaused else {
            return baseOpacity * 0.2
        }
        
        // More sensitive audio level detection
        let adjustedLevel = max(-50, min(0, audioLevel))
        let normalizedLevel = max(0, min(1, (adjustedLevel + 50) / 50))
        
        // More dramatic opacity changes (0.2 to 1.0)
        let opacityMultiplier = CGFloat(0.2 + (normalizedLevel * 0.8))
        return baseOpacity * opacityMultiplier
    }
    
    private func getButtonScale() -> CGFloat {
        if audioRecorder.isRecording && !audioRecorder.isPaused {
            // More dramatic audio-reactive scaling
            let adjustedLevel = max(-50, min(0, audioRecorder.audioLevel))
            let normalizedLevel = max(0, min(1, (adjustedLevel + 50) / 50))
            let scaleMultiplier = CGFloat(1.0 + (normalizedLevel * 0.4))
            return scaleMultiplier
        } else if audioRecorder.isPaused {
            return 1.0
        } else {
            return 1.1
        }
    }
    
    private func startRecording() {
        print("🎯 VoiceCaptureView: Starting recording...")
        Task {
            let success = await audioRecorder.startRecording()
            await MainActor.run {
                if success {
                    print("✅ VoiceCaptureView: Recording started successfully")
                    liveActivityManager.startRecordingActivity()
                    CommonMethods.playStartRecordingSound()
                    CommonMethods.successHaptic()
                } else {
                    print("❌ VoiceCaptureView: Recording failed - \(audioRecorder.recordingError ?? "Unknown error")")
                    appState.recordingError = audioRecorder.recordingError
                    CommonMethods.playErrorSound()
                    CommonMethods.errorHaptic()
                }
            }
        }
    }
    
    private func stopRecording() {
        guard let audioURL = audioRecorder.stopRecording() else { return }
        
        liveActivityManager.endRecordingActivity()
        appState.isProcessing = true
        CommonMethods.playStopRecordingSound()
        
        Task {
            // Transcribe the audio
            let transcription = await transcriptionService.transcribeAudio(from: audioURL)
            
            await MainActor.run {
                appState.isProcessing = false
                
                if let content = transcription, !content.isEmpty {
                    let title = transcriptionService.generateTitle(from: content)
                    let entry = JournalEntry(
                        title: title,
                        content: content,
                        audioData: try? Data(contentsOf: audioURL),
                        duration: audioRecorder.recordingDuration
                    )
                    onEntryCreated(entry)
                    
                    // Show success alert
                    showingSuccessAlert = true
                    CommonMethods.playSuccessSound()
                    CommonMethods.successHaptic()
                } else {
                    appState.recordingError = "Failed to transcribe audio"
                    CommonMethods.playErrorSound()
                    CommonMethods.errorHaptic()
                }
            }
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct AudioVisualizationView: View {
    let audioLevel: Float
    @State private var waveOffset: CGFloat = 0
    @State private var themeManager = ThemeManager.shared
    
    var body: some View {
        ZStack {
            ForEach(0..<8, id: \.self) { index in
                RoundedRectangle(cornerRadius: 2)
                    .fill(
                        LinearGradient(
                            colors: [themeManager.currentTheme.primaryColor, themeManager.currentTheme.secondaryColor],
                            startPoint: .bottom,
                            endPoint: .top
                        )
                    )
                    .frame(width: 4, height: getBarHeight(for: index))
                    .offset(x: CGFloat(index - 4) * 12)
                    .scaleEffect(y: getBarScale(for: index))
                    .animation(.easeInOut(duration: 0.05), value: audioLevel)
            }
        }
    }
    
    private func getBarHeight(for index: Int) -> CGFloat {
        // More dramatic height changes
        let adjustedLevel = max(-50, min(0, audioLevel))
        let normalizedLevel = max(0, min(1, (adjustedLevel + 50) / 50))
        
        // Base height varies by bar position for more dynamic look
        let baseHeight: CGFloat = 15 + CGFloat(index) * 2
        let maxHeight: CGFloat = 60 + CGFloat(index) * 5
        
        return baseHeight + (maxHeight - baseHeight) * CGFloat(normalizedLevel)
    }
    
    private func getBarScale(for index: Int) -> CGFloat {
        // More dramatic scaling
        let adjustedLevel = max(-50, min(0, audioLevel))
        let normalizedLevel = max(0, min(1, (adjustedLevel + 50) / 50))
        
        // Each bar scales differently for wave effect
        let delay = CGFloat(index) * 0.1
        let waveEffect = sin(CGFloat(normalizedLevel) * .pi + delay) * 0.3 + 0.7
        
        return 1.0 + (CGFloat(normalizedLevel) * waveEffect * 0.5)
    }
}

#Preview {
    VoiceCaptureView(
        appState: AppState(),
        audioRecorder: AudioRecorder(),
        transcriptionService: TranscriptionService(),
        onEntryCreated: { _ in }
    )
}
