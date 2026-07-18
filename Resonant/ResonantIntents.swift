import AppIntents

struct CompileAestheticIntent: AppIntent {
    static let title: LocalizedStringResource = "Compile Quiet Archive"
    static let description = IntentDescription("Compile the bundled Quiet Archive aesthetic into reusable guidance.")
    static let openAppWhenRun = false

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let result = AestheticCompiler.compile(name: "Quiet Archive", references: Reference.quietArchive)
        return .result(dialog: "Quiet Archive compiled locally: \(result.principles.count) principles, \(result.tokens.count) tokens, and \(result.evidence.count) evidence sources.")
    }
}

struct ResonantShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: CompileAestheticIntent(),
            phrases: ["Compile Quiet Archive in \(.applicationName)"],
            shortTitle: "Compile Quiet Archive",
            systemImageName: "waveform.path.ecg"
        )
    }
}
