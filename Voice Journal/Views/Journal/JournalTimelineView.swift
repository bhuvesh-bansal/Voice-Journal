//
//  JournalTimelineView.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI
import SwiftData

struct JournalTimelineView: View {
    @Query(sort: \JournalEntry.timestamp, order: .reverse) var entries: [JournalEntry]
    @Environment(\.modelContext) private var modelContext
    
    @State private var selectedEntry: JournalEntry?
    @State private var showingEntryDetail = false
    @State private var isLoadingEntryDetail = false
    @State private var searchManager = SearchManager()
    @State private var themeManager = ThemeManager.shared
    
    private var displayedEntries: [JournalEntry] {
        if searchManager.isSearching && !searchManager.searchText.isEmpty {
            return searchManager.searchEntries(entries, query: searchManager.searchText)
        }
        return entries
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background
                themeManager.currentTheme.backgroundGradient
                    .ignoresSafeArea()
                
                        if entries.isEmpty {
                            JournalEmptyStateView()
                        } else {
                            VStack(spacing: 0) {
                                // Search Bar
                                SearchBarView(searchManager: searchManager)
                                    .padding(.horizontal, 20)
                                    .padding(.top, 8)
                                
                                List {
                                    ForEach(displayedEntries) { entry in
                                    JournalEntryCard(entry: entry) {
                                        // Provide immediate feedback
                                        CommonMethods.selectionHaptic()
                                        
                                        selectedEntry = entry
                                        isLoadingEntryDetail = true
                                        
                                        // Add a proper delay to show loading animation
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                            showingEntryDetail = true
                                            
                                            // Hide loading after sheet is presented
                                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                                                isLoadingEntryDetail = false
                                            }
                                        }
                                    }
                                    .listRowBackground(Color.clear)
                                    .listRowSeparator(.hidden)
                                    .listRowInsets(EdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20))
                                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                        Button(role: .destructive) {
                                            deleteEntry(entry)
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                                }
                                }
                            }
                            .listStyle(PlainListStyle())
                            .scrollContentBackground(.hidden)
                        }
            }
            .navigationTitle("Your Moments")
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(isPresented: $showingEntryDetail, onDismiss: {
            // Reset loading state when sheet is dismissed
            isLoadingEntryDetail = false
            selectedEntry = nil
        }) {
            if let entry = selectedEntry {
                JournalEntryDetailView(entry: entry)
            }
        }
        .overlay {
            if isLoadingEntryDetail {
                LoadingModalView()
            }
        }
    }
    
    private func deleteEntry(_ entry: JournalEntry) {
        withAnimation(.easeInOut(duration: 0.3)) {
            modelContext.delete(entry)
            try? modelContext.save()
        }
    }
}

struct JournalEntryCard: View {
    let entry: JournalEntry
    let onTap: () -> Void
    
    @State private var isPressed = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header with title and date
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .lineLimit(2)
                    
                    Text(entry.relativeDate)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Duration indicator
                if entry.duration > 0 {
                    HStack(spacing: 4) {
                        Image(systemName: "waveform")
                            .font(.caption)
                            .foregroundColor(.blue)
                        
                        Text(formatDuration(entry.duration))
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .monospacedDigit()
                    }
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(8)
                }
            }
            
            // Content preview
            Text(entry.preview)
                .font(.body)
                .foregroundColor(.secondary)
                .lineLimit(3)
                .multilineTextAlignment(.leading)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        )
        .scaleEffect(isPressed ? 0.98 : 1.0)
        .animation(.easeInOut(duration: 0.1), value: isPressed)
        .onTapGesture {
            onTap()
        }
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            isPressed = pressing
        }, perform: {})
    }
    
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

struct JournalEmptyStateView: View {
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            // Icon
            Image(systemName: "mic.circle")
                .font(.system(size: 80))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color.blue, Color.purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            // Text
            VStack(spacing: 12) {
                Text("Start Your Journey")
                    .font(.title)
                    .fontWeight(.bold)
                
                Text("Tap the microphone to record your first voice journal entry")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            Spacer()
        }
    }
}

