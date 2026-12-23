import SwiftUI
import UIKit

enum CogXTab: String, CaseIterable, Identifiable {
    case home
    case learn
    case puzzles
    case profile
    case archive

    var id: String { rawValue }

    var title: String {
        switch self {
        case .home: return "Home"
        case .learn: return "Learn"
        case .puzzles: return "Puzzles"
        case .profile: return "Profile"
        case .archive: return "Archive"
        }
    }

    var symbol: String {
        switch self {
        case .home: return "square.grid.2x2"
        case .learn: return "book.closed"
        case .puzzles: return "puzzlepiece.extension"
        case .profile: return "person.crop.circle"
        case .archive: return "archivebox"
        }
    }
}

struct RootView: View {
    @State private var selectedTab: CogXTab = .home

    var body: some View {
        Group {
            switch selectedTab {
            case .home:
                NavigationStack { HomeView() }
            case .learn:
                NavigationStack { LearnView() }
            case .puzzles:
                NavigationStack { PuzzlesView() }
            case .profile:
                NavigationStack { ProfileView() }
            case .archive:
                NavigationStack { ArchiveView() }
            }
        }
        .safeAreaInset(edge: .bottom) {
            CogXTabBar(selected: $selectedTab)
        }
    }
}

struct CogXTabBar: View {
    @Binding var selected: CogXTab

    var body: some View {
        HStack(spacing: 0) {
            ForEach(CogXTab.allCases) { tab in
                Button {
                    UIImpactFeedbackGenerator(style: .light).impactOccurred()
                    withAnimation(.spring(response: 0.25, dampingFraction: 0.8)) {
                        selected = tab
                    }
                } label: {
                    VStack(spacing: 4) {
                        Image(systemName: tab.symbol)
                            .font(.system(size: 16, weight: .semibold))
                        Text(tab.title.uppercased())
                            .font(.cogxMono(9, weight: .medium))
                            .tracking(0.8)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10)
                    .foregroundStyle(selected == tab ? Color.cogxInk : Color.cogxMuted)
                }
                .buttonStyle(.plain)
            }
        }
        .background(Color.cogxCard)
        .overlay(
            Rectangle()
                .frame(height: 1)
                .foregroundStyle(Color.cogxInk.opacity(0.2)),
            alignment: .top
        )
    }
}