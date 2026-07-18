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
    }
}