struct JournalEntryDetailView: View {
    let entry: JournalEntry
    @Environment(\.dismiss) private var dismiss
    @State private var audioPlayer = AudioPlayer()
    @State private var showingShareSheet = false
    @State private var shareURL: URL?
    @State private var exportManager = ExportManager.shared
    @State private var isPreparingShare = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text(entry.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        HStack {
                            Text(entry.formattedDate)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            
                            if entry.duration > 0 {
                                Text("•")
                                    .foregroundColor(.secondary)
                                
                                HStack(spacing: 4) {
                                    Image(systemName: "waveform")
                                        .font(.caption)
                                        .foregroundColor(.blue)
                                    
                                    Text(formatDuration(entry.duration))
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                        .monospacedDigit()
                                }
                            }
                        }
                    }
                    
                    // Audio Player (if audio data exists)
                    if let audioData = entry.audioData, entry.duration > 0 {
                        AudioPlayerView(
                            audioPlayer: audioPlayer,
                            audioData: audioData,
                            duration: entry.duration
                        )
                    }
                    
                    Divider()
                    
                    // Content
                    Text(entry.content)
                        .font(.body)
                        .lineSpacing(4)
                }
                .padding(24)
            }
            .navigationTitle("Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        shareEntry()
                    }) {
                        if isPreparingShare {
                            ProgressView()
                                .scaleEffect(0.8)
                        } else {
                            Image(systemName: "square.and.arrow.up")
                                .font(.system(size: 16, weight: .medium))
                        }
                    }
                    .disabled(isPreparingShare)
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        audioPlayer.stop()
                        dismiss()
                    }
                }
            }
        }
        .sheet(isPresented: $showingShareSheet) {
            if let url = shareURL {
                ShareSheet(items: [url])
            }
        }
    }
    
    private func shareEntry() {
        isPreparingShare = true
        
        // Perform the export on a background thread to avoid blocking the UI
        DispatchQueue.global(qos: .userInitiated).async {
            if let url = exportManager.exportToText(entries: [entry]) {
                DispatchQueue.main.async {
                    isPreparingShare = false
                    shareURL = url
                    showingShareSheet = true
                }
            } else {
                DispatchQueue.main.async {
                    isPreparingShare = false
                    // Could show an error alert here if needed
                }
            }
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}

struct LoadingModalView: View {
    @State private var isAnimating = false
    @State private var rotationAngle: Double = 0
    
    var body: some View {
        ZStack {
            // Semi-transparent background
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    // Prevent dismissing by tapping background
                }
            
            // Loading card
            VStack(spacing: 24) {
                // Animated loading indicator
                ZStack {
                    // Background circle
                    Circle()
                        .stroke(Color.gray.opacity(0.2), lineWidth: 4)
                        .frame(width: 60, height: 60)
                    
                    // Animated progress circle
                    Circle()
                        .trim(from: 0, to: 0.7)
                        .stroke(
                            LinearGradient(
                                colors: [Color.blue, Color.purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            style: StrokeStyle(lineWidth: 4, lineCap: .round)
                        )
                        .frame(width: 60, height: 60)
                        .rotationEffect(.degrees(rotationAngle))
                        .onAppear {
                            withAnimation(.linear(duration: 1.0).repeatForever(autoreverses: false)) {
                                rotationAngle = 360
                            }
                        }
                }
                
                // Loading text
                VStack(spacing: 8) {
                    Text("Loading Entry")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                    
                    Text("Preparing your journal entry...")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            .padding(32)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(.ultraThinMaterial)
                    .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 10)
            )
            .scaleEffect(isAnimating ? 1.0 : 0.8)
            .opacity(isAnimating ? 1.0 : 0.0)
            .animation(.easeInOut(duration: 0.2), value: isAnimating)
        }
        .onAppear {
            // Start the appearance animation
            withAnimation(.easeInOut(duration: 0.2)) {
                isAnimating = true
            }
        }
        .onDisappear {
            isAnimating = false
            rotationAngle = 0
        }
    }
}

#Preview {
    JournalTimelineView()
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
