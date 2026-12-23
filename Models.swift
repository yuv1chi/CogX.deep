import Foundation

enum CognitiveSkill: String, Codable, CaseIterable, Identifiable {
    case logicalReasoning = "Logical reasoning"
    case problemSolving = "Problem solving"
    case memory = "Memory"
    case criticalThinking = "Critical thinking"
    case knowledge = "Knowledge"
    case socialIntelligence = "Social intelligence"
    case communication = "Communication"
    case strategicThinking = "Strategic thinking"

    var id: String { rawValue }
}

enum LearningCategory: String, Codable, CaseIterable, Identifiable {
    case logic
    case psychology
    case philosophy
    case cognitivePerformance
    case socialIntelligence
    case strategicThinking

    var id: String { rawValue }

    var title: String {
        switch self {
        case .logic: return "Logic & Reasoning"
        case .psychology: return "Psychology"
        case .philosophy: return "Philosophy"
        case .cognitivePerformance: return "Cognitive Performance"
        case .socialIntelligence: return "Social Intelligence"
        case .strategicThinking: return "Strategic Thinking"
        }
    }

    var subtitle: String {
        switch self {
        case .logic: return "Deduction, induction, probability, and fallacies."
        case .psychology: return "Biases, behaviour, persuasion, and decision-making."
        case .philosophy: return "Practical ideas from stoicism, ethics, and epistemology."
        case .cognitivePerformance: return "Memory, attention, mental models, and learning."
        case .socialIntelligence: return "Conversation, listening, articulation, and awareness."
        case .strategicThinking: return "Game theory, negotiation, risk, and second-order thinking."
        }
    }

    var symbol: String {
        switch self {
        case .logic: return "point.3.connected.trianglepath.dotted"
        case .psychology: return "brain.head.profile"
        case .philosophy: return "quote.bubble"
        case .cognitivePerformance: return "bolt.circle"
        case .socialIntelligence: return "person.2.wave.2"
        case .strategicThinking: return "chevron.forward.2"
        }
    }

    var skill: CognitiveSkill {
        switch self {
        case .logic: return .logicalReasoning
        case .psychology: return .criticalThinking
        case .philosophy: return .knowledge
        case .cognitivePerformance: return .memory
        case .socialIntelligence: return .socialIntelligence
        case .strategicThinking: return .strategicThinking
        }
    }
}

enum LessonVisual: String, Codable {
    case biasFunnel
    case decisionTree
    case stoicControl
    case memoryPalace
    case systemsLoop
}

enum LessonSectionKind: String, Codable {
    case introduction = "Introduction"
    case concept = "Concept"
    case example = "Example"
    case exercise = "Exercise"
    case takeaway = "Takeaway"
}

struct LessonSection: Codable, Hashable {
    let kind: LessonSectionKind
    let title: String
    let body: String
    let visual: LessonVisual?
}

struct LessonCheck: Codable, Hashable {
    let question: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
}

struct Lesson: Identifiable, Codable, Hashable {
    let id: String
    let category: LearningCategory
    let title: String
    let subtitle: String
    let estimatedMinutes: Int
    let xp: Int
    let sections: [LessonSection]
    let check: LessonCheck
    let takeaway: String
}

enum PuzzleCategory: String, Codable, CaseIterable, Identifiable {
    case logicalReasoning
    case patternRecognition
    case problemSolving
    case memory
    case observation
    case strategicThinking
    case socialIntelligence

    var id: String { rawValue }

    var title: String {
        switch self {
        case .logicalReasoning: return "Logical Reasoning"
        case .patternRecognition: return "Pattern Recognition"
        case .problemSolving: return "Problem Solving"
        case .memory: return "Memory"
        case .observation: return "Observation"
        case .strategicThinking: return "Strategic Thinking"
        case .socialIntelligence: return "Social Intelligence"
        }
    }

    var symbol: String {
        switch self {
        case .logicalReasoning: return "square.stack.3d.up"
        case .patternRecognition: return "waveform.path"
        case .problemSolving: return "wrench.and.screwdriver"
        case .memory: return "memorychip"
        case .observation: return "eye"
        case .strategicThinking: return "arrow.triangle.branch"
        case .socialIntelligence: return "bubble.left.and.bubble.right"
        }
    }

    var skill: CognitiveSkill {
        switch self {
        case .logicalReasoning: return .logicalReasoning
        case .patternRecognition: return .logicalReasoning
        case .problemSolving: return .problemSolving
        case .memory: return .memory
        case .observation: return .criticalThinking
        case .strategicThinking: return .strategicThinking
        case .socialIntelligence: return .socialIntelligence
        }
    }
}

enum PuzzleDifficulty: String, Codable, CaseIterable {
    case introductory
    case intermediate
    case advanced

    var label: String {
        rawValue.capitalized
    }
}

enum PuzzleVisual: String, Codable {
    case none
    case sequence
    case grid
    case tree
    case cards
    case scenario
}

struct Puzzle: Identifiable, Codable, Hashable {
    let id: String
    let category: PuzzleCategory
    let title: String
    let prompt: String
    let options: [String]
    let correctIndex: Int
    let hint: String
    let explanation: String
    let difficulty: PuzzleDifficulty
    let xp: Int
    let visual: PuzzleVisual
}

struct PuzzleAttempt: Identifiable, Codable, Hashable {
    let id: UUID
    let puzzleID: String
    let selectedIndex: Int
    let wasCorrect: Bool
    let usedHint: Bool
    let date: Date
}

enum SavedConceptKind: String, Codable {
    case idea
    case concept
    case model
    case reflection

    var label: String {
        rawValue.capitalized
    }
}

struct SavedConcept: Identifiable, Codable, Hashable {
    let id: UUID
    let title: String
    let body: String
    let source: String
    let kind: SavedConceptKind
    let date: Date
}

struct Achievement: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let symbol: String
}

struct DailyMission: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let symbol: String
    let xp: Int
}

struct UserProgress: Codable {
    var xp: Int = 0
    var streak: Int = 0
    var lastActivityDate: Date?
    var completedLessonIDs: Set<String> = []
    var puzzleAttempts: [PuzzleAttempt] = []
    var savedConcepts: [SavedConcept] = []
    var dailyMissionDate: Date?
    var completedDailyMissions: Set<String> = []
}