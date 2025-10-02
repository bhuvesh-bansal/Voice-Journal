//
//  TranscriptionService.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import Foundation
import Speech

@Observable
class TranscriptionService {
    private let speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: "en-US"))
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    
    var isTranscribing = false
    var transcriptionError: String?
    
    func requestSpeechRecognitionPermission() async -> Bool {
        return await withCheckedContinuation { continuation in
            SFSpeechRecognizer.requestAuthorization { status in
                continuation.resume(returning: status == .authorized)
            }
        }
    }
    
    func transcribeAudio(from url: URL) async -> String? {
        guard await requestSpeechRecognitionPermission() else {
            transcriptionError = "Speech recognition permission denied"
            return nil
        }
        
        guard let speechRecognizer = speechRecognizer, speechRecognizer.isAvailable else {
            transcriptionError = "Speech recognizer not available"
            return nil
        }
        
        return await withCheckedContinuation { continuation in
            let request = SFSpeechURLRecognitionRequest(url: url)
            request.shouldReportPartialResults = false
            
            recognitionTask = speechRecognizer.recognitionTask(with: request) { result, error in
                if let error = error {
                    self.transcriptionError = "Transcription error: \(error.localizedDescription)"
                    continuation.resume(returning: nil)
                    return
                }
                
                if let result = result, result.isFinal {
                    continuation.resume(returning: result.bestTranscription.formattedString)
                }
            }
        }
    }
    
    func generateTitle(from content: String) -> String {
        let cleanedContent = content.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Handle empty content
        guard !cleanedContent.isEmpty else {
            return "Untitled Entry"
        }
        
        let words = cleanedContent.components(separatedBy: .whitespacesAndNewlines)
            .filter { !$0.isEmpty }
        
        // Try to find a meaningful title using different strategies
        let title = findBestTitle(from: words, content: cleanedContent)
        
        return title.isEmpty ? "Untitled Entry" : title
    }
    
    private func findBestTitle(from words: [String], content: String) -> String {
        // Strategy 1: Look for sentences that start with "I" or contain key emotional words
        if let sentenceTitle = extractSentenceTitle(from: content) {
            return sentenceTitle
        }
        
        // Strategy 2: Find the most meaningful phrase (not just first words)
        if let phraseTitle = extractMeaningfulPhrase(from: words) {
            return phraseTitle
        }
        
        // Strategy 3: Use first 4-6 words but make them more meaningful
        return extractFirstWordsTitle(from: words)
    }
    
    private func extractSentenceTitle(from content: String) -> String? {
        let sentences = content.components(separatedBy: CharacterSet(charactersIn: ".!?"))
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        
        guard let firstSentence = sentences.first else { return nil }
        
        let words = firstSentence.components(separatedBy: .whitespacesAndNewlines)
            .filter { !$0.isEmpty }
        
        // Look for sentences that start with personal pronouns or emotional words
        let personalStarters = ["i", "i'm", "i've", "i'll", "i'd", "today", "yesterday", "this", "that"]
        let emotionalWords = ["love", "hate", "excited", "worried", "happy", "sad", "angry", "grateful", "frustrated", "proud", "disappointed"]
        
        let firstWord = words.first?.lowercased() ?? ""
        let hasEmotionalWord = words.contains { emotionalWords.contains($0.lowercased()) }
        
        if personalStarters.contains(firstWord) || hasEmotionalWord {
            // Take first 4-6 words of this meaningful sentence
            let titleWords = Array(words.prefix(min(6, words.count)))
            let title = titleWords.joined(separator: " ")
            
            if title.count <= 50 {
                return title
            } else {
                // Truncate but try to end at a word boundary
                let truncatedWords = Array(words.prefix(4))
                return truncatedWords.joined(separator: " ") + "..."
            }
        }
        
        return nil
    }
    
    private func extractMeaningfulPhrase(from words: [String]) -> String? {
        // Look for phrases that contain important words
        let importantWords = ["work", "meeting", "project", "idea", "thought", "realized", "learned", "discovered", "decided", "plan", "goal", "dream", "memory", "moment", "experience", "feeling", "emotion", "breakthrough", "challenge", "success", "failure", "lesson"]
        
        // Find the first occurrence of an important word and create a phrase around it
        for (index, word) in words.enumerated() {
            if importantWords.contains(word.lowercased()) {
                let startIndex = max(0, index - 1)
                let endIndex = min(words.count, index + 3)
                let phraseWords = Array(words[startIndex..<endIndex])
                let phrase = phraseWords.joined(separator: " ")
                
                if phrase.count <= 50 {
                    return phrase
                }
            }
        }
        
        return nil
    }
    
    private func extractFirstWordsTitle(from words: [String]) -> String {
        // Take first 4-6 words, but try to end at a meaningful point
        let maxWords = min(6, words.count)
        var titleWords: [String] = []
        
        for i in 0..<maxWords {
            titleWords.append(words[i])
            let currentTitle = titleWords.joined(separator: " ")
            
            // Stop if we hit a good length and end with a complete thought
            if currentTitle.count >= 30 && currentTitle.count <= 50 {
                // Check if it ends with a complete word/phrase
                let lastWord = words[i].lowercased()
                let completeEndings = ["the", "a", "an", "and", "or", "but", "so", "because", "when", "where", "how", "what", "why", "who"]
                
                if !completeEndings.contains(lastWord) {
                    return currentTitle
                }
            }
        }
        
        let title = titleWords.joined(separator: " ")
        
        // If still too long, truncate intelligently
        if title.count > 50 {
            let truncatedWords = Array(words.prefix(4))
            return truncatedWords.joined(separator: " ") + "..."
        }
        
        return title
    }
}
