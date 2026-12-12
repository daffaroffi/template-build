import SwiftUI

struct ContentView: View {
    @State private var tapped = false

    var body: some View {
        VStack(spacing: 24) {
            Text("Halo")
                .font(.largeTitle.bold())

            Button("Tekan") {
                tapped = true
            }
            .buttonStyle(.borderedProminent)

            if tapped {
                Text("Tombolnya jalan.")
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
