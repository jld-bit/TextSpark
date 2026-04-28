import SwiftUI

@main
struct MatchMuseApp: App {
    @StateObject private var viewModel = CompatibilityViewModel()

    var body: some Scene {
        WindowGroup {
            CompatibilityView()
                .environmentObject(viewModel)
        }
    }
}
