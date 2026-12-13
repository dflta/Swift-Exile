import SwiftUI

// Reusable views from the Figma file's "New" section (LirOORuSB0mfdYE5aJZ5pV, node 13:1506). They
// follow the app's light or dark appearance (Settings ▸ Game ▸ Appearance).

/// Figma "Banner" (11:641): a 32 × 32 slot for an icon or a spinner, a bold title, and a secondary
/// message on Liquid Glass.
struct Banner<Leading: View>: View {
    let title: String
    let message: String
    @ViewBuilder let leading: () -> Leading

    var body: some View {
        HStack(spacing: 12) {
            leading()
                .frame(width: 32, height: 32)
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.system(size: 13, weight: .bold))
                Text(message).font(.system(size: 11)).foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 12)
        .padding(.leading, 12)
        .padding(.trailing, 20)
        .glassBackground(cornerRadius: 20)
        .fixedSize()
    }
}

/// Figma "Card Simple" (12:883): any content on the Ultra Thick material, sized to the content.
struct CardSimple<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        content()
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(.ultraThickMaterial, in: RoundedRectangle(cornerRadius: 7, style: .continuous))
            .fixedSize()
    }
}

extension View {
    /// Liquid Glass on macOS 26 and later, a material before it.
    @ViewBuilder
    func glassBackground(cornerRadius: CGFloat) -> some View {
        let shape = RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
        if #available(macOS 26, *) {
            glassEffect(.regular, in: shape)
        } else {
            background(.regularMaterial, in: shape)
        }
    }
}
