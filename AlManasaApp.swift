import SwiftUI
import FirebaseCore

@main
struct AlManasaApp: App {
    init() { FirebaseApp.configure() }
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}
