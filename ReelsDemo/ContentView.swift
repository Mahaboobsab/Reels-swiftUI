import SwiftUI

// MARK: - Usage
struct ContentView: View {    
    var body: some View {
        ReelsView(viewModel: ReelsViewModel())
    }
}

#Preview {
    ContentView()
}
