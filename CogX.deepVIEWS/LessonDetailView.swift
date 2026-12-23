import SwiftUI

struct LessonDetailView: View {
    let lesson: Lesson

    @EnvironmentObject private var store: ProgressStore
    @State private var selectedAnswer: Int?
    @State private var showCheckExplanation = false
    @State private var savedTakeaway = false

    private var isCompleted: Bool {
        store.progress.completedLessonIDs.contains(lesson.id)
    }

    var body: some View {
        CogXBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header

                    ForEach(Array(lesson.sections.enumerated()), id: \.offset) { item in
                        sectionView(item.element)
                    }

                    checkSection
                    takeawaySection
                    completeButton
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .navigationTitle("")
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            MonoLabel(lesson.category.title)
            Text(lesson.title)
                .font(.cogxSerif(34, weight: .semibold))
                .foregroundStyle(Color.cogxInk)
            Text(lesson.subtitle)
                .font(.cogxBody(15))
                .foregroundStyle(Color.cogxMuted)
            HStack(spacing: 12) {
                MonoLabel("\(lesson.estimatedMinutes) min")
                MonoLabel("+\(lesson.xp) XP")
            }
        }
    }

    private func sectionView(_ section: LessonSection) -> some View {
        PaperCard {
            VStack(alignment: .leading, spacing: 10) {
                MonoLabel(section.kind.rawValue)
                Text(section.title)
                    .font(.cogxSans(18, weight: .semibold))
                    .foregroundStyle(Color.cogxInk)
                Text(section.body)
                    .font(.cogxBody(15))
                    .foregroundStyle(Color.cogxInk)
                    .fixedSize(horizontal: false, vertical: true)

                if let visual = section.visual {
                    LessonVisualView(visual: visual)
                }
            }
        }
    }

    private var checkSection: some View {
        PaperCard {
            VStack(alignment: .leading, spacing: 12) {
                MonoLabel("Knowledge check")
                Text(lesson.check.question)
                    .font(.cogxSans(16, weight: .semibold))
                    .foregroundStyle(Color.cogxInk)

                ForEach(Array(lesson.check.options.enumerated()), id: \.offset) { item in
                    checkOption(index: item.offset, option: item.element)
                }

                if showCheckExplanation {
                    Divider().overlay(Color.cogxRule)
                    Text(lesson.check.explanation)
                        .font(.cogxBody(14))
                        .foregroundStyle(Color.cogxMuted)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }

    private func checkOption(index: Int, option: String) -> some View {
        let selected = selectedAnswer == index
        let isCorrect = selectedAnswer != nil && index == lesson.check.correctIndex
        let isWrong = selected && selectedAnswer != lesson.check.correctIndex

        let fill: Color
        if isCorrect {
            fill = Color.cogxAcid.opacity(0.32)
        } else if isWrong {
            fill = Color.cogxSignal.opacity(0.20)
        } else if selected {
            fill = Color.cogxElectric.opacity(0.16)
        } else {
            fill = Color.cogxCard
        }

        return TactileButton(action: {
            selectedAnswer = index
            showCheckExplanation = true
        }) {
            HStack {
                Text(option)
                    .font(.cogxBody(14))
                    .foregroundStyle(Color.cogxInk)
                    .multilineTextAlignment(.leading)
                Spacer()
                if isCorrect {
                    Image(systemName: "checkmark")
                        .foregroundStyle(Color.cogxInk)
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

    private var takeawaySection: some View {
        PaperCard {
            VStack(alignment: .leading, spacing: 10) {
                MonoLabel("Key takeaway")
                Text(lesson.takeaway)
                    .font(.cogxSerif(20, weight: .medium))
                    .foregroundStyle(Color.cogxInk)
                    .fixedSize(horizontal: false, vertical: true)

                TactileButton(action: {
                    store.saveConcept(
                        title: lesson.title,
                        body: lesson.takeaway,
                        source: "Lesson",
                        kind: .concept
                    )
                    savedTakeaway = true
                }) {
                    Text(savedTakeaway ? "SAVED TO ARCHIVE" : "SAVE TAKEAWAY")
                        .font(.cogxMono(11, weight: .semibold))
                        .foregroundStyle(savedTakeaway ? Color.cogxMuted : Color.cogxElectric)
                }
            }
        }
    }

    private var completeButton: some View {
        TactileButton(action: {
            store.completeLesson(lesson)
        }) {
            HStack {
                Text(isCompleted ? "LESSON COMPLETED" : "COMPLETE LESSON +\(lesson.xp) XP")
                    .font(.cogxMono(12, weight: .semibold))
                    .foregroundStyle(isCompleted ? Color.cogxMuted : Color.cogxPaper)
                Spacer()
                Image(systemName: isCompleted ? "checkmark.seal.fill" : "arrow.right")
                    .foregroundStyle(isCompleted ? Color.cogxAcid : Color.cogxPaper)
            }
            .padding(14)
            .background(isCompleted ? Color.cogxCard : Color.cogxInk)
            .overlay(
                Rectangle()
                    .stroke(Color.cogxInk.opacity(0.25), lineWidth: 1)
            )
        }
    }
}