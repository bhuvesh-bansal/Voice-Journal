//
//  AppState.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import Observation

@Observable
class AppState {
    var hasCompletedOnboarding = false
    var isRecording = false
    var isPaused = false
    var isProcessing = false
    var currentRecordingDuration: TimeInterval = 0
    var audioLevel: Float = 0.0
    var recordingError: String?
    
    // Onboarding state
    var onboardingStep = 0
    var hasRequestedMicrophonePermission = false
    
    func resetRecordingState() {
        isRecording = false
        isPaused = false
        isProcessing = false
        currentRecordingDuration = 0
        audioLevel = 0.0
        recordingError = nil
    }
}
