import Foundation
import Combine

final class ProgressStore: ObservableObject {
    @Published private(set) var progress: UserProgress

    init() {
        self.progress = Self.load()
    }

    func save() {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let data = try encoder.encode(progress)
            try data.write(to: Self.storageURL(), options: .atomic)
        } catch {
            print("CogX persistence error: \(error)")
        }
    }

    func completeLesson(_ lesson: Lesson) {
        let isNew = !progress.completedLessonIDs.contains(lesson.id)
        if isNew {
            progress.completedLessonIDs.insert(lesson.id)
            progress.xp += lesson.xp
        }
        markActivity()
        save()
    }

    func recordPuzzleAttempt(puzzle: Puzzle, selectedIndex: Int, usedHint: Bool) {
        let wasCorrect = selectedIndex == puzzle.correctIndex
        let attempt = PuzzleAttempt(
            id: UUID(),
            puzzleID: puzzle.id,
            selectedIndex: selectedIndex,
            wasCorrect: wasCorrect,
            usedHint: usedHint,
            date: Date()
        )
        progress.puzzleAttempts.append(attempt)
        progress.xp += wasCorrect ? puzzle.xp : max(2, puzzle.xp / 4)
        markActivity()
        save()
    }

    func saveConcept(
        title: String,
        body: String,
        source: String,
        kind: SavedConceptKind
    ) {
        let concept = SavedConcept(
            id: UUID(),
            title: title,
            body: body,
            source: source,
            kind: kind,
            date: Date()
        )
        progress.savedConcepts.insert(concept, at: 0)
        progress.xp += 5
        markActivity()
        save()
    }

    func completeDailyMission(_ mission: DailyMission) {
        resetDailyIfNeeded()
        guard !progress.completedDailyMissions.contains(mission.id) else { return }
        progress.completedDailyMissions.insert(mission.id)
        progress.xp += mission.xp
        markActivity()
        save()
    }

    func isMissionCompleted(_ id: String) -> Bool {
        guard let date = progress.dailyMissionDate,
              Calendar.current.isDateInToday(date) else {
            return false
        }
        return progress.completedDailyMissions.contains(id)
    }

    func practiceScore(for skill: CognitiveSkill) -> Double {
        let lessonCount = ContentLibrary.lessons.filter {
            $0.category.skill == skill && progress.completedLessonIDs.contains($0.id)
        }.count

        let puzzleCount = progress.puzzleAttempts.filter { attempt in
            guard let puzzle = ContentLibrary.puzzle(withID: attempt.puzzleID) else {
                return false
            }
            return puzzle.category.skill == skill
        }.count

        return min(1.0, Double(lessonCount + puzzleCount) / 8.0)
    }

    func reset() {
        progress = UserProgress()
        save()
    }

    private func markActivity() {
        let calendar = Calendar.current
        if let last = progress.lastActivityDate {
            if calendar.isDateInToday(last) {
                return
            }
            if calendar.isDateInYesterday(last) {
                progress.streak += 1
            } else {
                progress.streak = 1
            }
        } else {
            progress.streak = 1
        }
        progress.lastActivityDate = Date()
    }

    private func resetDailyIfNeeded() {
        if let date = progress.dailyMissionDate,
           Calendar.current.isDateInToday(date) {
            return
        }
        progress.dailyMissionDate = Date()
        progress.completedDailyMissions = []
    }

    private static func storageURL() -> URL {
        let base = FileManager.default.urls(
            for: .applicationSupportDirectory,
            in: .userDomainMask
        ).first!

        let directory = base.appendingPathComponent("CogX", isDirectory: true)
        try? FileManager.default.createDirectory(
            at: directory,
            withIntermediateDirectories: true
        )
        return directory.appendingPathComponent("progress.json")
    }

    private static func load() -> UserProgress {
        let url = storageURL()
        guard let data = try? Data(contentsOf: url) else {
            return UserProgress()
        }

        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return (try? decoder.decode(UserProgress.self, from: data)) ?? UserProgress()
    }
}