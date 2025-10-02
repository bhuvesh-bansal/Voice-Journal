//
//  CommonMethods.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI
import AVFoundation
import Speech

class CommonMethods {
    
    static let LOCAL_TAG = String(describing: CommonMethods.self)
    
    // MARK: - Logging
    static func showLog(_ tag: String, _ message: String) {
        #if DEBUG
        print("🔍 [\(tag)]: \(message)")
        #endif
    }
    
    // MARK: - Audio & Speech Permissions
    static func requestMicrophonePermission() async -> Bool {
        return await withCheckedContinuation { continuation in
            AVAudioSession.sharedInstance().requestRecordPermission { granted in
                continuation.resume(returning: granted)
            }
        }
    }
    
    static func requestSpeechRecognitionPermission() async -> Bool {
        return await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(returning: status == .authorized)
            }
        }
    }
    
    // MARK: - Date & Time Utilities
    static func timeStampToString(timeStamp: Double, format: String = "MMM dd, yyyy") -> String {
        let date = Date(timeIntervalSince1970: timeStamp)
        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = NSTimeZone.local
        dateFormatter.locale = NSLocale.current
        dateFormatter.dateFormat = format
        return dateFormatter.string(from: date)
    }
    
    static func timeStampToDate(timeStamp: Double, onlyDate: Bool = false) -> String {
        let calendar = NSCalendar.current
        let date = Date(timeIntervalSince1970: timeStamp)
        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = NSTimeZone.local
        dateFormatter.locale = NSLocale.current
        
        if calendar.isDateInYesterday(date) {
            if onlyDate {
                return "Yesterday"
            } else {
                dateFormatter.dateFormat = "h:mm a"
                return "Yesterday \(dateFormatter.string(from: date))"
            }
        } else if calendar.isDateInToday(date) {
            if onlyDate {
                return "Today"
            } else {
                dateFormatter.dateFormat = "h:mm a"
                return "Today \(dateFormatter.string(from: date))"
            }
        } else if calendar.isDateInTomorrow(date) {
            if onlyDate {
                return "Tomorrow"
            } else {
                dateFormatter.dateFormat = "h:mm a"
                return "Tomorrow \(dateFormatter.string(from: date))"
            }
        } else {
            if onlyDate {
                dateFormatter.dateFormat = "MMM dd, yyyy"
                return dateFormatter.string(from: date)
            } else {
                dateFormatter.dateFormat = "MMM dd, yyyy"
                let dateString = dateFormatter.string(from: date)
                dateFormatter.dateFormat = "h:mm a"
                let timeString = dateFormatter.string(from: date)
                return "\(dateString) \(timeString)"
            }
        }
    }
    
    static func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    static func getCurrentDateInISOFormat() -> String {
        let currentDate = Date()
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ"
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        return dateFormatter.string(from: currentDate)
    }
    
    // MARK: - Text Processing
    static func generateTitle(from content: String) -> String {
        let words = content.components(separatedBy: .whitespacesAndNewlines)
        let titleWords = Array(words.prefix(6))
        let title = titleWords.joined(separator: " ")
        
        // If the title is too long, truncate it
        if title.count > 50 {
            let truncatedWords = Array(words.prefix(4))
            return truncatedWords.joined(separator: " ") + "..."
        }
        
        return title.isEmpty ? "Untitled Entry" : title
    }
    
    static func getPreviewText(from content: String, maxWords: Int = 20) -> String {
        let words = content.components(separatedBy: .whitespacesAndNewlines)
        let previewWords = Array(words.prefix(maxWords))
        return previewWords.joined(separator: " ") + (words.count > maxWords ? "..." : "")
    }
    
    // MARK: - File Management
    static func getDocumentsDirectory() -> URL {
        return FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    static func getAudioFileURL(for filename: String) -> URL {
        return getDocumentsDirectory().appendingPathComponent("\(filename).m4a")
    }
    
    // MARK: - Validation
    static func isValidAudioFile(_ url: URL) -> Bool {
        return FileManager.default.fileExists(atPath: url.path)
    }
    
    // MARK: - UI Utilities
    static func copyTextToClipboard(text: String) {
        UIPasteboard.general.string = text
    }
    
    static func hapticFeedback(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) {
        let impactFeedback = UIImpactFeedbackGenerator(style: style)
        impactFeedback.impactOccurred()
    }
    
    static func successHaptic() {
        let notificationFeedback = UINotificationFeedbackGenerator()
        notificationFeedback.notificationOccurred(.success)
    }
    
    static func errorHaptic() {
        let notificationFeedback = UINotificationFeedbackGenerator()
        notificationFeedback.notificationOccurred(.error)
    }
    
    static func warningHaptic() {
        let notificationFeedback = UINotificationFeedbackGenerator()
        notificationFeedback.notificationOccurred(.warning)
    }
    
    static func selectionHaptic() {
        let selectionFeedback = UISelectionFeedbackGenerator()
        selectionFeedback.selectionChanged()
    }
    
    // MARK: - Sound Effects
    static func playStartRecordingSound() {
        // Play a subtle start recording sound
        AudioServicesPlaySystemSound(1104) // Camera shutter sound
    }
    
    static func playStopRecordingSound() {
        // Play a subtle stop recording sound
        AudioServicesPlaySystemSound(1105) // Camera shutter sound
    }
    
    static func playSuccessSound() {
        // Play a success sound
        AudioServicesPlaySystemSound(1057) // Success sound
    }
    
    static func playErrorSound() {
        // Play an error sound
        AudioServicesPlaySystemSound(1053) // Error sound
    }
    
    // MARK: - App State Management
    static func resetAppState() {
        UserDefaultsMapper.removeAllData()
        CommonMethods.showLog(LOCAL_TAG, "App state reset")
    }
}

// MARK: - Double Extension for Date Formatting
extension Double {
    func timeStampToDateString(format: String) -> String {
        let calendar = NSCalendar.current
        let date = Date(timeIntervalSince1970: self)
        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = NSTimeZone.local
        dateFormatter.locale = NSLocale.current
        
        if calendar.isDateInYesterday(date) {
            return "Yesterday"
        } else if calendar.isDateInToday(date) {
            return "Today"
        } else if calendar.isDateInTomorrow(date) {
            return "Tomorrow"
        } else {
            dateFormatter.dateFormat = format
            return dateFormatter.string(from: date)
        }
    }
}
