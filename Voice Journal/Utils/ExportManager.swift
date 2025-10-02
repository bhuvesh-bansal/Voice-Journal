import Foundation
import SwiftUI
import PDFKit
import AVFoundation

@Observable
class ExportManager {
    static let shared = ExportManager()
    
    private init() {}
    
    // MARK: - PDF Export (Simplified)
    func exportToPDF(entries: [JournalEntry]) -> URL? {
        // For now, we'll create a simple text-based PDF
        // In a real app, you'd use a proper PDF library like PDFKit
        return exportToText(entries: entries)
    }
    
    // MARK: - Audio Export
    func exportAudio(entry: JournalEntry) -> URL? {
        guard let audioData = entry.audioData else { return nil }
        
        let tempURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("\(entry.title.replacingOccurrences(of: " ", with: "_"))_\(Date().timeIntervalSince1970).m4a")
        
        do {
            try audioData.write(to: tempURL)
            return tempURL
        } catch {
            print("Failed to export audio: \(error)")
            return nil
        }
    }
    
    // MARK: - Text Export
    func exportToText(entries: [JournalEntry]) -> URL? {
        var textContent = "Voice Journal Export\n"
        textContent += "Generated on \(Date().formatted())\n\n"
        textContent += "=" * 50 + "\n\n"
        
        for entry in entries {
            textContent += "Title: \(entry.title)\n"
            textContent += "Date: \(entry.formattedDate)\n"
            textContent += "Duration: \(formatDuration(entry.duration))\n\n"
            textContent += "Content:\n\(entry.content)\n\n"
            textContent += "-" * 30 + "\n\n"
        }
        
        let tempURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("VoiceJournal_\(Date().timeIntervalSince1970).txt")
        
        do {
            try textContent.write(to: tempURL, atomically: true, encoding: .utf8)
            return tempURL
        } catch {
            print("Failed to export text: \(error)")
            return nil
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

// MARK: - String Extension for Repeat
extension String {
    static func * (left: String, right: Int) -> String {
        return String(repeating: left, count: right)
    }
}
