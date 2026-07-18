import Foundation

enum AestheticCatalog {
    static func publish(
        _ aesthetic: CompiledAesthetic,
        in directory: URL? = nil
    ) throws -> URL {
        let directory = directory ?? FileManager.default
            .urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Resonant/aesthetics", isDirectory: true)
        try FileManager.default.createDirectory(
            at: directory,
            withIntermediateDirectories: true
        )
        let url = directory.appendingPathComponent("quiet-archive.md")
        try aesthetic.markdown.write(to: url, atomically: true, encoding: .utf8)
        return url
    }
}
