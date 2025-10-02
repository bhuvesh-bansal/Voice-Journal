import SwiftUI
import SwiftData
import Charts

struct AnalyticsDashboardView: View {
    @Query(sort: \JournalEntry.timestamp, order: .reverse) var entries: [JournalEntry]
    @State private var analyticsManager = AnalyticsManager.shared
    @State private var selectedTimeframe: TimeFrame = .week
    
    enum TimeFrame: String, CaseIterable {
        case week = "Week"
        case month = "Month"
        case all = "All Time"
    }
    
    var filteredEntries: [JournalEntry] {
        switch selectedTimeframe {
        case .week:
            return analyticsManager.getEntriesThisWeek(from: entries)
        case .month:
            return analyticsManager.getEntriesThisMonth(from: entries)
        case .all:
            return entries
        }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // Time Frame Selector
                    Picker("Time Frame", selection: $selectedTimeframe) {
                        ForEach(TimeFrame.allCases, id: \.self) { timeframe in
                            Text(timeframe.rawValue).tag(timeframe)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                    .padding(.horizontal, 20)
                    
                    // Stats Cards
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        StatCard(
                            title: "Current Streak",
                            value: "\(analyticsManager.calculateCurrentStreak(from: filteredEntries))",
                            subtitle: "days",
                            icon: "flame.fill",
                            color: .orange
                        )
                        
                        StatCard(
                            title: "Total Entries",
                            value: "\(analyticsManager.getTotalEntries(from: filteredEntries))",
                            subtitle: "entries",
                            icon: "book.fill",
                            color: .blue
                        )
                        
                        StatCard(
                            title: "Words Written",
                            value: "\(analyticsManager.getTotalWords(from: filteredEntries))",
                            subtitle: "words",
                            icon: "textformat.abc",
                            color: .green
                        )
                        
                        StatCard(
                            title: "Audio Duration",
                            value: formatDuration(analyticsManager.getTotalDuration(from: filteredEntries)),
                            subtitle: "recorded",
                            icon: "waveform",
                            color: .purple
                        )
                    }
                    .padding(.horizontal, 20)
                    
                    
                    // Weekly Activity Chart
                    if !filteredEntries.isEmpty {
                        WeeklyActivityChart(entries: filteredEntries)
                            .padding(.horizontal, 20)
                    }
                    
                    // Insights
                    InsightsCard(entries: filteredEntries)
                        .padding(.horizontal, 20)
                }
                .padding(.vertical, 20)
            }
            .navigationTitle("Analytics")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let hours = Int(duration) / 3600
        let minutes = Int(duration) % 3600 / 60
        
        if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.title2)
                
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(color.opacity(0.2), lineWidth: 1)
                )
        )
    }
}


struct WeeklyActivityChart: View {
    let entries: [JournalEntry]
    @State private var analyticsManager = AnalyticsManager.shared
    
    var dayOfWeekData: [DayActivity] {
        let dayCounts = analyticsManager.getEntriesByDayOfWeek(from: entries)
        let dayNames = ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
        
        return dayNames.enumerated().map { index, name in
            DayActivity(day: name, count: dayCounts[index + 1] ?? 0)
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "chart.bar.fill")
                    .foregroundColor(.blue)
                    .font(.title2)
                
                Text("Weekly Activity")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
            }
            
            Chart(dayOfWeekData, id: \.day) { item in
                BarMark(
                    x: .value("Day", item.day),
                    y: .value("Entries", item.count)
                )
                .foregroundStyle(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .bottom,
                        endPoint: .top
                    )
                )
                .cornerRadius(4)
            }
            .frame(height: 150)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.blue.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

struct InsightsCard: View {
    let entries: [JournalEntry]
    @State private var analyticsManager = AnalyticsManager.shared
    
    var insights: [String] {
        analyticsManager.generateInsights(from: entries)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "lightbulb.fill")
                    .foregroundColor(.yellow)
                    .font(.title2)
                
                Text("Insights")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
            }
            
            if insights.isEmpty {
                Text("Keep journaling to unlock insights!")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            } else {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(insights, id: \.self) { insight in
                        HStack(alignment: .top, spacing: 12) {
                            Circle()
                                .fill(Color.yellow)
                                .frame(width: 6, height: 6)
                                .padding(.top, 6)
                            
                            Text(insight)
                                .font(.body)
                                .foregroundColor(.primary)
                        }
                    }
                }
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.yellow.opacity(0.2), lineWidth: 1)
                )
        )
    }
}

struct DayActivity {
    let day: String
    let count: Int
}

#Preview {
    AnalyticsDashboardView()
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
