import SwiftUI

@main
struct ResonantApp: App {
    init() {
        assert(AestheticCompiler.selfCheck())
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .defaultSize(width: 1180, height: 760)
    }
}
