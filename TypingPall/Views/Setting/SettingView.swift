import SwiftUI

struct SettingsView: View {
    @Environment(\.openWindow) private var openWindow
    let practiceWindows: PracticeWindows

    var body: some View {
        TabView {
            AppearanceSettingsView()
                .tabItem {
                    Label("Appearance", systemImage: "paintpalette")
                        .accessibilityIdentifier("settingsAppearanceTab")
                }

            Form {
                Button { open(.addScript) } label: { Label("Add Script", systemImage: "plus") }
                    .accessibilityIdentifier("settingsAddScript")
                Button { open(.importFile) } label: { Label("Import File", systemImage: "square.and.arrow.down") }
                    .accessibilityIdentifier("settingsImportFile")
                Button { open(.library) } label: { Label("Open Library", systemImage: "books.vertical") }
                    .accessibilityIdentifier("settingsOpenLibrary")
            }
            .padding()
            .tabItem {
                Label("Library", systemImage: "books.vertical")
                    .accessibilityIdentifier("settingsLibraryTab")
            }

            PrivacySettingsView()
                .tabItem {
                    Label("Privacy", systemImage: "hand.raised")
                        .accessibilityIdentifier("settingsPrivacyTab")
                }
        }
        .padding()
        .frame(width: 480, height: 400)
    }

    private func open(_ action: PracticeLibraryAction) {
        practiceWindows.open(action) { openWindow(id: PracticeWindows.sceneID) }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView(practiceWindows: PracticeWindows())
    }
}
