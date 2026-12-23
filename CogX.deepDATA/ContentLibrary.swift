import Foundation

enum ContentLibrary {
    static let lessons: [Lesson] = [
        Lesson(
            id: "logic-bayes",
            category: .logic,
            title: "Bayes in One Page",
            subtitle: "Update beliefs with base rates, not just headlines.",
            estimatedMinutes: 4,
            xp: 30,
            sections: [
                LessonSection(
                    kind: .introduction,
                    title: "Start with a question",
                    body: "A test is described as 99% accurate. Does a positive result mean you are 99% likely to have the condition? Usually not. The missing ingredient is the base rate.",
                    visual: nil
                ),
                LessonSection(
                    kind: .concept,
                    title: "Prior, evidence, posterior",
                    body: "Bayes' rule combines the prior probability with the likelihood of the evidence. When a condition is rare, false positives can dominate even a very accurate test.",
                    visual: .biasFunnel
                ),
                LessonSection(
                    kind: .example,
                    title: "A rare condition",
                    body: "Suppose 1 in 1,000 people have a condition. A test is 99% sensitive and has a 5% false-positive rate. In 1,000 people, expect about 1 true positive and about 50 false positives.",
                    visual: nil
                ),
                LessonSection(
                    kind: .exercise,
                    title: "Ask the denominator",
                    body: "Before accepting a dramatic claim, ask: how common is the thing, and how many false alarms would this evidence produce?",
                    visual: nil
                ),
                LessonSection(
                    kind: .takeaway,
                    title: "Practical rule",
                    body: "Strong evidence does not automatically mean a high probability. Base rates are part of the evidence.",
                    visual: nil
                )
            ],
            check: LessonCheck(
                question: "A condition affects 1 in 1,000 people. A test is 99% sensitive and has a 5% false-positive rate. A positive result is most likely to be...",
                options: ["A true positive", "A false positive", "Impossible to estimate"],
                correctIndex: 1,
                explanation: "With 1,000 people, about 1 true positive and about 50 false positives are expected. The positive result is therefore more likely to be a false positive."
            ),
            takeaway: "When a condition is rare, a positive test can still be more likely to be a false positive than a true positive."
        ),
        Lesson(
            id: "psychology-anchoring",
            category: .psychology,
            title: "The Anchoring Effect",
            subtitle: "Why the first number in the room shapes the decision.",
            estimatedMinutes: 4,
            xp: 30,
            sections: [
                LessonSection(
                    kind: .introduction,
                    title: "The first number sticks",
                    body: "An anchor is an initial value that pulls later estimates toward itself, even when the anchor is arbitrary or irrelevant.",
                    visual: nil
                ),
                LessonSection(
                    kind: .concept,
                    title: "Adjustment is often insufficient",
                    body: "People often start from the anchor and adjust toward a plausible answer. The adjustment usually stops too early, leaving the final estimate biased toward the anchor.",
                    visual: .biasFunnel
                ),
                LessonSection(
                    kind: .example,
                    title: "Negotiation",
                    body: "A first offer can shape the range of what feels reasonable. That does not make the first offer correct; it makes it influential.",
                    visual: nil
                ),
                LessonSection(
                    kind: .exercise,
                    title: "Separate the anchor from the evidence",
                    body: "Before reacting to a number, ask: if this number had not been mentioned first, what range would I independently consider reasonable?",
                    visual: nil
                ),
                LessonSection(
                    kind: .takeaway,
                    title: "Practical rule",
                    body: "Notice the anchor, then deliberately build an independent estimate before negotiating or deciding.",
                    visual: nil
                )
            ],
            check: LessonCheck(
                question: "Which response best reduces anchoring bias?",
                options: [
                    "Accept the first number because it is concrete",
                    "Make an independent estimate before considering the anchor",
                    "Split the difference between the anchor and your estimate"
                ],
                correctIndex: 1,
                explanation: "An independent estimate creates a reference point that is less contaminated by the anchor. Splitting the difference still lets the anchor pull the decision."
            ),
            takeaway: "Anchors are influential, not authoritative. Build your estimate independently before you engage with the first number."
        ),
        Lesson(
            id: "philosophy-stoic-control",
            category: .philosophy,
            title: "Stoic Control",
            subtitle: "Separate what you control from what you do not.",
            estimatedMinutes: 5,
            xp: 35,
            sections: [
                LessonSection(
                    kind: .introduction,
                    title: "The control filter",
                    body: "Stoic practice begins with a simple distinction: some things depend on us, and some do not. The discipline is to act well on the first and stop demanding control over the second.",
                    visual: nil
                ),
                LessonSection(
                    kind: .concept,
                    title: "Judgement sits in the middle",
                    body: "Events are not fully in our control. Our judgements, intentions, and next actions are more available to us. The practical question is: what is the next useful move?",
                    visual: .stoicControl
                ),
                LessonSection(
                    kind: .example,
                    title: "A difficult meeting",
                    body: "You cannot control whether someone is defensive. You can control preparation, tone, questions, and whether you escalate.",
                    visual: nil
                ),
                LessonSection(
                    kind: .exercise,
                    title: "Two columns",
                    body: "Write the situation. Put what you control on the left and what you do not on the right. Choose one action from the left column.",
                    visual: nil
                ),
                LessonSection(
                    kind: .takeaway,
                    title: "Practical rule",
                    body: "Do not confuse acceptance of outcomes with passivity. Stoic control is about directing effort toward the part that is actually yours.",
                    visual: nil
                )
            ],
            check: LessonCheck(
                question: "Which item belongs in the 'in your control' column?",
                options: [
                    "Whether the other person agrees with you",
                    "The quality of the question you ask next",
                    "The traffic on the way to the meeting"
                ],
                correctIndex: 1,
                explanation: "You can choose your next question. You cannot directly choose another person's agreement or the traffic."
            ),
            takeaway: "Direct effort toward judgement, preparation, and the next action; hold outcomes more lightly."
        ),
        Lesson(
            id: "performance-memory-palace",
            category: .cognitivePerformance,
            title: "The Method of Loci",
            subtitle: "Use space as a memory structure.",
            estimatedMinutes: 4,
            xp: 30,
            sections: [
                LessonSection(
                    kind: .introduction,
                    title: "Memory likes location",
                    body: "The method of loci attaches information to a familiar route or place. Spatial structure gives otherwise arbitrary items a stable sequence.",
                    visual: nil
                ),
                LessonSection(
                    kind: .concept,
                    title: "Place, image, action",
                    body: "Choose a familiar route. Place one item at each stop. Make the image vivid, unusual, and interacting with the location.",
                    visual: .memoryPalace
                ),
                LessonSection(
                    kind: .example,
                    title: "A short list",
                    body: "For a shopping list, place milk on the doorstep, bread on the sofa, and coffee on the kitchen table. Make each image specific.",
                    visual: nil
                ),
                LessonSection(
                    kind: .exercise,
                    title: "Walk the route",
                    body: "Recall the list by walking the route in order. If an item is missing, revisit the location and reconstruct the image.",
                    visual: nil
                ),
                LessonSection(
                    kind: .takeaway,
                    title: "Practical rule",
                    body: "Memory improves when information has structure. Space is one of the oldest and most reliable structures.",
                    visual: nil
                )
            ],
            check: LessonCheck(
                question: "What makes a method-of-loci image easier to recall?",
                options: [
                    "It is abstract and minimal",
                    "It is vivid and interacts with the location",
                    "It repeats the same image at every stop"
                ],
                correctIndex: 1,
                explanation: "Distinctive, interactive images are easier to retrieve. Repeating the same image creates interference."
            ),
            takeaway: "Attach information to a familiar spatial route and make each image distinctive."
        ),
        Lesson(
            id: "social-questions",
            category: .socialIntelligence,
            title: "Questions Beat Statements",
            subtitle: "Better conversations start with better questions.",
            estimatedMinutes: 4,
            xp: 30,
            sections: [
                LessonSection(
                    kind: .introduction,
                    title: "The conversation trap",
                    body: "When a conversation stalls, the instinct is often to add more statements. A better move is often a specific, open question.",
                    visual: nil
                ),
                LessonSection(
                    kind: .concept,
                    title: "Open, specific, and easy to answer",
                    body: "Good questions are open enough to invite thought but specific enough to answer. They signal attention rather than interrogation.",
                    visual: nil
                ),
                LessonSection(
                    kind: .example,
                    title: "Replace a statement",
                    body: "Instead of saying 'You seem quiet', ask: 'What has been taking most of your attention this week?'",
                    visual: nil
                ),
                LessonSection(
                    kind: .exercise,
                    title: "One better question",
                    body: "In your next conversation, replace one opinion with a question that invites the other person to explain a specific experience.",
                    visual: nil
                ),
                LessonSection(
                    kind: .takeaway,
                    title: "Practical rule",
                    body: "Questions create room. Statements fill it. Use questions when you want to understand rather than perform.",
                    visual: nil
                )
            ],
            check: LessonCheck(
                question: "Which is the best first move when a colleague is unusually quiet?",
                options: [
                    "Tell them they seem upset",
                    "Ask a specific open question privately",
                    "Ignore it completely"
                ],
                correctIndex: 1,
                explanation: "A specific open question is low-pressure and gives the person room to explain. Assuming emotion can be inaccurate and intrusive."
            ),
            takeaway: "Use specific open questions to create room for understanding without assuming what someone is feeling."
        ),
        Lesson(
            id: "strategy-second-order",
            category: .strategicThinking,
            title: "Second-Order Thinking",
            subtitle: "Ask what happens after the obvious thing happens.",
            estimatedMinutes: 4,
            xp: 35,
            sections: [
                LessonSection(
                    kind: .introduction,
                    title: "First order is not enough",
                    body: "First-order thinking asks what happens next. Second-order thinking asks what happens after that, and what other people will do in response.",
                    visual: nil
                ),
                LessonSection(
                    kind: .concept,
                    title: "Consequences have consequences",
                    body: "Actions change incentives. People adapt. A solution that looks good immediately can create a worse problem later.",
                    visual: .decisionTree
                ),
                LessonSection(
                    kind: .example,
                    title: "A discount",
                    body: "First order: a discount increases sales. Second order: customers learn to wait for discounts, and margins shrink.",
                    visual: nil
                ),
                LessonSection(
                    kind: .exercise,
                    title: "Ask three questions",
                    body: "What happens next? What happens after that? How will other people respond?",
                    visual: nil
                ),
                LessonSection(
                    kind: .takeaway,
                    title: "Practical rule",
                    body: "Before committing, trace at least two steps forward and one step sideways into other people's incentives.",
                    visual: nil
                )
            ],
            check: LessonCheck(
                question: "Which question is second-order thinking?",
                options: [
                    "Will this increase sales tomorrow?",
                    "How will customers and competitors adapt after this change?",
                    "Is this the cheapest option right now?"
                ],
                correctIndex: 1,
                explanation: "Second-order thinking considers downstream effects and how other agents respond."
            ),
            takeaway: "Trace consequences beyond the first step and include other people's incentives."
        )
    ]

