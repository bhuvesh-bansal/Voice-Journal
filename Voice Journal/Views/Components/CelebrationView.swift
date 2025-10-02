import SwiftUI

struct CelebrationView: View {
    @State private var isAnimating = false
    @State private var confettiPieces: [ConfettiPiece] = []
    
    let message: String
    let onComplete: () -> Void
    
    var body: some View {
        ZStack {
            // Confetti Animation
            ForEach(confettiPieces, id: \.id) { piece in
                ConfettiPieceView(piece: piece)
            }
            
            // Success Message
            VStack(spacing: 20) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.green)
                    .scaleEffect(isAnimating ? 1.2 : 0.8)
                    .animation(.spring(response: 0.6, dampingFraction: 0.6), value: isAnimating)
                
                Text(message)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .opacity(isAnimating ? 1.0 : 0.0)
                    .animation(.easeInOut(duration: 0.5).delay(0.2), value: isAnimating)
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(.ultraThinMaterial)
                    .shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 10)
            )
            .scaleEffect(isAnimating ? 1.0 : 0.8)
            .animation(.spring(response: 0.6, dampingFraction: 0.6), value: isAnimating)
        }
        .onAppear {
            startCelebration()
        }
    }
    
    private func startCelebration() {
        // Create confetti pieces
        confettiPieces = (0..<50).map { _ in
            ConfettiPiece(
                id: UUID(),
                x: Double.random(in: 0...1),
                y: -0.1,
                color: [.red, .blue, .green, .yellow, .purple, .orange].randomElement() ?? .blue,
                rotation: Double.random(in: 0...360),
                scale: Double.random(in: 0.5...1.0)
            )
        }
        
        // Start animations
        withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) {
            isAnimating = true
        }
        
        // Animate confetti
        withAnimation(.easeOut(duration: 2.0)) {
            for i in confettiPieces.indices {
                confettiPieces[i].y = Double.random(in: 1.0...1.5)
                confettiPieces[i].rotation += Double.random(in: 180...720)
            }
        }
        
        // Complete after animation
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            onComplete()
        }
    }
}

struct ConfettiPiece {
    let id: UUID
    var x: Double
    var y: Double
    let color: Color
    var rotation: Double
    let scale: Double
}

struct ConfettiPieceView: View {
    let piece: ConfettiPiece
    
    var body: some View {
        Circle()
            .fill(piece.color)
            .frame(width: 8, height: 8)
            .scaleEffect(piece.scale)
            .rotationEffect(.degrees(piece.rotation))
            .position(
                x: UIScreen.main.bounds.width * piece.x,
                y: UIScreen.main.bounds.height * piece.y
            )
    }
}

// MARK: - Streak Celebration
struct StreakCelebrationView: View {
    let streakCount: Int
    let onComplete: () -> Void
    
    var body: some View {
        ZStack {
            // Fire animation background
            Circle()
                .fill(
                    RadialGradient(
                        colors: [.orange.opacity(0.3), .red.opacity(0.1), .clear],
                        center: .center,
                        startRadius: 20,
                        endRadius: 100
                    )
                )
                .frame(width: 200, height: 200)
                .scaleEffect(1.2)
                .animation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true), value: streakCount)
            
            VStack(spacing: 16) {
                Text("🔥")
                    .font(.system(size: 60))
                    .scaleEffect(1.2)
                    .animation(.spring(response: 0.6, dampingFraction: 0.6), value: streakCount)
                
                Text("\(streakCount) Day Streak!")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.orange)
                
                Text("You're on fire! 🔥")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            .padding(40)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(.ultraThinMaterial)
                    .shadow(color: .orange.opacity(0.2), radius: 20, x: 0, y: 10)
            )
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                onComplete()
            }
        }
    }
}

#Preview {
    CelebrationView(message: "Entry Saved!") {
        print("Celebration complete")
    }
}
