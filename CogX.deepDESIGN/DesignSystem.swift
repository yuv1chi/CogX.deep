import SwiftUI
import UIKit

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }

    static let cogxPaper = Color(hex: 0xF2EFE6)
    static let cogxCard = Color(hex: 0xFBF8EF)
    static let cogxInk = Color(hex: 0x1C1C1A)
    static let cogxMuted = Color(hex: 0x6F6B60)
    static let cogxRule = Color(hex: 0xC9C2B2)
    static let cogxElectric = Color(hex: 0x2457FF)
    static let cogxAcid = Color(hex: 0xB8F24A)
    static let cogxSignal = Color(hex: 0xFF6A2A)
    static let cogxMagenta = Color(hex: 0xE03BB5)
}

extension Font {
    static func cogxMono(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .monospaced)
    }

    static func cogxSans(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .default)
    }

    static func cogxSerif(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }

    static func cogxBody(_ size: CGFloat) -> Font {
        .system(size: size, weight: .regular, design: .default)
    }
}

struct GridPaper: View {
    var body: some View {
        GeometryReader { geo in
            Path { path in
                for x in stride(from: CGFloat(0), through: geo.size.width, by: 28) {
                    path.move(to: CGPoint(x: x, y: 0))
                    path.addLine(to: CGPoint(x: x, y: geo.size.height))
                }
                for y in stride(from: CGFloat(0), through: geo.size.height, by: 28) {
                    path.move(to: CGPoint(x: 0, y: y))
                    path.addLine(to: CGPoint(x: geo.size.width, y: y))
                }
            }
            .stroke(Color.cogxInk.opacity(0.06), lineWidth: 0.5)
        }
    }
}

struct CogXBackground<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        ZStack {
            Color.cogxPaper.ignoresSafeArea()
            GridPaper()
                .opacity(0.45)
                .ignoresSafeArea()
            content
        }
    }
}

struct PaperCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(16)
            .background(Color.cogxCard)
            .overlay(
                RoundedRectangle(cornerRadius: 2)
                    .stroke(Color.cogxInk.opacity(0.22), lineWidth: 1)
            )
            .shadow(color: Color.cogxInk.opacity(0.12), radius: 0, x: 2, y: 2)
    }
}

struct MonoLabel: View {
    let text: String

    init(_ text: String) {
        self.text = text
    }

    var body: some View {
        Text(text.uppercased())
            .font(.cogxMono(11, weight: .medium))
            .tracking(1.2)
            .foregroundStyle(Color.cogxMuted)
    }
}

struct TactileButton<Label: View>: View {
    let action: () -> Void
    let label: () -> Label

    init(action: @escaping () -> Void, @ViewBuilder label: @escaping () -> Label) {
        self.action = action
        self.label = label
    }

    var body: some View {
        Button(action: {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            action()
        }) {
            label()
        }
        .buttonStyle(TactileButtonStyle())
    }
}

struct TactileButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.985 : 1)
            .offset(y: configuration.isPressed ? 2 : 0)
            .animation(
                .spring(response: 0.18, dampingFraction: 0.75),
                value: configuration.isPressed
            )
    }
}

struct InstrumentMeter: View {
    let value: Double
    let label: String

    var body: some View {
        let clamped = max(0, min(1, value))
        return VStack(alignment: .leading, spacing: 6) {
            MonoLabel(label)
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color.cogxInk.opacity(0.10))
                    Rectangle()
                        .fill(Color.cogxSignal)
                        .frame(width: geo.size.width * CGFloat(clamped))
                }
            }
            .frame(height: 8)
            .overlay(
                Rectangle()
                    .stroke(Color.cogxInk.opacity(0.35), lineWidth: 1)
            )
        }
    }
}

struct StatTile: View {
    let label: String
    let value: String
    let detail: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            MonoLabel(label)
            Text(value)
                .font(.cogxMono(28, weight: .semibold))
                .foregroundStyle(Color.cogxInk)
            Text(detail)
                .font(.cogxBody(12))
                .foregroundStyle(Color.cogxMuted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color.cogxCard)
        .overlay(
            RoundedRectangle(cornerRadius: 2)
                .stroke(Color.cogxInk.opacity(0.22), lineWidth: 1)
        )
    }
}