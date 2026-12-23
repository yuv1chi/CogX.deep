import SwiftUI

struct LessonVisualView: View {
    let visual: LessonVisual

    var body: some View {
        switch visual {
        case .biasFunnel:
            BiasFunnelView()
        case .decisionTree:
            DecisionTreeView()
        case .stoicControl:
            StoicControlView()
        case .memoryPalace:
            MemoryPalaceView()
        case .systemsLoop:
            SystemsLoopView()
        }
    }
}

struct PuzzleVisualView: View {
    let visual: PuzzleVisual

    var body: some View {
        switch visual {
        case .none:
            EmptyView()
        case .sequence:
            Text("2  ·  6  ·  12  ·  20  ·  30  ·  ?")
                .font(.cogxMono(16, weight: .medium))
        case .grid:
            Text("▦  ▦  ▦\n▦  ?  ▦\n▦  ▦  ▦")
                .font(.cogxMono(22, weight: .medium))
                .multilineTextAlignment(.center)
        case .tree:
            Text("A ─┬─ B\n   └─ C")
                .font(.cogxMono(16, weight: .medium))
        case .cards:
            Text("□  □  □  □")
                .font(.cogxMono(24, weight: .medium))
        case .scenario:
            Text("◉  →  ◉  →  ?")
                .font(.cogxMono(18, weight: .medium))
        }
    }
}

private struct BiasFunnelView: View {
    private let stages = ["Evidence", "Filter", "Story", "Decision"]

    var body: some View {
        VStack(spacing: 8) {
            MonoLabel("Interpretation funnel")
            ForEach(0..<stages.count, id: \.self) { index in
                HStack(spacing: 10) {
                    Text(stages[index])
                        .font(.cogxMono(11, weight: .medium))
                        .foregroundStyle(Color.cogxMuted)
                        .frame(width: 70, alignment: .leading)

                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.cogxElectric.opacity(0.15 + Double(index) * 0.16))
                        .frame(width: CGFloat(180 - index * 30), height: 16)
                }
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.cogxCard)
        .overlay(Rectangle().stroke(Color.cogxInk.opacity(0.22), lineWidth: 1))
    }
}

private struct DecisionTreeView: View {
    var body: some View {
        VStack(spacing: 10) {
            MonoLabel("Second-order branch")
            Text("Action")
                .font(.cogxMono(12, weight: .semibold))
            HStack(spacing: 28) {
                node("Immediate effect")
                node("Response")
                node("Later effect")
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity)
        .background(Color.cogxCard)
        .overlay(Rectangle().stroke(Color.cogxInk.opacity(0.22), lineWidth: 1))
    }

    private func node(_ text: String) -> some View {
        Text(text)
            .font(.cogxMono(10, weight: .medium))
            .multilineTextAlignment(.center)
            .padding(8)
            .background(Color.cogxElectric.opacity(0.12))
            .overlay(Rectangle().stroke(Color.cogxInk.opacity(0.25), lineWidth: 1))
    }
}

private struct StoicControlView: View {
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            column(title: "In your control", items: ["Preparation", "Tone", "Next question", "Effort"])
            column(title: "Not in your control", items: ["Other person", "Traffic", "Outcome", "Reputation"])
        }
        .padding(14)
        .background(Color.cogxCard)
        .overlay(Rectangle().stroke(Color.cogxInk.opacity(0.22), lineWidth: 1))
    }

    private func column(title: String, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            MonoLabel(title)
            ForEach(items, id: \.self) { item in
                Text("• \(item)")
                    .font(.cogxBody(12))
                    .foregroundStyle(Color.cogxInk)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct MemoryPalaceView: View {
    private let columns = Array(repeating: GridItem(.flexible()), count: 4)

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            MonoLabel("Route of loci")
            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(0..<12, id: \.self) { index in
                    Circle()
                        .fill(index == 5 ? Color.cogxSignal : Color.cogxElectric.opacity(0.18))
                        .frame(height: 22)
                        .overlay(
                            Text("\(index + 1)")
                                .font(.cogxMono(9, weight: .medium))
                                .foregroundStyle(Color.cogxInk)
                        )
                }
            }
        }
        .padding(14)
        .background(Color.cogxCard)
        .overlay(Rectangle().stroke(Color.cogxInk.opacity(0.22), lineWidth: 1))
    }
}

private struct SystemsLoopView: View {
    var body: some View {
        VStack(spacing: 6) {
            Text("↻")
                .font(.system(size: 52, weight: .regular, design: .monospaced))
                .foregroundStyle(Color.cogxElectric)
            MonoLabel("Action → response → adaptation")
        }
        .padding(14)
        .frame(maxWidth: .infinity)
        .background(Color.cogxCard)
        .overlay(Rectangle().stroke(Color.cogxInk.opacity(0.22), lineWidth: 1))
    }
}