//
//  ContentView.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(AppState.self) private var appState
    @Environment(AudioRecorder.self) private var audioRecorder
    @Environment(TranscriptionService.self) private var transcriptionService
    @Environment(ThemeManager.self) private var themeManager
    
    var body: some View {
        Group {
            if appState.hasCompletedOnboarding {
                MainTabView(
                    appState: appState,
                    audioRecorder: audioRecorder,
                    transcriptionService: transcriptionService,
                    themeManager: themeManager
                )
            } else {
                OnboardingView(appState: appState)
            }
        }
        .animation(.easeInOut(duration: 0.5), value: appState.hasCompletedOnboarding)
    }
}

#Preview {
    ContentView()
        .environment(AppState())
        .environment(AudioRecorder())
        .environment(TranscriptionService())
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
