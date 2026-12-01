import SwiftUI

struct MiniWindowBackground: View {
    let opacity: Double
    let marketPalette: MarketPalette?

    private let shape = RoundedRectangle(cornerRadius: 14)

    var body: some View {
        background.opacity(opacity)
    }

    @ViewBuilder private var background: some View {
        #if compiler(>=6.2)
        if #available(macOS 26, *) {
            Color.clear.glassEffect(.clear.tint(marketPalette?.accent.opacity(0.25)), in: shape)
        } else {
            fallback
        }
        #else
        fallback
        #endif
    }

    @ViewBuilder private var fallback: some View {
        if let marketPalette {
            shape.fill(marketPalette.cardFill)
        } else {
            shape.fill(Color(nsColor: .windowBackgroundColor))
        }
    }
}
