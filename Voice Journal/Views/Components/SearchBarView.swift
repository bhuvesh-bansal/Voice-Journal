import SwiftUI

struct SearchBarView: View {
    @Bindable var searchManager: SearchManager
    @FocusState private var isSearchFocused: Bool
    
    var body: some View {
        HStack(spacing: 12) {
            // Search Icon
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)
                .font(.system(size: 16, weight: .medium))
            
            // Search Text Field
            TextField("Search your journal entries...", text: $searchManager.searchText)
                .textFieldStyle(PlainTextFieldStyle())
                .focused($isSearchFocused)
                .onChange(of: searchManager.searchText) { _, newValue in
                    if newValue.isEmpty {
                        searchManager.endSearch()
                    } else {
                        searchManager.startSearch()
                    }
                }
                .onSubmit {
                    isSearchFocused = false
                }
            
            // Clear Button
            if !searchManager.searchText.isEmpty {
                Button(action: {
                    searchManager.clearSearch()
                    isSearchFocused = false
                    CommonMethods.selectionHaptic()
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.secondary)
                        .font(.system(size: 16))
                }
                .transition(.scale.combined(with: .opacity))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            isSearchFocused ? Color.blue : Color.clear,
                            lineWidth: 2
                        )
                )
        )
        .animation(.easeInOut(duration: 0.2), value: isSearchFocused)
        .animation(.easeInOut(duration: 0.2), value: searchManager.searchText.isEmpty)
    }
}

#Preview {
    SearchBarView(searchManager: SearchManager())
        .padding()
}
