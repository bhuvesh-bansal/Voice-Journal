//
//  JournalEntry.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import SwiftData

@Model
class JournalEntry {
    var id: UUID
    var title: String
    var content: String
    var timestamp: Date
    var audioData: Data?
    var duration: TimeInterval
    
    init(title: String, content: String, audioData: Data? = nil, duration: TimeInterval = 0) {
        self.id = UUID()
        self.title = title
        self.content = content
        self.timestamp = Date()
        self.audioData = audioData
        self.duration = duration
    }
    
    var preview: String {
        let words = content.components(separatedBy: .whitespacesAndNewlines)
        let previewWords = Array(words.prefix(20))
        return previewWords.joined(separator: " ") + (words.count > 20 ? "..." : "")
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: timestamp)
    }
    
    var relativeDate: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: timestamp, relativeTo: Date())
    }
}
