//
//  ErrorView.swift
//  Voice Journal
//
//  Created by Bhuvesh Bansal on 02/10/25.
//

import SwiftUI

struct ErrorView: View {
    let error: String
    let onDismiss: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 50))
                .foregroundColor(.red)
            
            Text("Something went wrong")
                .font(.title2)
                .fontWeight(.semibold)
            
            Text(error)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)
            
            Button("Try Again") {
                onDismiss()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding(32)
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .padding(.horizontal, 32)
    }
}

#Preview {
    ZStack {
        Color.black.opacity(0.3)
            .ignoresSafeArea()
        
        ErrorView(
            error: "Failed to record audio. Please check your microphone permissions.",
            onDismiss: {}
        )
    }
}
