//
//  Voice_JournalApp.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI
import SwiftData

@main
struct Voice_JournalApp: App {
    let modelContainer: ModelContainer
    @State private var appState = AppState()
    @State private var audioRecorder = AudioRecorder()
    @State private var transcriptionService = TranscriptionService()
    @State private var siriShortcutsManager = SiriShortcutsManager.shared
    @State private var themeManager = ThemeManager.shared
    
    init() {
        do {
            modelContainer = try ModelContainer(for: JournalEntry.self)
        } catch {
            fatalError("Could not initialize ModelContainer: \(error)")
        }
    }
    
    var body: some Scene {
        WindowGroup {
            SplashView()
                .environment(appState)
                .environment(audioRecorder)
                .environment(transcriptionService)
                .environment(siriShortcutsManager)
                .environment(themeManager)
                .modelContainer(modelContainer)
                .onAppear {
                    siriShortcutsManager.setupSiriShortcuts()
                }
        }
    }
}
