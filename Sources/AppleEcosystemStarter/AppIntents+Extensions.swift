import AppIntents

struct QuickActionIntent: AppIntent {
    static var title: LocalizedStringResource = "Quick Action"
    static var description = IntentDescription("Perform a quick action")
    
    func perform() async throws -> some IntentResult {
        return .result()
    }
}

struct AppShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: QuickActionIntent(),
            phrases: ["Quick action in \(.applicationName)"],
            shortTitle: "Quick Action",
            systemImageName: "bolt.fill"
        )
    }
}
