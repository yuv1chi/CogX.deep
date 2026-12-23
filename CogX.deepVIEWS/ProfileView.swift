import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var store: ProgressStore

    private var achievements: [Achievement] {
        [
            Achievement(
                id: "first_lesson",
                title: "First Lesson",
                detail: "Complete one lesson.",
                symbol: "book.closed"
            ),
            Achievement(
                id: "ten_attempts",
                title: "Ten Attempts",
                detail: "Record ten puzzle attempts.",
                symbol: "puzzlepiece.extension"
            ),
            Achievement(
                id: "streak_3",
                title: "Three-Day Streak",
                detail: "Practise three days in a row.",
                symbol: "flame"
            ),
            Achievement(
                id: "archive",
                title: "Archive Started",
                detail: "Save one concept.",
                symbol: "archivebox"
            )
        ]
    }

    var body: some View {
        CogXBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    stats
                    skills
                    achievementsSection
                    settingsLink
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    MonoLabel("COGX / PROFILE")
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            MonoLabel("Personal cognitive profile")
            Text("Profile")
                .font(.cogxSerif(34, weight: .semibold))
                .foregroundStyle(Color.cogxInk)
        }
    }

    private var stats: some View {
        VStack(alignment: .leading, spacing: 10) {
            MonoLabel("Practice record")
            HStack(spacing: 10) {
                StatTile(
                    label: "XP",
                    value: "\(store.progress.xp)",
                    detail: "total"
                )
                StatTile(
                    label: "Lessons",
                    value: "\(store.progress.completedLessonIDs.count)",
                    detail: "completed"
                )
            }
            HStack(spacing: 10) {
                StatTile(
                    label: "Attempts",
                    value: "\(store.progress.puzzleAttempts.count)",
                    detail: "puzzles"
                )
                StatTile(
                    label: "Streak",
                    value: "\(store.progress.streak)",
                    detail: "days"
                )
            }
        }
    }

    private var skills: some View {
        VStack(alignment: .leading, spacing: 12) {
            MonoLabel("Practice distribution")
            ForEach(CognitiveSkill.allCases) { skill in
                InstrumentMeter(
                    value: store.practiceScore(for: skill),
                    label: skill.rawValue
                )
            }
            Text("These meters reflect practice activity in CogX, not clinical cognitive ability.")
                .font(.cogxBody(11))
                .foregroundStyle(Color.cogxMuted)
        }
    }

    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            MonoLabel("Milestones")
            ForEach(achievements) { achievement in
                achievementRow(achievement)
            }
        }
    }

    private func achievementRow(_ achievement: Achievement) -> some View {
        let unlocked = isUnlocked(achievement)

        return HStack(spacing: 12) {
            Image(systemName: achievement.symbol)
                .foregroundStyle(unlocked ? Color.cogxSignal : Color.cogxMuted)
                .frame(width: 28)
            VStack(alignment: .leading, spacing: 2) {
                Text(achievement.title)
                    .font(.cogxSans(14, weight: .semibold))
                    .foregroundStyle(unlocked ? Color.cogxInk : Color.cogxMuted)
                Text(achievement.detail)
                    .font(.cogxBody(12))
                    .foregroundStyle(Color.cogxMuted)
            }
            Spacer()
            Image(systemName: unlocked ? "checkmark.seal.fill" : "lock")
                .foregroundStyle(unlocked ? Color.cogxAcid : Color.cogxMuted)
        }
        .padding(12)
        .background(Color.cogxCard)
        .overlay(
            Rectangle()
                .stroke(Color.cogxInk.opacity(0.22), lineWidth: 1)
        )
    }

    private func isUnlocked(_ achievement: Achievement) -> Bool {
        switch achievement.id {
        case "first_lesson":
            return !store.progress.completedLessonIDs.isEmpty
        case "ten_attempts":
            return store.progress.puzzleAttempts.count >= 10
        case "streak_3":
            return store.progress.streak >= 3
        case "archive":
            return !store.progress.savedConcepts.isEmpty
        default:
            return false
        }
    }

    private var settingsLink: some View {
        NavigationLink {
            SettingsView()
        } label: {
            PaperCard {
                HStack {
                    Image(systemName: "gearshape")
                        .foregroundStyle(Color.cogxElectric)
                    Text("Settings")
                        .font(.cogxSans(16, weight: .semibold))
                        .foregroundStyle(Color.cogxInk)
                    Spacer()
                    Image(systemName: "arrow.right")
                        .foregroundStyle(Color.cogxMuted)
                }
            }
        }
        .buttonStyle(TactileButtonStyle())
    }
}