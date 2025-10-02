//
//  UserDefaultsMapper.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation

class UserDefaultsMapper {
    
    let TAG = String(describing: UserDefaultsMapper.self)
    
    enum UserDefaultKeys: String {
        case hasCompletedOnboarding
        case lastRecordingDate
        case totalEntriesCount
        case userPreferences
        case audioQuality
        case speechLanguage
        case autoSaveEnabled
        case hapticFeedbackEnabled
        case darkModeEnabled
        case recordingDuration
        case lastBackupDate
        case appLaunchCount
        case firstLaunchDate
        
        static func getAllKeys() -> [UserDefaultKeys] {
            return [
                .hasCompletedOnboarding,
                .lastRecordingDate,
                .totalEntriesCount,
                .userPreferences,
                .audioQuality,
                .speechLanguage,
                .autoSaveEnabled,
                .hapticFeedbackEnabled,
                .darkModeEnabled,
                .recordingDuration,
                .lastBackupDate,
                .appLaunchCount,
                .firstLaunchDate
            ]
        }
    }
    
    // MARK: - Onboarding
    static func setOnboardingCompleted(_ completed: Bool) {
        save(completed, forKey: .hasCompletedOnboarding)
        CommonMethods.showLog("UserDefaultsMapper", "Onboarding completed: \(completed)")
    }
    
    static func hasCompletedOnboarding() -> Bool {
        return getObject(key: .hasCompletedOnboarding) as? Bool ?? false
    }
    
    // MARK: - Recording Data
    static func setLastRecordingDate(_ date: Date) {
        save(date.timeIntervalSince1970, forKey: .lastRecordingDate)
    }
    
    static func getLastRecordingDate() -> Date? {
        if let timestamp = getObject(key: .lastRecordingDate) as? Double {
            return Date(timeIntervalSince1970: timestamp)
        }
        return nil
    }
    
    static func incrementEntriesCount() {
        let currentCount = getTotalEntriesCount()
        save(currentCount + 1, forKey: .totalEntriesCount)
    }
    
    static func getTotalEntriesCount() -> Int {
        return getObject(key: .totalEntriesCount) as? Int ?? 0
    }
    
    // MARK: - User Preferences
    static func saveUserPreferences(_ preferences: UserPreferences) throws {
        try encodeAndSaveObject(preferences, forKey: .userPreferences)
    }
    
    static func getUserPreferences() -> UserPreferences? {
        return decodeObject(forKey: .userPreferences)
    }
    
    // MARK: - Audio Settings
    static func setAudioQuality(_ quality: AudioQuality) {
        save(quality.rawValue, forKey: .audioQuality)
    }
    
    static func getAudioQuality() -> AudioQuality {
        if let qualityString = getObject(key: .audioQuality) as? String,
           let quality = AudioQuality(rawValue: qualityString) {
            return quality
        }
        return .high
    }
    
    static func setSpeechLanguage(_ language: String) {
        save(language, forKey: .speechLanguage)
    }
    
    static func getSpeechLanguage() -> String {
        return getObject(key: .speechLanguage) as? String ?? Constants.SPEECH_LOCALE
    }
    
    // MARK: - App Settings
    static func setAutoSaveEnabled(_ enabled: Bool) {
        save(enabled, forKey: .autoSaveEnabled)
    }
    
    static func isAutoSaveEnabled() -> Bool {
        return getObject(key: .autoSaveEnabled) as? Bool ?? true
    }
    
    static func setHapticFeedbackEnabled(_ enabled: Bool) {
        save(enabled, forKey: .hapticFeedbackEnabled)
    }
    
    static func isHapticFeedbackEnabled() -> Bool {
        return getObject(key: .hapticFeedbackEnabled) as? Bool ?? true
    }
    
    static func setDarkModeEnabled(_ enabled: Bool) {
        save(enabled, forKey: .darkModeEnabled)
    }
    
    static func isDarkModeEnabled() -> Bool {
        return getObject(key: .darkModeEnabled) as? Bool ?? false
    }
    
    // MARK: - App Analytics
    static func incrementAppLaunchCount() {
        let currentCount = getAppLaunchCount()
        save(currentCount + 1, forKey: .appLaunchCount)
    }
    
    static func getAppLaunchCount() -> Int {
        return getObject(key: .appLaunchCount) as? Int ?? 0
    }
    
    static func setFirstLaunchDate(_ date: Date) {
        save(date.timeIntervalSince1970, forKey: .firstLaunchDate)
    }
    
    static func getFirstLaunchDate() -> Date? {
        if let timestamp = getObject(key: .firstLaunchDate) as? Double {
            return Date(timeIntervalSince1970: timestamp)
        }
        return nil
    }
    
    // MARK: - Data Management
    static func removeAllData() {
        removeObjects(keys: UserDefaultKeys.getAllKeys())
        CommonMethods.showLog("UserDefaultsMapper", "All user data removed")
    }
    
    static func resetUserPreferences() {
        let keysToRemove: [UserDefaultKeys] = [
            .userPreferences,
            .audioQuality,
            .speechLanguage,
            .autoSaveEnabled,
            .hapticFeedbackEnabled,
            .darkModeEnabled
        ]
        removeObjects(keys: keysToRemove)
    }
    
    // MARK: - Generic Methods
    static func save(_ object: Any, forKey key: UserDefaultKeys) {
        UserDefaults.standard.set(object, forKey: key.rawValue)
        UserDefaults.standard.synchronize()
    }
    
    static func removeObjects(keys: [UserDefaultKeys]) {
        for key in keys {
            UserDefaults.standard.removeObject(forKey: key.rawValue)
        }
        UserDefaults.standard.synchronize()
    }
    
    static func getObject(key: UserDefaultKeys) -> Any? {
        return UserDefaults.standard.object(forKey: key.rawValue)
    }
    
    private static func encodeAndSaveObject<T: Encodable>(_ object: T, forKey key: UserDefaultKeys) throws {
        let encoded = try JSONEncoder().encode(object)
        save(encoded, forKey: key)
    }
    
    private static func decodeObject<T: Decodable>(forKey key: UserDefaultKeys) -> T? {
        do {
            if let encoded = getObject(key: key) as? Data {
                let decoded = try JSONDecoder().decode(T.self, from: encoded)
                return decoded
            } else {
                return nil
            }
        } catch {
            CommonMethods.showLog("UserDefaultsMapper", "Decode error: \(error.localizedDescription)")
            return nil
        }
    }
}

// MARK: - Supporting Models
struct UserPreferences: Codable {
    var audioQuality: AudioQuality
    var speechLanguage: String
    var autoSaveEnabled: Bool
    var hapticFeedbackEnabled: Bool
    var darkModeEnabled: Bool
    
    init() {
        self.audioQuality = .high
        self.speechLanguage = Constants.SPEECH_LOCALE
        self.autoSaveEnabled = true
        self.hapticFeedbackEnabled = true
        self.darkModeEnabled = false
    }
}

enum AudioQuality: String, CaseIterable, Codable {
    case low = "low"
    case medium = "medium"
    case high = "high"
    
    var displayName: String {
        switch self {
        case .low: return "Low"
        case .medium: return "Medium"
        case .high: return "High"
        }
    }
    
    var sampleRate: Double {
        switch self {
        case .low: return 22050
        case .medium: return 44100
        case .high: return 48000
        }
    }
}
