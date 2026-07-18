import XCTest
@testable import Resonant

final class AestheticCompilerTests: XCTestCase {
    func testOneReferenceCanContributeToMultipleSections() {
        let reference = Reference(
            id: 1,
            title: "Index",
            source: "Archive",
            annotation: "Keep the hierarchy quiet.",
            palette: [],
            imageData: nil,
            contributions: [.typography, .colour]
        )

        let output = AestheticCompiler.compile(name: "Test", references: [reference])

        XCTAssertTrue(output.principles.contains { $0.contains("Keep the hierarchy quiet.") })
        XCTAssertTrue(output.tokens.contains { $0.0 == "type.scale" })
        XCTAssertTrue(output.tokens.contains { $0.0 == "color.paper" })
    }
}
