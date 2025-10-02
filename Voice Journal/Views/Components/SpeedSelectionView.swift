import SwiftUI

struct SpeedSelectionView: View {
    @Binding var selectedSpeed: Float
    let onSpeedChanged: (Float) -> Void
    @State private var themeManager = ThemeManager.shared
    
    private let speedOptions: [Float] = [0.5, 0.75, 1.0, 1.25, 1.5, 2.0]
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Playback Speed")
                .font(.headline)
                .fontWeight(.semibold)
                .padding(.top, 8)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ForEach(speedOptions, id: \.self) { speed in
                    SpeedButton(
                        speed: speed,
                        isSelected: selectedSpeed == speed,
                        themeManager: themeManager
                    ) {
                        selectedSpeed = speed
                        onSpeedChanged(speed)
                    }
                }
            }
            .padding(.horizontal, 16)
            
            Spacer()
        }
        .frame(width: 200, height: 150)
    }
}

struct SpeedButton: View {
    let speed: Float
    let isSelected: Bool
    let themeManager: ThemeManager
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            Text("\(speed, specifier: "%.2f")x")
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(isSelected ? .white : .primary)
                .frame(maxWidth: .infinity)
                .frame(height: 32)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(isSelected ? themeManager.currentTheme.primaryColor : Color.gray.opacity(0.2))
                )
        }
        .scaleEffect(isSelected ? 1.05 : 1.0)
        .animation(.easeInOut(duration: 0.2), value: isSelected)
    }
}

#Preview {
    SpeedSelectionView(selectedSpeed: .constant(1.0)) { _ in }
}
