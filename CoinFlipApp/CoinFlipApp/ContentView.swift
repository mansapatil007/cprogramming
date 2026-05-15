import SwiftUI

enum CoinSide {
    case heads, tails

    var label: String {
        self == .heads ? "HEADS" : "TAILS"
    }

    var symbol: String {
        self == .heads ? "H" : "T"
    }

    var color: Color {
        self == .heads ? Color(red: 0.85, green: 0.65, blue: 0.13) : Color(red: 0.72, green: 0.72, blue: 0.72)
    }
}

struct ContentView: View {
    @State private var coinSide: CoinSide = .heads
    @State private var isFlipping = false
    @State private var rotationDegrees: Double = 0
    @State private var flipCount = 0
    @State private var headsCount = 0
    @State private var tailsCount = 0
    @State private var showResult = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.1, green: 0.1, blue: 0.2), Color(red: 0.05, green: 0.05, blue: 0.15)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 40) {
                Text("Coin Flip")
                    .font(.system(size: 38, weight: .bold, design: .rounded))
                    .foregroundColor(.white)

                Spacer()

                // Coin
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                colors: [coinSide.color.opacity(0.9), coinSide.color],
                                center: .topLeading,
                                startRadius: 20,
                                endRadius: 120
                            )
                        )
                        .frame(width: 200, height: 200)
                        .shadow(color: coinSide.color.opacity(0.6), radius: 20, x: 0, y: 10)
                        .overlay(
                            Circle()
                                .strokeBorder(coinSide.color.opacity(0.5), lineWidth: 6)
                                .padding(8)
                        )

                    Text(coinSide.symbol)
                        .font(.system(size: 80, weight: .black, design: .rounded))
                        .foregroundColor(.white.opacity(0.9))
                }
                .rotation3DEffect(
                    .degrees(rotationDegrees),
                    axis: (x: 0, y: 1, z: 0)
                )
                .scaleEffect(isFlipping ? 1.05 : 1.0)
                .animation(.easeInOut(duration: 0.1), value: isFlipping)

                // Result label
                Text(showResult ? coinSide.label : " ")
                    .font(.system(size: 32, weight: .semibold, design: .rounded))
                    .foregroundColor(coinSide.color)
                    .animation(.easeIn(duration: 0.3), value: showResult)

                Spacer()

                // Stats
                HStack(spacing: 40) {
                    StatView(label: "Heads", count: headsCount, color: Color(red: 0.85, green: 0.65, blue: 0.13))
                    StatView(label: "Flips", count: flipCount, color: .white)
                    StatView(label: "Tails", count: tailsCount, color: Color(red: 0.72, green: 0.72, blue: 0.72))
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 20)
                .background(.white.opacity(0.07))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding(.horizontal, 30)

                // Flip button
                Button(action: flipCoin) {
                    HStack(spacing: 12) {
                        Image(systemName: "arrow.triangle.2.circlepath")
                            .font(.system(size: 20, weight: .semibold))
                        Text("Flip Coin")
                            .font(.system(size: 22, weight: .semibold, design: .rounded))
                    }
                    .foregroundColor(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 18)
                    .background(
                        LinearGradient(
                            colors: [Color(red: 0.95, green: 0.80, blue: 0.30), Color(red: 0.85, green: 0.65, blue: 0.13)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: Color(red: 0.85, green: 0.65, blue: 0.13).opacity(0.5), radius: 12, x: 0, y: 6)
                }
                .disabled(isFlipping)
                .opacity(isFlipping ? 0.7 : 1.0)
                .padding(.horizontal, 30)
                .padding(.bottom, 20)
            }
        }
    }

    private func flipCoin() {
        guard !isFlipping else { return }

        isFlipping = true
        showResult = false

        let result: CoinSide = Bool.random() ? .heads : .tails
        let totalRotation = 360.0 * 5 + (result == coinSide ? 0 : 180)

        withAnimation(.timingCurve(0.2, 0.8, 0.3, 1.0, duration: 1.2)) {
            rotationDegrees += totalRotation
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
            coinSide = result
            flipCount += 1
            if result == .heads {
                headsCount += 1
            } else {
                tailsCount += 1
            }
            isFlipping = false
            showResult = true
        }
    }
}

struct StatView: View {
    let label: String
    let count: Int
    let color: Color

    var body: some View {
        VStack(spacing: 6) {
            Text("\(count)")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundColor(color)
            Text(label)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.6))
        }
    }
}

#Preview {
    ContentView()
}
