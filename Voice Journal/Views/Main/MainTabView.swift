//
//  MainTabView.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI
import SwiftData

struct MainTabView: View {
    @Bindable var appState: AppState
    @Bindable var audioRecorder: AudioRecorder
    @Bindable var transcriptionService: TranscriptionService
    @Bindable var themeManager: ThemeManager
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        TabView {
            // Voice Capture Tab
            VoiceCaptureView(
                appState: appState,
                audioRecorder: audioRecorder,
                transcriptionService: transcriptionService,
                onEntryCreated: { entry in
                    modelContext.insert(entry)
                    try? modelContext.save()
                }
            )
            .tabItem {
                Image(systemName: "mic.circle.fill")
                Text("Record")
            }
            
            // Journal Timeline Tab
            JournalTimelineView()
                .tabItem {
                    Image(systemName: "list.bullet.circle.fill")
                    Text("Journal")
                }
            
            // Analytics Tab
            AnalyticsDashboardView()
                .tabItem {
                    Image(systemName: "chart.bar.fill")
                    Text("Analytics")
                }
            
            // Settings Tab
            SettingsView()
                .tabItem {
                    Image(systemName: "gear.circle.fill")
                    Text("Settings")
                }
        }
        .accentColor(themeManager.currentTheme.primaryColor)
    }
}

#Preview {
    MainTabView(
        appState: AppState(),
        audioRecorder: AudioRecorder(),
        transcriptionService: TranscriptionService(),
        themeManager: ThemeManager.shared
    )
    .modelContainer(for: JournalEntry.self, inMemory: true)
}
