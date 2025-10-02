import Foundation
import SwiftUI
import Observation

@Observable
class ThemeManager {
    static let shared = ThemeManager()
    
    private init() {
        loadSavedTheme()
    }
    
    var currentTheme: AppTheme = .default {
        didSet {
            saveTheme()
        }
    }
    
    private func loadSavedTheme() {
        if let savedThemeName = UserDefaults.standard.string(forKey: "selectedTheme"),
           let theme = AppTheme.allCases.first(where: { $0.name == savedThemeName }) {
            currentTheme = theme
        }
    }
    
    private func saveTheme() {
        UserDefaults.standard.set(currentTheme.name, forKey: "selectedTheme")
    }
}

enum AppTheme: String, CaseIterable {
    case `default` = "default"
    case ocean = "ocean"
    case sunset = "sunset"
    case forest = "forest"
    case cosmic = "cosmic"
    case minimal = "minimal"
    
    var name: String {
        switch self {
        case .default: return "Default"
        case .ocean: return "Ocean"
        case .sunset: return "Sunset"
        case .forest: return "Forest"
        case .cosmic: return "Cosmic"
        case .minimal: return "Minimal"
        }
    }
    
    var icon: String {
        switch self {
        case .default: return "paintbrush.fill"
        case .ocean: return "drop.fill"
        case .sunset: return "sun.max.fill"
        case .forest: return "leaf.fill"
        case .cosmic: return "sparkles"
        case .minimal: return "circle.fill"
        }
    }
    
    var primaryColor: Color {
        switch self {
        case .default: return .blue
        case .ocean: return .cyan
        case .sunset: return .orange
        case .forest: return .green
        case .cosmic: return .purple
        case .minimal: return .gray
        }
    }
    
    var secondaryColor: Color {
        switch self {
        case .default: return .purple
        case .ocean: return .blue
        case .sunset: return .red
        case .forest: return .mint
        case .cosmic: return .pink
        case .minimal: return .secondary
        }
    }
    
    var accentColor: Color {
        switch self {
        case .default: return .blue
        case .ocean: return .cyan
        case .sunset: return .orange
        case .forest: return .green
        case .cosmic: return .purple
        case .minimal: return .primary
        }
    }
    
    var backgroundGradient: LinearGradient {
        switch self {
        case .default:
            return LinearGradient(
                colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .ocean:
            return LinearGradient(
                colors: [Color.cyan.opacity(0.1), Color.blue.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .sunset:
            return LinearGradient(
                colors: [Color.orange.opacity(0.1), Color.red.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .forest:
            return LinearGradient(
                colors: [Color.green.opacity(0.1), Color.mint.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .cosmic:
            return LinearGradient(
                colors: [Color.purple.opacity(0.1), Color.pink.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        case .minimal:
            return LinearGradient(
                colors: [Color.gray.opacity(0.05), Color.gray.opacity(0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
    }
    
    var buttonGradient: LinearGradient {
        return LinearGradient(
            colors: [primaryColor, secondaryColor],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    var cardBackground: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(.ultraThinMaterial)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(primaryColor.opacity(0.2), lineWidth: 1)
            )
            .shadow(color: primaryColor.opacity(0.1), radius: 8, x: 0, y: 4)
    }
    
    var description: String {
        switch self {
        case .default: return "Classic blue and purple theme"
        case .ocean: return "Calming ocean blues and cyans"
        case .sunset: return "Warm sunset oranges and reds"
        case .forest: return "Natural greens and mint tones"
        case .cosmic: return "Mystical purples and pinks"
        case .minimal: return "Clean and minimal grays"
        }
    }
}
