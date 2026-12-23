import SwiftUI

struct PuzzleDetailView: View {
    let puzzle: Puzzle

    @EnvironmentObject private var store: ProgressStore
    @State private var selectedIndex: Int?
    @State private var showHint = false
    @State private var submitted = false
    @State private var showExplanation = false

    var body: some View {
        CogXBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    promptCard
                    options
                    controls
                    explanationCard
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .navigationTitle("")
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            MonoLabel(puzzle.category.title)
            Text(puzzle.title)
                .font(.cogxSerif(32, weight: .semibold))
                .foregroundStyle(Color.cogxInk)
            HStack(spacing: 12) {
                MonoLabel(puzzle.difficulty.label)
                MonoLabel("+\(puzzle.xp) XP")
            }
        }
    }

    private var promptCard: some View {
        PaperCard {
            VStack(alignment: .leading, spacing: 12) {
                MonoLabel("Prompt")
                Text(puzzle.prompt)
                    .font(.cogxSans(17, weight: .medium))
                    .foregroundStyle(Color.cogxInk)
                    .fixedSize(horizontal: false, vertical: true)

                PuzzleVisualView(visual: puzzle.visual)
                    .frame(maxWidth: .infinity, minHeight: 60)
                    .padding(.vertical, 4)
            }
        }
    }

    private var options: some View {
        VStack(alignment: .leading, spacing: 10) {
            MonoLabel("Choose an answer")
            ForEach(0..<puzzle.options.count, id: \.self) { index in
                optionButton(index)
            }
        }
    }

    private func optionButton(_ index: Int) -> some View {
        let isSelected = selectedIndex == index
        let isCorrect = submitted && index == puzzle.correctIndex
        let isWrong = submitted && isSelected && index != puzzle.correctIndex

        let fill: Color
        if isCorrect {
            fill = Color.cogxAcid.opacity(0.32)
        } else if isWrong {
            fill = Color.cogxSignal.opacity(0.20)
        } else if isSelected {
            fill = Color.cogxElectric.opacity(0.16)
        } else {
            fill = Color.cogxCard
        }

        return TactileButton(action: {
            if !submitted {
                selectedIndex = index
            }
        }) {
            HStack(spacing: 10) {
                Text(letter(for: index))
                    .font(.cogxMono(12, weight: .semibold))
                    .foregroundStyle(Color.cogxMuted)
                Text(puzzle.options[index])
                    .font(.cogxBody(14))
                    .foregroundStyle(Color.cogxInk)
                    .multilineTextAlignment(.leading)
                Spacer()
                if isCorrect {
                    Image(systemName: "checkmark")
                } else if isWrong {
                    Image(systemName: "xmark")
                        .foregroundStyle(Color.cogxSignal)
                }
            }
            .padding(12)
            .background(fill)
            .overlay(
                Rectangle()
                    .stroke(Color.cogxInk.opacity(0.22), lineWidth: 1)
            )
        }
    }

    private var controls: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                TactileButton(action: {
                    showHint.toggle()
                }) {
                    Text(showHint ? "HIDE HINT" : "SHOW HINT")
                        .font(.cogxMono(11, weight: .semibold))
                        .foregroundStyle(Color.cogxElectric)
                        .padding(10)
                        .background(Color.cogxCard)
                        .overlay(
                            Rectangle()
                                .stroke(Color.cogxInk.opacity(0.22), lineWidth: 1)
                        )
                }

                Spacer()

                TactileButton(action: {
                    guard let selectedIndex, !submitted else { return }
                    submitted = true
                    showExplanation = true
                    store.recordPuzzleAttempt(
                        puzzle: puzzle,
                        selectedIndex: selectedIndex,
                        usedHint: showHint
                    )
                }) {
                    Text(submitted ? "SUBMITTED" : "SUBMIT")
                        .font(.cogxMono(11, weight: .semibold))
                        .foregroundStyle(Color.cogxPaper)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(selectedIndex == nil ? Color.cogxMuted : Color.cogxInk)
                }
                .opacity(selectedIndex == nil ? 0.5 : 1)
            }

            if showHint {
                Text(puzzle.hint)
                    .font(.cogxBody(13))
                    .foregroundStyle(Color.cogxMuted)
                    .padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.cogxCard)
                    .overlay(
                        Rectangle()
                            .stroke(Color.cogxInk.opacity(0.22), lineWidth: 1)
                    )
            }
        }
    }

    private var explanationCard: some View {
        Group {
            if showExplanation {
                PaperCard {
                    VStack(alignment: .leading, spacing: 10) {
                        MonoLabel("Reasoning")
                        Text(puzzle.explanation)
                            .font(.cogxBody(15))
                            .foregroundStyle(Color.cogxInk)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }

    private func letter(for index: Int) -> String {
        let letters = ["A", "B", "C", "D", "E"]
        guard index < letters.count else { return "?" }
        return letters[index]
    }
}