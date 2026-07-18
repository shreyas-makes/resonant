import Foundation

enum AestheticCompiler {
    static func compile(name: String, references: [Reference]) -> CompiledAesthetic {
        let selected = references.filter(\.isIncluded)
        let roles = Set(selected.map(\.contribution))
        var principles = ["Let evidence and human judgement explain every aesthetic decision."]
        var tokens: [(String, String)] = []

        principles += selected.map { reference in
            let observation = reference.machineDescription.map { " Visible evidence: \($0)" } ?? ""
            return "\(reference.contribution.rawValue): \(reference.annotation)\(observation)"
        }

        if roles.contains(.typography) {
            tokens.append(("type.scale", "12 / 16 / 24 / 40"))
        }
        if roles.contains(.colour) {
            tokens.append(("color.paper", "#E8DEBF"))
            tokens.append(("color.signal", "#8C1F14"))
        }
        if roles.contains(.spacing) {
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
        var reference = Reference.quietArchive[0]
        reference.annotation = "Keep the restrained hierarchy."
        let observation = "A large serif heading sits above compact labels."
        reference.machineDescription = observation
        let output = compile(name: "Check", references: [reference])
        return output.evidence.count == 1
            && output.principles.contains { $0.contains(reference.annotation) && $0.contains(observation) }
            && output.tokens.contains { $0.0 == "type.scale" }
    }
}
