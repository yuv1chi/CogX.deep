import SwiftUI

struct LearnView: View {
    @EnvironmentObject private var store: ProgressStore

    var body: some View {
        CogXBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 6) {
                        MonoLabel("Knowledge library")
                        Text("Learn")
                            .font(.cogxSerif(34, weight: .semibold))
                            .foregroundStyle(Color.cogxInk)
                    }

                    ForEach(LearningCategory.allCases) { category in
                        categoryBlock(category)
                    }
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    MonoLabel("COGX / LEARN")
                }
            }
        }
    }

    private func categoryBlock(_ category: LearningCategory) -> some View {
        let lessons = ContentLibrary.lessons.filter { $0.category == category }

        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: category.symbol)
                    .foregroundStyle(Color.cogxElectric)
                Text(category.title)
                    .font(.cogxSerif(24, weight: .semibold))
                    .foregroundStyle(Color.cogxInk)
                Spacer()
                MonoLabel("\(lessons.count) lessons")
            }

            Text(category.subtitle)
                .font(.cogxBody(13))
                .foregroundStyle(Color.cogxMuted)

            ForEach(lessons) { lesson in
                NavigationLink {
                    LessonDetailView(lesson: lesson)
                } label: {
                    PaperCard {
                        HStack(alignment: .top, spacing: 12) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(lesson.title)
                                    .font(.cogxSans(16, weight: .semibold))
                                    .foregroundStyle(Color.cogxInk)
                                Text(lesson.subtitle)
                                    .font(.cogxBody(13))
                                    .foregroundStyle(Color.cogxMuted)
                            }
                            Spacer()
                            if store.progress.completedLessonIDs.contains(lesson.id) {
                                Image(systemName: "checkmark.seal.fill")
                                    .foregroundStyle(Color.cogxAcid)
                            }
                        }
                    }
                }
                .buttonStyle(TactileButtonStyle())
            }
        }
    }
}