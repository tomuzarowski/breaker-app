import SwiftUI

@main
struct BreakerApp: App {
    var body: some Scene {
        WindowGroup {
            TimerScreen()
                .frame(minWidth: 360, idealWidth: 400, minHeight: 580, idealHeight: 580)
                .preferredColorScheme(.light)
        }
        .defaultSize(width: 400, height: 580)
    }
}
