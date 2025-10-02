import SwiftUI
import AVFoundation

struct AudioPlayerView: View {
    @Bindable var audioPlayer: AudioPlayer
    let audioData: Data
    let duration: TimeInterval
    
    @State private var isDragging = false
    @State private var dragValue: Double = 0
    @State private var playbackSpeed: Float = 1.0
    @State private var showingSpeedOptions = false
    @State private var themeManager = ThemeManager.shared
    
    var body: some View {
        VStack(spacing: 16) {
            // Play/Pause Button
            HStack(spacing: 20) {
                Button(action: {
                    if audioPlayer.isPlaying {
                        audioPlayer.pause()
                        CommonMethods.hapticFeedback(.light)
                    } else {
                        if audioPlayer.currentTime > 0 {
                            audioPlayer.resume()
                        } else {
                            audioPlayer.playAudio(from: audioData)
                        }
                        CommonMethods.hapticFeedback(.medium)
                    }
                }) {
                    Image(systemName: audioPlayer.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 50))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [themeManager.currentTheme.primaryColor, themeManager.currentTheme.secondaryColor],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
                .scaleEffect(audioPlayer.isPlaying ? 1.1 : 1.0)
                .animation(.easeInOut(duration: 0.2), value: audioPlayer.isPlaying)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Voice Recording")
                        .font(.headline)
                        .fontWeight(.semibold)
                    
                    Text("Tap to \(audioPlayer.isPlaying ? "pause" : "play") your voice")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Speed Control Button
                Button(action: {
                    showingSpeedOptions.toggle()
                    CommonMethods.selectionHaptic()
                }) {
                    Text("\(playbackSpeed, specifier: "%.1f")x")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(themeManager.currentTheme.primaryColor.opacity(0.8))
                        )
                }
                .popover(isPresented: $showingSpeedOptions) {
                    SpeedSelectionView(selectedSpeed: $playbackSpeed) { newSpeed in
                        audioPlayer.setPlaybackRate(newSpeed)
                        CommonMethods.selectionHaptic()
                    }
                }
            }
            
            // Progress Bar
            VStack(spacing: 8) {
                // Time Labels
                HStack {
                    Text(formatTime(audioPlayer.currentTime))
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .monospacedDigit()
                    
                    Spacer()
                    
                    Text(formatTime(duration))
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .monospacedDigit()
                }
                
                // Progress Slider
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        // Background track
                        RoundedRectangle(cornerRadius: 2)
                            .fill(Color.gray.opacity(0.3))
                            .frame(height: 4)
                        
                        // Progress track
                        RoundedRectangle(cornerRadius: 2)
                            .fill(
                                LinearGradient(
                                    colors: [themeManager.currentTheme.primaryColor, themeManager.currentTheme.secondaryColor],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .frame(width: geometry.size.width * progress, height: 4)
                        
                        // Thumb
                        Circle()
                            .fill(Color.white)
                            .frame(width: 16, height: 16)
                            .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 1)
                            .position(
                                x: geometry.size.width * progress,
                                y: geometry.size.height / 2
                            )
                            .scaleEffect(isDragging ? 1.2 : 1.0)
                            .animation(.easeInOut(duration: 0.2), value: isDragging)
                    }
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                isDragging = true
                                let newProgress = max(0, min(1, value.location.x / geometry.size.width))
                                dragValue = newProgress * duration
                            }
                            .onEnded { value in
                                isDragging = false
                                let newProgress = max(0, min(1, value.location.x / geometry.size.width))
                                let newTime = newProgress * duration
                                audioPlayer.seek(to: newTime)
                                CommonMethods.selectionHaptic()
                            }
                    )
                }
                .frame(height: 20)
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        )
        .onAppear {
            // Update current time periodically
            Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
                if audioPlayer.isPlaying {
                    audioPlayer.updateCurrentTime()
                }
            }
            // Apply initial speed
            audioPlayer.setPlaybackRate(playbackSpeed)
        }
    }
    
    private var progress: Double {
        guard duration > 0 else { return 0 }
        return audioPlayer.currentTime / duration
    }
    
    private func formatTime(_ time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

#Preview {
    AudioPlayerView(
        audioPlayer: AudioPlayer(),
        audioData: Data(),
        duration: 120.0
    )
    .padding()
}