    static let puzzles: [Puzzle] = [
        Puzzle(
            id: "logic-liars",
            category: .logicalReasoning,
            title: "Truth-teller / liar",
            prompt: "A says: 'B is lying.' B says: 'C is lying.' C says: 'A and B are both lying.' Exactly one person tells the truth. Who is it?",
            options: ["A", "B", "C", "No solution"],
            correctIndex: 1,
            hint: "Test each possible truth-teller and check whether the statements remain consistent.",
            explanation: "If B tells the truth, A is lying and C is lying. A's claim that B is lying is false, which fits. C's claim that A and B are both lying is false because B is truthful. Exactly one truth-teller: B.",
            difficulty: .intermediate,
            xp: 40,
            visual: .tree
        ),
        Puzzle(
            id: "pattern-sequence",
            category: .patternRecognition,
            title: "Sequence completion",
            prompt: "What comes next? 2, 6, 12, 20, 30, ?",
            options: ["36", "40", "42", "44"],
            correctIndex: 2,
            hint: "Look at the differences between consecutive terms.",
            explanation: "The differences are 4, 6, 8, 10. The next difference is 12, so 30 + 12 = 42.",
            difficulty: .introductory,
            xp: 25,
            visual: .sequence
        ),
        Puzzle(
            id: "problem-bat-ball",
            category: .problemSolving,
            title: "Bat and ball",
            prompt: "A bat and a ball cost $1.10 together. The bat costs $1.00 more than the ball. How much does the ball cost?",
            options: ["$0.05", "$0.10", "$0.15", "$1.00"],
            correctIndex: 0,
            hint: "Write the equation instead of trusting the first intuitive answer.",
            explanation: "Let the ball cost x. The bat costs x + 1.00. Together: 2x + 1.00 = 1.10, so x = 0.05.",
            difficulty: .introductory,
            xp: 25,
            visual: .none
        ),
        Puzzle(
            id: "strategy-prisoner",
            category: .strategicThinking,
            title: "One-shot prisoner's dilemma",
            prompt: "In a one-shot prisoner's dilemma with no communication and no future rounds, which action is strictly dominant?",
            options: ["Cooperate", "Defect", "Randomise", "There is no dominant action"],
            correctIndex: 1,
            hint: "Compare your outcome from defecting versus cooperating for each possible choice by the other player.",
            explanation: "Defecting gives a better outcome regardless of what the other player does in the standard one-shot setup. That makes it the dominant action.",
            difficulty: .intermediate,
            xp: 40,
            visual: .scenario
        ),
        Puzzle(
            id: "social-colleague",
            category: .socialIntelligence,
            title: "The quiet colleague",
            prompt: "A colleague says 'I'm fine' but is unusually quiet in a meeting. What is the best first move?",
            options: [
                "Announce that they seem upset",
                "Ask a specific open question privately",
                "Assume they are angry and avoid them"
            ],
            correctIndex: 1,
            hint: "Choose the option that gathers information without making an accusation.",
            explanation: "A private, specific open question is low-pressure and gives the person room to explain. Assuming emotion from a single cue is unreliable.",
            difficulty: .introductory,
            xp: 25,
            visual: .scenario
        ),
        Puzzle(
            id: "memory-sequence",
            category: .memory,
            title: "Sequence recall",
            prompt: "Remember this sequence: 7 - 3 - 9 - 1. Which option matches it?",
            options: ["7 - 3 - 1 - 9", "7 - 3 - 9 - 1", "3 - 7 - 9 - 1", "7 - 9 - 3 - 1"],
            correctIndex: 1,
            hint: "Chunk the sequence into two pairs.",
            explanation: "The exact sequence is 7 - 3 - 9 - 1. Chunking it as 73 and 91 can make it easier to hold in working memory.",
            difficulty: .introductory,
            xp: 20,
            visual: .cards
        ),
        Puzzle(
            id: "observation-shop",
            category: .observation,
            title: "Inconsistent scene",
            prompt: "A shop sign says OPEN, the lights are on, the door is locked, and a customer is waiting outside. Which detail is most inconsistent?",
            options: [
                "The lights are on",
                "The OPEN sign with a locked door and a waiting customer",
                "The customer is outside"
            ],
            correctIndex: 1,
            hint: "Look for a combination that creates a contradiction with normal expectations.",
            explanation: "An OPEN sign plus a locked door plus a waiting customer suggests the sign and the actual availability disagree. The other details are not contradictory on their own.",
            difficulty: .introductory,
            xp: 20,
            visual: .grid
        )
    ]

    static let dailyMissions: [DailyMission] = [
        DailyMission(
            id: "mission-reasoning",
            title: "Solve one reasoning challenge",
            detail: "Complete any logical reasoning puzzle.",
            symbol: "square.stack.3d.up",
            xp: 10
        ),
        DailyMission(
            id: "mission-psychology",
            title: "Learn one psychological concept",
            detail: "Read a psychology lesson and save a takeaway.",
            symbol: "brain.head.profile",
            xp: 10
        ),
        DailyMission(
            id: "mission-philosophy",
            title: "Read one philosophical idea",
            detail: "Open a philosophy lesson and note one application.",
            symbol: "quote.bubble",
            xp: 10
        ),
        DailyMission(
            id: "mission-observation",
            title: "Complete one observation exercise",
            detail: "Solve an observation puzzle.",
            symbol: "eye",
            xp: 10
        )
    ]

    static func lesson(withID id: String) -> Lesson? {
        lessons.first { $0.id == id }
    }

    static func puzzle(withID id: String) -> Puzzle? {
        puzzles.first { $0.id == id }
    }
}