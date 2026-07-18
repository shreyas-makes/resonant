import SwiftUI

enum Contribution: String, CaseIterable, Identifiable {
    case typography = "Typography"
    case colour = "Colour"
    case spacing = "Spacing"

    var id: Self { self }
    var icon: String {
        switch self {
        case .typography: "textformat"
        case .colour: "paintpalette"
        case .spacing: "rectangle.split.3x1"
        }
    }
}

struct Reference: Identifiable {
    let id: Int
    let title: String
    let source: String
    var annotation: String
    let palette: [Color]
    let imageData: Data?
    var machineDescription: String? = nil
    var contribution: Contribution
    var isIncluded = true
}

extension Reference {
    static let quietArchive: [Reference] = [
        Reference(id: 1, title: "Index, 1972", source: "Editorial archive", annotation: "Hierarchy without decoration. Keep the quiet confidence.", palette: [.black, Color(white: 0.82)], imageData: nil, contribution: .typography),
        Reference(id: 2, title: "Field Notes", source: "Museum catalogue", annotation: "Warm paper and restrained red. Nothing purely ornamental.", palette: [Color(red: 0.91, green: 0.87, blue: 0.76), Color(red: 0.55, green: 0.12, blue: 0.08)], imageData: nil, contribution: .colour),
        Reference(id: 3, title: "Room 14", source: "Architecture study", annotation: "Generous edges make dense material feel considered.", palette: [Color(white: 0.94), Color(white: 0.34)], imageData: nil, contribution: .spacing)
    ]
}

struct CompiledAesthetic {
    let name: String
    let principles: [String]
    let tokens: [(String, String)]
    let avoidances: [String]
    let evidence: [Reference]

    var markdown: String {
        """
        # \(name)

        ## Principles
        \(principles.map { "- \($0)" }.joined(separator: "\n"))

        ## Tokens
        \(tokens.map { "- \($0.0): \($0.1)" }.joined(separator: "\n"))

        ## Avoid
        \(avoidances.map { "- \($0)" }.joined(separator: "\n"))

        ## Evidence
        \(evidence.map {
            """
            - \($0.title) [\($0.contribution.rawValue)]
              - Why it matters: \($0.annotation)
              - Visible evidence: \($0.machineDescription ?? "No on-device observation captured.")
            """
        }.joined(separator: "\n"))
        """
    }
}
