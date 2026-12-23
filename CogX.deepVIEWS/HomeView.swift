import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var store: ProgressStore

    private var nextLesson: Lesson {
        ContentLibrary.lessons.first {
            !store.progress.completedLessonIDs.contains($0.id)
        } ?? ContentLibrary.lessons[0]
    }

    private var dailyPuzzle: Puzzle {
        ContentLibrary.puzzles[0]
    }

    var body: some View {
        CogXBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    dailyBriefing
                    statsGrid
                    continueCard
                    dailyMissions
                    developmentSection
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    MonoLabel("COGX / DAILY INSTRUMENT")
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            MonoLabel("Upgrade the way you think")
            Text("Today's instrument")
                .font(.cogxSerif(34, weight: .semibold))
                .foregroundStyle(Color.cogxInk)
        }
    }

    private var dailyBriefing: some View {
        PaperCard {
            VStack(alignment: .leading, spacing: 12) {
                MonoLabel("Daily briefing")
                Text("A useful question")
                    .font(.cogxSans(18, weight: .semibold))
                    .foregroundStyle(Color.cogxInk)
                Text("What would change if you assumed you were missing one relevant fact?")
                    .font(.cogxBody(15))
                    .foregroundStyle(Color.cogxInk)
                    .fixedSize(horizontal: false, vertical: true)

                Divider().overlay(Color.cogxRule)

                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        MonoLabel("Recommended lesson")
                        Text(nextLesson.title)
                            .font(.cogxSans(15, weight: .semibold))
                            .foregroundStyle(Color.cogxInk)
                    }
                    Spacer()
                    NavigationLink {
                        LessonDetailView(lesson: nextLesson)
                    } label: {
                        Text("OPEN →")
                            .font(.cogxMono(11, weight: .semibold))
                            .foregroundStyle(Color.cogxElectric)
                    }
                    .buttonStyle(TactileButtonStyle())
                }

                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        MonoLabel("Daily challenge")
                        Text(dailyPuzzle.title)
                            .font(.cogxSans(15, weight: .semibold))
                            .foregroundStyle(Color.cogxInk)
                    }
                    Spacer()
                    NavigationLink {
                        PuzzleDetailView(puzzle: dailyPuzzle)
                    } label: {
                        Text("SOLVE →")
                            .font(.cogxMono(11, weight: .semibold))
                            .foregroundStyle(Color.cogxSignal)
                    }
                    .buttonStyle(TactileButtonStyle())
                }
            }
        }
    }

    private var statsGrid: some View {
        HStack(spacing: 10) {
            StatTile(
                label: "Streak",
                value: "\(store.progress.streak)",
                detail: "days active"
            )
            StatTile(
                label: "XP",
                value: "\(store.progress.xp)",
                detail: "practice points"
            )
        }
    }

    private var continueCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            MonoLabel("Continue")
            NavigationLink {
                LessonDetailView(lesson: nextLesson)
            } label: {
                PaperCard {
                    HStack(alignment: .center, spacing: 12) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(nextLesson.title)
                                .font(.cogxSans(16, weight: .semibold))
                                .foregroundStyle(Color.cogxInk)
                            Text(nextLesson.subtitle)
                                .font(.cogxBody(13))
                                .foregroundStyle(Color.cogxMuted)
                                .lineLimit(2)
                        }
                        Spacer()
                        Image(systemName: "arrow.right")
                            .foregroundStyle(Color.cogxElectric)
                    }
                }
            }
            .buttonStyle(TactileButtonStyle())
        }
    }

    private var dailyMissions: some View {
        VStack(alignment: .leading, spacing: 10) {
            MonoLabel("Daily missions")
            ForEach(ContentLibrary.dailyMissions) { mission in
                missionRow(mission)
            }
        }
    }

    private func missionRow(_ mission: DailyMission) -> some View {
        let completed = store.isMissionCompleted(mission.id)

        return TactileButton(action: {
            store.completeDailyMission(mission)
        }) {
            HStack(spacing: 12) {
                Image(systemName: completed ? "checkmark.square.fill" : "square")
                    .foregroundStyle(completed ? Color.cogxAcid : Color.cogxMuted)
                VStack(alignment: .leading, spacing: 2) {
                    Text(mission.title)
                        .font(.cogxSans(14, weight: .semibold))
                        .foregroundStyle(Color.cogxInk)
                    Text(mission.detail)
                        .font(.cogxBody(12))
                        .foregroundStyle(Color.cogxMuted)
                }
                Spacer()
                Text("+\(mission.xp)")
                    .font(.cogxMono(11, weight: .medium))
                    .foregroundStyle(Color.cogxMuted)
            }
            .padding(12)
            .background(Color.cogxCard)
            .overlay(
                RoundedRectangle(cornerRadius: 2)
                    .stroke(Color.cogxInk.opacity(0.22), lineWidth: 1)
            )
        }
    }

    private var developmentSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            MonoLabel("Practice development")
            ForEach(CognitiveSkill.allCases.prefix(4)) { skill in
                InstrumentMeter(
                    value: store.practiceScore(for: skill),
                    label: skill.rawValue
                )
            }
        }
    }
}