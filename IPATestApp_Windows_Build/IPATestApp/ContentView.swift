import SwiftUI

struct ContentView: View {
    @State private var taps = 0

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.05, green: 0.10, blue: 0.22),
                         Color(red: 0.10, green: 0.28, blue: 0.42)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 22) {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 66))
                    .foregroundStyle(.mint)

                Text("IPA Test")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)

                Text("إذا ظهرت لك هذه الشاشة، فالتطبيق اشتغل بنجاح.")
                    .font(.system(size: 17))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white.opacity(0.85))

                VStack(spacing: 8) {
                    Text("عدد الضغطات")
                        .foregroundStyle(.white.opacity(0.7))
                    Text("\(taps)")
                        .font(.system(size: 42, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white)
                }
                .padding(22)
                .frame(maxWidth: .infinity)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 22))

                Button {
                    taps += 1
                } label: {
                    Label("جرّب الزر", systemImage: "hand.tap.fill")
                        .font(.headline)
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.mint, in: RoundedRectangle(cornerRadius: 16))
                }
            }
            .padding(26)
        }
    }
}
