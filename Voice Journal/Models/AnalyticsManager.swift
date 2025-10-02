import Foundation
import SwiftUI
import SwiftData
import Observation

@Observable
class AnalyticsManager {
    static let shared = AnalyticsManager()
    
    private init() {}
    
    // MARK: - Journaling Streaks
    func calculateCurrentStreak(from entries: [JournalEntry]) -> Int {
        let calendar = Calendar.current
        let today = Date()
        var streak = 0
        var currentDate = today
        
        // Sort entries by date (newest first)
        let sortedEntries = entries.sorted { $0.timestamp > $1.timestamp }
        
        // Check if there's an entry today
        let hasEntryToday = sortedEntries.contains { entry in
            calendar.isDate(entry.timestamp, inSameDayAs: today)
        }
        
        if !hasEntryToday {
            // If no entry today, start from yesterday
            currentDate = calendar.date(byAdding: .day, value: -1, to: today) ?? today
        }
        
        // Count consecutive days with entries
        for entry in sortedEntries {
            if calendar.isDate(entry.timestamp, inSameDayAs: currentDate) {
                streak += 1
                currentDate = calendar.date(byAdding: .day, value: -1, to: currentDate) ?? currentDate
            } else if entry.timestamp < currentDate {
                break
            }
        }
        
        return streak
    }
    
    func calculateLongestStreak(from entries: [JournalEntry]) -> Int {
        let calendar = Calendar.current
        let sortedEntries = entries.sorted { $0.timestamp < $1.timestamp }
        
        var longestStreak = 0
        var currentStreak = 0
        var lastDate: Date?
        
        for entry in sortedEntries {
            if let last = lastDate {
                let daysBetween = calendar.dateComponents([.day], from: last, to: entry.timestamp).day ?? 0
                
                if daysBetween == 1 {
                    currentStreak += 1
                } else if daysBetween > 1 {
                    longestStreak = max(longestStreak, currentStreak)
                    currentStreak = 1
                }
            } else {
                currentStreak = 1
            }
            
            lastDate = entry.timestamp
        }
        
        return max(longestStreak, currentStreak)
    }
    
    // MARK: - Entry Statistics
    func getTotalEntries(from entries: [JournalEntry]) -> Int {
        return entries.count
    }
    
    func getTotalWords(from entries: [JournalEntry]) -> Int {
        return entries.reduce(0) { total, entry in
            total + entry.content.components(separatedBy: .whitespacesAndNewlines).count
        }
    }
    
    func getTotalDuration(from entries: [JournalEntry]) -> TimeInterval {
        return entries.reduce(0) { total, entry in
            total + entry.duration
        }
    }
    
    func getAverageEntryLength(from entries: [JournalEntry]) -> Int {
        guard !entries.isEmpty else { return 0 }
        return getTotalWords(from: entries) / entries.count
    }
    
    // MARK: - Time-based Analytics
    func getEntriesThisWeek(from entries: [JournalEntry]) -> [JournalEntry] {
        let calendar = Calendar.current
        let now = Date()
        let weekAgo = calendar.date(byAdding: .weekOfYear, value: -1, to: now) ?? now
        
        return entries.filter { $0.timestamp >= weekAgo }
    }
    
    func getEntriesThisMonth(from entries: [JournalEntry]) -> [JournalEntry] {
        let calendar = Calendar.current
        let now = Date()
        let monthAgo = calendar.date(byAdding: .month, value: -1, to: now) ?? now
        
        return entries.filter { $0.timestamp >= monthAgo }
    }
    
    func getEntriesByDayOfWeek(from entries: [JournalEntry]) -> [Int: Int] {
        let calendar = Calendar.current
        var dayCounts: [Int: Int] = [:]
        
        for entry in entries {
            let weekday = calendar.component(.weekday, from: entry.timestamp)
            dayCounts[weekday, default: 0] += 1
        }
        
        return dayCounts
    }
    
    
    // MARK: - Insights Generation
    func generateInsights(from entries: [JournalEntry]) -> [String] {
        var insights: [String] = []
        
        let currentStreak = calculateCurrentStreak(from: entries)
        let totalEntries = getTotalEntries(from: entries)
        let totalWords = getTotalWords(from: entries)
        let totalDuration = getTotalDuration(from: entries)
        
        // Streak insights
        if currentStreak > 0 {
            insights.append("🔥 You're on a \(currentStreak)-day journaling streak!")
        }
        
        if currentStreak >= 7 {
            insights.append("🌟 Amazing! You've journaled for a full week straight!")
        }
        
        // Entry count insights
        if totalEntries >= 10 {
            insights.append("📚 You've created \(totalEntries) journal entries!")
        }
        
        if totalEntries >= 50 {
            insights.append("🎉 Congratulations! You've reached \(totalEntries) entries!")
        }
        
        // Word count insights
        if totalWords >= 1000 {
            insights.append("✍️ You've written over \(totalWords) words in your journal!")
        }
        
        // Duration insights
        let totalHours = totalDuration / 3600
        if totalHours >= 1 {
            insights.append("🎤 You've recorded over \(Int(totalHours)) hour\(totalHours >= 2 ? "s" : "") of audio!")
        }
        
        // Time-based insights
        let thisWeekEntries = getEntriesThisWeek(from: entries)
        if thisWeekEntries.count >= 5 {
            insights.append("📅 You've been very active this week with \(thisWeekEntries.count) entries!")
        }
        
        return insights
    }
}

