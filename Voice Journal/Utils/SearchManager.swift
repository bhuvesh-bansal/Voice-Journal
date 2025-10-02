import Foundation
import SwiftData
import Observation

@Observable
class SearchManager {
    var searchText = ""
    var isSearching = false
    var searchResults: [JournalEntry] = []
    
    func searchEntries(_ entries: [JournalEntry], query: String) -> [JournalEntry] {
        guard !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return entries
        }
        
        let lowercaseQuery = query.lowercased()
        
        return entries.filter { entry in
            // Search in title
            if entry.title.lowercased().contains(lowercaseQuery) {
                return true
            }
            
            // Search in content
            if entry.content.lowercased().contains(lowercaseQuery) {
                return true
            }
            
            // Search in formatted date
            if entry.formattedDate.lowercased().contains(lowercaseQuery) {
                return true
            }
            
            // Search in relative date
            if entry.relativeDate.lowercased().contains(lowercaseQuery) {
                return true
            }
            
            return false
        }
    }
    
    func clearSearch() {
        searchText = ""
        isSearching = false
        searchResults = []
    }
    
    func startSearch() {
        isSearching = true
    }
    
    func endSearch() {
        isSearching = false
    }
}
