import SwiftUI

struct ArchiveView: View {
    @EnvironmentObject private var store: ProgressStore

    var body: some View {
        CogXBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 6) {
                        MonoLabel("Personal intellectual archive")
                        Text("Archive")
                            .font(.cogxSerif(34, weight: .semibold))
                            .foregroundStyle(Color.cogxInk)
                    }

                    if store.progress.savedConcepts.isEmpty {
                        PaperCard {
                            VStack(alignment: .leading, spacing: 8) {
                                MonoLabel("Empty")
                                Text("Save a lesson takeaway and it will appear here.")
                                    .font(.cogxBody(14))
                                    .foregroundStyle(Color.cogxMuted)
                            }
                        }
                    } else {
                        ForEach(store.progress.savedConcepts) { concept in
                            conceptRow(concept)
                        }
                    }
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    MonoLabel("COGX / ARCHIVE")
                }
            }
        }
    }

    private func conceptRow(_ concept: SavedConcept) -> some View {
        PaperCard {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    MonoLabel(concept.kind.label)
                    Spacer()
                    MonoLabel(concept.date.formatted(date: .abbreviated, time: .omitted))
                }
                Text(concept.title)
                    .font(.cogxSans(16, weight: .semibold))
                    .foregroundStyle(Color.cogxInk)
                Text(concept.body)
                    .font(.cogxBody(14))
                    .foregroundStyle(Color.cogxInk)
                    .fixedSize(horizontal: false, vertical: true)
                Text(concept.source)
                    .font(.cogxMono(10, weight: .medium))
                    .foregroundStyle(Color.cogxMuted)
            }
        }
    }
}