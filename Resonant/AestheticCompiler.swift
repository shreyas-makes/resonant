import Foundation

enum AestheticCompiler {
    static func compile(name: String, references: [Reference]) -> CompiledAesthetic {
        let selected = references.filter(\.isIncluded)
        var principles = ["Let evidence and human judgement explain every aesthetic decision."]
        var tokens: [(String, String)] = []

        let typography = selected.filter { $0.contributions.contains(.typography) }
        if !typography.isEmpty {
            principles.append("Typography: use editorial hierarchy, informed by \(titles(typography)).")
            tokens.append(("type.scale", "12 / 16 / 24 / 40"))
        }
        let colour = selected.filter { $0.contributions.contains(.colour) }
        if !colour.isEmpty {
            principles.append("Colour: use a warm neutral field with one restrained signal, informed by \(titles(colour)).")
            tokens.append(("color.paper", "#E8DEBF"))
            tokens.append(("color.signal", "#8C1F14"))
        }
        let spacing = selected.filter { $0.contributions.contains(.spacing) }
        if !spacing.isEmpty {
            principles.append("Spacing: prefer generous margins and deliberate rhythm, informed by \(titles(spacing)).")
            tokens.append(("space.unit", "8pt"))
            tokens.append(("space.page", "24pt"))
        }

        return CompiledAesthetic(
            name: name,
            principles: principles,
            tokens: tokens,
            avoidances: ["Decorative gradients without evidence", "Crowded navigation", "Generic glass cards"],
            evidence: selected
        )
    }

    static func selfCheck() -> Bool {
        let output = compile(name: "Check", references: [.quietArchive[0]])
        return output.evidence.count == 1
            && output.tokens.contains { $0.0 == "type.scale" }
            && output.principles.contains { $0.contains("Index, 1972") }
    }

    private static func titles(_ references: [Reference]) -> String {
        references.map { "\($0.title) — \($0.annotation)" }.joined(separator: ", ")
    }
}
