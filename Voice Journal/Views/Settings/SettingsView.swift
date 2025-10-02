import SwiftUI
import SwiftData

struct SettingsView: View {
    @State private var themeManager = ThemeManager.shared
    @State private var showingThemeSelection = false
    @State private var showingExportOptions = false
    @State private var showingClearDataAlert = false
    @Query(sort: \JournalEntry.timestamp, order: .reverse) var entries: [JournalEntry]
    @Environment(\.modelContext) private var modelContext
    
    var body: some View {
        NavigationView {
            List {
                // Appearance Section
                Section("Appearance") {
                    HStack {
                        Image(systemName: "paintbrush.fill")
                            .foregroundColor(themeManager.currentTheme.primaryColor)
                            .frame(width: 24)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Theme")
                                .font(.body)
                            
                            Text(themeManager.currentTheme.name)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        showingThemeSelection = true
                    }
                }
                
                // Data Section
                Section("Data") {
                    HStack {
                        Image(systemName: "square.and.arrow.up")
                            .foregroundColor(.blue)
                            .frame(width: 24)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Export Data")
                                .font(.body)
                            
                            Text("Export your journal entries")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        showingExportOptions = true
                    }
                    
                    HStack {
                        Image(systemName: "trash")
                            .foregroundColor(.red)
                            .frame(width: 24)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Clear All Data")
                                .font(.body)
                            
                            Text("Delete all journal entries")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Text("\(entries.count) entries")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        showingClearDataAlert = true
                    }
                }
                
                // About Section
                Section("About") {
                    HStack {
                        Image(systemName: "info.circle")
                            .foregroundColor(.blue)
                            .frame(width: 24)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Version")
                                .font(.body)
                            
                            Text("1.0.0")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                    }
                    
                    HStack {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.red)
                            .frame(width: 24)
                        
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Made with")
                                .font(.body)
                            
                            Text("SwiftUI & SwiftData")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(isPresented: $showingThemeSelection) {
            ThemeSelectionView(themeManager: themeManager)
        }
        .sheet(isPresented: $showingExportOptions) {
            ExportOptionsView(entries: entries)
        }
        .alert("Clear All Data", isPresented: $showingClearDataAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete All", role: .destructive) {
                clearAllData()
            }
        } message: {
            Text("Are you sure you want to delete all \(entries.count) journal entries? This action cannot be undone.")
        }
    }
    
    private func clearAllData() {
        // Delete all journal entries
        for entry in entries {
            modelContext.delete(entry)
        }
        
        // Save the context
        do {
            try modelContext.save()
            // Provide haptic feedback for successful deletion
            CommonMethods.successHaptic()
        } catch {
            print("Error clearing data: \(error.localizedDescription)")
            CommonMethods.errorHaptic()
        }
    }
}

struct ExportOptionsView: View {
    let entries: [JournalEntry]
    @Environment(\.dismiss) private var dismiss
    @State private var exportManager = ExportManager.shared
    @State private var showingShareSheet = false
    @State private var shareURL: URL?
    @State private var isLoading = false
    @State private var loadingMessage = ""
    
    var body: some View {
        NavigationView {
            List {
                Section("Export Format") {
                    ExportOptionRow(
                        icon: "doc.text.fill",
                        title: "PDF Document",
                        subtitle: "Beautiful formatted journal entries",
                        color: .red,
                        isLoading: isLoading && loadingMessage.contains("PDF")
                    ) {
                        exportToPDF()
                    }
                    
                    ExportOptionRow(
                        icon: "doc.plaintext.fill",
                        title: "Text File",
                        subtitle: "Plain text format",
                        color: .blue,
                        isLoading: isLoading && loadingMessage.contains("Text")
                    ) {
                        exportToText()
                    }
                    
                    ExportOptionRow(
                        icon: "waveform",
                        title: "Audio Files",
                        subtitle: "Export voice recordings",
                        color: .green,
                        isLoading: isLoading && loadingMessage.contains("Audio")
                    ) {
                        exportAudio()
                    }
                }
                
                if !entries.isEmpty {
                    Section("Export Summary") {
                        HStack {
                            Text("Total Entries")
                            Spacer()
                            Text("\(entries.count)")
                                .foregroundColor(.secondary)
                        }
                        
                        HStack {
                            Text("Date Range")
                            Spacer()
                            Text(dateRange)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Export Data")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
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
        .overlay {
            if isLoading {
                LoadingOverlay(message: loadingMessage)
            }
        }
    }
    
    private var dateRange: String {
        guard !entries.isEmpty else { return "No entries" }
        
        let sortedEntries = entries.sorted { $0.timestamp < $1.timestamp }
        let firstDate = sortedEntries.first?.timestamp ?? Date()
        let lastDate = sortedEntries.last?.timestamp ?? Date()
        
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        
        return "\(formatter.string(from: firstDate)) - \(formatter.string(from: lastDate))"
    }
    
    private func exportToPDF() {
        isLoading = true
        loadingMessage = "Preparing PDF Document..."
        
        DispatchQueue.global(qos: .userInitiated).async {
            if let url = exportManager.exportToPDF(entries: entries) {
                DispatchQueue.main.async {
                    isLoading = false
                    shareURL = url
                    showingShareSheet = true
                }
            } else {
                DispatchQueue.main.async {
                    isLoading = false
                }
            }
        }
    }
    
    private func exportToText() {
        isLoading = true
        loadingMessage = "Preparing Text File..."
        
        DispatchQueue.global(qos: .userInitiated).async {
            if let url = exportManager.exportToText(entries: entries) {
                DispatchQueue.main.async {
                    isLoading = false
                    shareURL = url
                    showingShareSheet = true
                }
            } else {
                DispatchQueue.main.async {
                    isLoading = false
                }
            }
        }
    }
    
    private func exportAudio() {
        isLoading = true
        loadingMessage = "Preparing Audio Files..."
        
        DispatchQueue.global(qos: .userInitiated).async {
            // For now, export the first entry's audio as an example
            if let firstEntry = entries.first,
               let url = exportManager.exportAudio(entry: firstEntry) {
                DispatchQueue.main.async {
                    isLoading = false
                    shareURL = url
                    showingShareSheet = true
                }
            } else {
                DispatchQueue.main.async {
                    isLoading = false
                }
            }
        }
    }
}

struct ExportOptionRow: View {
    let icon: String
    let title: String
    let subtitle: String
    let color: Color
    let isLoading: Bool
    let action: () -> Void
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.body)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            if isLoading {
                ProgressView()
                    .scaleEffect(0.8)
            } else {
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            action()
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

struct LoadingOverlay: View {
    let message: String
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.3)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                ProgressView()
                    .scaleEffect(1.5)
                    .tint(.white)
                
                Text(message)
                    .font(.headline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
            }
            .padding(30)
            .background(
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.black.opacity(0.8))
            )
        }
    }
}

#Preview {
    SettingsView()
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
