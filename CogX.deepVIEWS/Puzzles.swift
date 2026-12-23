import SwiftUI

struct PuzzlesView: View {
    @EnvironmentObject private var store: ProgressStore
    @State private var selectedCategory: PuzzleCategory?

    private var filteredPuzzles: [Puzzle] {
        if let selectedCategory {
            return ContentLibrary.puzzles.filter { $0.category == selectedCategory }
        }
        return ContentLibrary.puzzles
    }

    var body: some View {
        CogXBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 6) {
                        MonoLabel("Cognitive training lab")
                        Text("Puzzles")
                            .font(.cogxSerif(34, weight: .semibold))
                            .foregroundStyle(Color.cogxInk)
                    }

                    filterRail

                    ForEach(filteredPuzzles) { puzzle in
                        puzzleRow(puzzle)
                    }
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    MonoLabel("COGX / PUZZLES")
                }
            }
        }
    }

    private var filterRail: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                filterButton(title: "All", category: nil)
                ForEach(PuzzleCategory.allCases) { category in
                    filterButton(title: category.title, category: category)
                }
            }
        }
    }

    private func filterButton(title: String, category: PuzzleCategory?) -> some View {
        let selected = selectedCategory == category

        return TactileButton(action: {
            selectedCategory = category
        }) {
            Text(title.uppercased())
                .font(.cogxMono(10, weight: .medium))
                .tracking(0.8)
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
                .foregroundStyle(selected ? Color.cogxPaper : Color.cogxInk)
                .background(selected ? Color.cogxInk : Color.cogxCard)
                .overlay(
                    Rectangle()
                        .stroke(Color.cogxInk.opacity(0.25), lineWidth: 1)
                )
        }
    }

    private func puzzleRow(_ puzzle: Puzzle) -> some View {
        let attempts = store.progress.puzzleAttempts.filter {
            $0.puzzleID == puzzle.id
        }.count

        return NavigationLink {
            PuzzleDetailView(puzzle: puzzle)
        } label: {
            PaperCard {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Image(systemName: puzzle.category.symbol)
                            .foregroundStyle(Color.cogxElectric)
                        MonoLabel(puzzle.category.title)
                        Spacer()
                        MonoLabel(puzzle.difficulty.label)
                    }

                    Text(puzzle.title)
                        .font(.cogxSans(18, weight: .semibold))
                        .foregroundStyle(Color.cogxInk)

                    Text(puzzle.prompt)
                        .font(.cogxBody(13))
                        .foregroundStyle(Color.cogxMuted)
                        .lineLimit(2)

                    HStack {
                        Text("+\(puzzle.xp) XP")
                            .font(.cogxMono(11, weight: .medium))
                            .foregroundStyle(Color.cogxSignal)
                        Spacer()
                        Text("\(attempts) attempt\(attempts == 1 ? "" : "s")")
                            .font(.cogxMono(10, weight: .medium))
                            .foregroundStyle(Color.cogxMuted)
                    }
                }
            }
        }
        .buttonStyle(TactileButtonStyle())
    }
}