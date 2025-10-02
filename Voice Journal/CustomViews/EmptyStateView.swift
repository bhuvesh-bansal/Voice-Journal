//
//  EmptyStateView.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI

struct EmptyStateView: View {
    let title: String
    let subtitle: String
    let icon: String
    let actionTitle: String?
    let action: (() -> Void)?
    
    init(
        title: String = "Start Your Journey",
        subtitle: String = "Tap the microphone to record your first voice journal entry",
        icon: String = "mic.circle",
        actionTitle: String? = nil,
        action: (() -> Void)? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
        self.actionTitle = actionTitle
        self.action = action
    }
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            // Icon
            Image(systemName: icon)
                .font(.system(size: 80))
                .foregroundStyle(Color.primaryGradient)
                .scaleEffect(1.0)
                .animation(
                    .easeInOut(duration: 2.0).repeatForever(autoreverses: true),
                    value: icon
                )
            
            // Text content
            VStack(spacing: 12) {
                Text(title)
                    .font(.onboardingTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.textPrimary)
                    .multilineTextAlignment(.center)
                
                Text(subtitle)
                    .font(.onboardingDescription)
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            // Action button (if provided)
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .font(.appButton)
                        .foregroundColor(.white)
                        .hSpacing()
                        .frame(height: 50)
                        .background(Color.primaryGradient)
                        .appCornerRadius()
                }
                .padding(.horizontal, 32)
            }
            
            Spacer()
        }
        .fillScreen()
        .appBackground()
    }
}

struct EmptyJournalView: View {
    let onStartRecording: () -> Void
    
    var body: some View {
        EmptyStateView(
            title: "Your Journal is Empty",
            subtitle: "Start capturing your thoughts and memories with voice recordings",
            icon: "book.closed",
            actionTitle: "Record First Entry",
            action: onStartRecording
        )
    }
}

struct EmptySearchView: View {
    let searchTerm: String
    
    var body: some View {
        EmptyStateView(
            title: "No Results Found",
            subtitle: "No journal entries match '\(searchTerm)'. Try different keywords or check your spelling.",
            icon: "magnifyingglass"
        )
    }
}

struct EmptyFavoritesView: View {
    var body: some View {
        EmptyStateView(
            title: "No Favorites Yet",
            subtitle: "Mark journal entries as favorites to see them here",
            icon: "heart"
        )
    }
}

struct EmptyTrashView: View {
    var body: some View {
        EmptyStateView(
            title: "Trash is Empty",
            subtitle: "Deleted journal entries will appear here",
            icon: "trash"
        )
    }
}

struct NetworkErrorView: View {
    let onRetry: () -> Void
    
    var body: some View {
        EmptyStateView(
            title: "Connection Error",
            subtitle: "Unable to connect to the server. Please check your internet connection and try again.",
            icon: "wifi.exclamationmark",
            actionTitle: "Try Again",
            action: onRetry
        )
    }
}

struct PermissionDeniedView: View {
    let permission: String
    let onOpenSettings: () -> Void
    
    var body: some View {
        EmptyStateView(
            title: "Permission Required",
            subtitle: "\(permission) access is required to use this feature. Please enable it in Settings.",
            icon: "exclamationmark.triangle",
            actionTitle: "Open Settings",
            action: onOpenSettings
        )
    }
}

#Preview {
    VStack {
        EmptyJournalView(onStartRecording: {})
        EmptySearchView(searchTerm: "example")
        EmptyFavoritesView()
        NetworkErrorView(onRetry: {})
    }
}
