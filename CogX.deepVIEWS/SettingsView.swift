import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var store: ProgressStore
    @State private var confirmReset = false

    var body: some View {
        CogXBackground {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 6) {
                        MonoLabel("Local instrument settings")
                        Text("Settings")
                            .font(.cogxSerif(34, weight: .semibold))
                            .foregroundStyle(Color.cogxInk)
                    }

                    PaperCard {
                        VStack(alignment: .leading, spacing: 8) {
                            MonoLabel("Persistence")
                            Text("Progress is stored locally on this device as JSON. No account or API key is required.")
                                .font(.cogxBody(14))
                                .foregroundStyle(Color.cogxMuted)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }

                    TactileButton(action: {
                        confirmReset = true
                    }) {
                        HStack {
                            Image(systemName: "trash")
                            Text("RESET LOCAL PROGRESS")
                                .font(.cogxMono(12, weight: .semibold))
                            Spacer()
                        }
                        .foregroundStyle(Color.cogxSignal)
                        .padding(14)
                        .background(Color.cogxCard)
                        .overlay(
                            Rectangle()
                                .stroke(Color.cogxSignal.opacity(0.5), lineWidth: 1)
                        )
                    }
                }
                .padding(20)
                .padding(.bottom, 24)
            }
            .navigationTitle("")
            .alert("Reset progress?", isPresented: $confirmReset) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) {
                    store.reset()
                }
            } message: {
                Text("This clears local progress on this device.")
            }
        }
    }
}