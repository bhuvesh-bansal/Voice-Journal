//
//  Constants.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation

class Constants {
    
    // MARK: - App Information
    static let APP_NAME = "Moment"
    static let APP_VERSION = "1.0.0"
    static let BUNDLE_IDENTIFIER = "com.bhuvesh.Voice-Journal"
    
    // MARK: - Environment Settings
    static let IS_DEBUG = true
    static let IS_PRODUCTION = false
    
    // MARK: - Audio Settings
    static let AUDIO_SAMPLE_RATE: Double = 44100
    static let AUDIO_CHANNELS = 2
    static let AUDIO_FORMAT = "m4a"
    static let MAX_RECORDING_DURATION: TimeInterval = 300 // 5 minutes
    static let MIN_RECORDING_DURATION: TimeInterval = 1 // 1 second
    
    // MARK: - Speech Recognition
    static let SPEECH_LOCALE = "en-US"
    static let SPEECH_TIMEOUT: TimeInterval = 30
    
    // MARK: - UI Constants
    static let ANIMATION_DURATION: Double = 0.3
    static let LONG_ANIMATION_DURATION: Double = 0.5
    static let CORNER_RADIUS: CGFloat = 16
    static let SMALL_CORNER_RADIUS: CGFloat = 8
    static let LARGE_CORNER_RADIUS: CGFloat = 24
    
    // MARK: - Spacing
    static let PADDING_SMALL: CGFloat = 8
    static let PADDING_MEDIUM: CGFloat = 16
    static let PADDING_LARGE: CGFloat = 24
    static let PADDING_XLARGE: CGFloat = 32
    
    // MARK: - Recording States
    static let RECORDING_IDLE = "idle"
    static let RECORDING_ACTIVE = "recording"
    static let RECORDING_PROCESSING = "processing"
    static let RECORDING_COMPLETE = "complete"
    static let RECORDING_ERROR = "error"
    
    // MARK: - Error Messages
    static let MICROPHONE_PERMISSION_DENIED = "Microphone access is required to record voice entries. Please enable it in Settings."
    static let SPEECH_RECOGNITION_DENIED = "Speech recognition is required to transcribe your voice. Please enable it in Settings."
    static let RECORDING_FAILED = "Failed to start recording. Please try again."
    static let TRANSCRIPTION_FAILED = "Failed to transcribe audio. Please try again."
    static let SAVE_FAILED = "Failed to save journal entry. Please try again."
    static let DELETE_FAILED = "Failed to delete journal entry. Please try again."
    static let COMMON_ERROR_MESSAGE = "Something went wrong. Please try again."
    
    // MARK: - Success Messages
    static let ENTRY_SAVED = "Journal entry saved successfully!"
    static let ENTRY_DELETED = "Journal entry deleted successfully!"
    
    // MARK: - User Defaults Keys
    static let HAS_COMPLETED_ONBOARDING = "hasCompletedOnboarding"
    static let LAST_RECORDING_DATE = "lastRecordingDate"
    static let TOTAL_ENTRIES_COUNT = "totalEntriesCount"
    static let USER_PREFERENCES = "userPreferences"
    
    // MARK: - Live Activities
    static let LIVE_ACTIVITY_GROUP = "com.bhuvesh.Voice-Journal.RecordingActivity"
    
    // MARK: - File Extensions
    static let AUDIO_FILE_EXTENSION = "m4a"
    static let JSON_FILE_EXTENSION = "json"
    
    // MARK: - Animation Values
    static let PULSE_ANIMATION_DURATION: Double = 1.0
    static let WAVE_ANIMATION_DURATION: Double = 0.1
    static let FADE_ANIMATION_DURATION: Double = 0.2
    
    // MARK: - Audio Visualization
    static let MAX_AUDIO_LEVEL: Float = 0.0
    static let MIN_AUDIO_LEVEL: Float = -60.0
    static let AUDIO_LEVEL_THRESHOLD: Float = -40.0
    
    // MARK: - Onboarding
    static let ONBOARDING_STEPS_COUNT = 4
    static let ONBOARDING_COMPLETION_KEY = "onboardingCompleted"
    
    // MARK: - Journal Entry Limits
    static let MAX_TITLE_LENGTH = 100
    static let MAX_CONTENT_LENGTH = 10000
    static let PREVIEW_WORD_LIMIT = 20
    
    // MARK: - Network (for future use)
    static let API_TIMEOUT: TimeInterval = 30
    static let MAX_RETRY_ATTEMPTS = 3
    
    // MARK: - Accessibility
    static let VOICE_OVER_HINT_RECORD = "Double tap to start recording your voice journal entry"
    static let VOICE_OVER_HINT_STOP = "Double tap to stop recording"
    static let VOICE_OVER_HINT_PLAY = "Double tap to play audio"
    static let VOICE_OVER_HINT_DELETE = "Double tap to delete this journal entry"
}
