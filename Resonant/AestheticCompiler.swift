import Foundation

enum AestheticCompiler {
    static func compile(name: String, references: [Reference]) -> CompiledAesthetic {
        let selected = references.filter(\.isIncluded)
        let roles = Set(selected.map(\.contribution))
        var principles = ["Let evidence and human judgement explain every aesthetic decision."]
        var tokens: [(String, String)] = []

        if roles.contains(.typography) {
            principles.append("Use editorial hierarchy: one expressive title, quiet supporting text.")
            tokens.append(("type.scale", "12 / 16 / 24 / 40"))
        }
        if roles.contains(.colour) {
            principles.append("Use a warm neutral field with one restrained signal colour.")
            tokens.append(("color.paper", "#E8DEBF"))
            tokens.append(("color.signal", "#8C1F14"))
        }
        if roles.contains(.spacing) {
            principles.append("Prefer generous outer margins and deliberate vertical rhythm.")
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
        return output.evidence.count == 1 && output.tokens.contains { $0.0 == "type.scale" }
    }
}
