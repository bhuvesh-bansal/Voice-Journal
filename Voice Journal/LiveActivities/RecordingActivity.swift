//
//  RecordingActivity.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import ActivityKit
import WidgetKit
import SwiftUI

struct RecordingActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var isRecording: Bool
        var duration: TimeInterval
        var audioLevel: Float
    }
    
    var sessionId: String
}

struct RecordingActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: RecordingActivityAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack(spacing: 8) {
                HStack {
                    Image(systemName: context.state.isRecording ? "mic.fill" : "pause.fill")
                        .foregroundColor(context.state.isRecording ? .red : .orange)
                        .font(.title2)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(context.state.isRecording ? "Recording Journal Entry" : "Recording Paused")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Text(formatDuration(context.state.duration))
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .monospacedDigit()
                    }
                    
                    Spacer()
                    
                    // Audio level indicator
                    if context.state.isRecording {
                        AudioLevelIndicator(level: context.state.audioLevel)
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(12)
            }
            .padding()
        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here
                DynamicIslandExpandedRegion(.leading) {
                    HStack(spacing: 8) {
                        Image(systemName: context.state.isRecording ? "mic.fill" : "pause.fill")
                            .foregroundColor(context.state.isRecording ? .red : .orange)
                            .font(.title3)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text(context.state.isRecording ? "Recording" : "Paused")
                                .font(.caption)
                                .fontWeight(.medium)
                            
                            Text(formatDuration(context.state.duration))
                                .font(.caption2)
                                .foregroundColor(.secondary)
                                .monospacedDigit()
                        }
                    }
                }
                
                DynamicIslandExpandedRegion(.trailing) {
                    if context.state.isRecording {
                        AudioLevelIndicator(level: context.state.audioLevel)
                    }
                }
                
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Voice Journal - Tap to open")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
            } compactLeading: {
                Image(systemName: context.state.isRecording ? "mic.fill" : "pause.fill")
                    .foregroundColor(context.state.isRecording ? .red : .orange)
                    .font(.caption)
            } compactTrailing: {
                Text(formatDuration(context.state.duration))
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .monospacedDigit()
            } minimal: {
                Image(systemName: context.state.isRecording ? "mic.fill" : "pause.fill")
                    .foregroundColor(context.state.isRecording ? .red : .orange)
                    .font(.caption)
            }
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

struct AudioLevelIndicator: View {
    let level: Float
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<4, id: \.self) { index in
                RoundedRectangle(cornerRadius: 1)
                    .fill(Color.red)
                    .frame(width: 2, height: 4 + CGFloat(level + 50) * 0.1)
                    .opacity(level > Float(index * 10) ? 1.0 : 0.3)
            }
        }
    }
}

#Preview(as: .dynamicIsland(.compact), using: RecordingActivityAttributes(sessionId: "preview")) {
    RecordingActivity()
} contentStates: {
    RecordingActivityAttributes.ContentState(isRecording: true, duration: 45.0, audioLevel: -20.0)
    RecordingActivityAttributes.ContentState(isRecording: false, duration: 0.0, audioLevel: 0.0)
}
