import SwiftUI

struct ContentView: View {
    private let background = Color(red: 9 / 255, green: 12 / 255, blue: 16 / 255)
    private let panel = Color(red: 19 / 255, green: 24 / 255, blue: 31 / 255)
    private let border = Color(red: 49 / 255, green: 57 / 255, blue: 66 / 255)
    private let mint = Color(red: 107 / 255, green: 240 / 255, blue: 181 / 255)

    @ScaledMetric(relativeTo: .largeTitle) private var titleSize = 48.0

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                VStack(spacing: 4) {
                    Image(systemName: "shield")
                        .font(.title)
                        .foregroundStyle(mint)
                        .frame(width: 64, height: 64)
                        .background(mint.opacity(0.10), in: RoundedRectangle(cornerRadius: 18))
                        .padding(.bottom, 16)
                        .accessibilityHidden(true)

                    Text("RysCloak")
                        .font(.system(size: titleSize, weight: .bold))
                        .accessibilityAddTraits(.isHeader)

                    Text("iOS 版")
                        .font(.body)
                        .foregroundStyle(mint)
                }

                Image("apple.png")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 240)
                    .accessibilityLabel("App Store")
                    .padding(18)
                    .background(panel, in: RoundedRectangle(cornerRadius: 26))
                    .overlay {
                        RoundedRectangle(cornerRadius: 26)
                            .strokeBorder(border)
                            .accessibilityHidden(true)
                    }
            }
            .multilineTextAlignment(.center)
            .frame(maxWidth: 500)
            .padding(.horizontal, 24)
            .padding(.top, 40)
            .padding(.bottom, 28)
            .frame(maxWidth: .infinity)
        }
        .background(background.ignoresSafeArea())
        .preferredColorScheme(.dark)
    }
}
