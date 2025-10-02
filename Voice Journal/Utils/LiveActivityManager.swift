//
//  LiveActivityManager.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import ActivityKit

@Observable
class LiveActivityManager {
    private var currentActivity: Activity<RecordingActivityAttributes>?
    
    func startRecordingActivity() {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            print("Live Activities are not enabled")
            return
        }
        
        let attributes = RecordingActivityAttributes(sessionId: UUID().uuidString)
        let initialState = RecordingActivityAttributes.ContentState(
            isRecording: true,
            duration: 0.0,
            audioLevel: 0.0
        )
        
        do {
            currentActivity = try Activity<RecordingActivityAttributes>.request(
                attributes: attributes,
                content: .init(state: initialState, staleDate: nil),
                pushType: nil
            )
        } catch {
            print("Failed to start Live Activity: \(error)")
        }
    }
    
    func updateRecordingActivity(duration: TimeInterval, audioLevel: Float, isPaused: Bool = false) {
        guard let activity = currentActivity else { return }
        
        let updatedState = RecordingActivityAttributes.ContentState(
            isRecording: !isPaused,
            duration: duration,
            audioLevel: isPaused ? 0.0 : audioLevel
        )
        
        Task {
            await activity.update(.init(state: updatedState, staleDate: nil))
        }
    }
    
    func endRecordingActivity() {
        guard let activity = currentActivity else { return }
        
        let finalState = RecordingActivityAttributes.ContentState(
            isRecording: false,
            duration: 0.0,
            audioLevel: 0.0
        )
        
        Task {
            await activity.end(.init(state: finalState, staleDate: nil), dismissalPolicy: .immediate)
        }
        
        currentActivity = nil
    }
}
