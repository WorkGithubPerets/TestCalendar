import SwiftUI

@main
struct CalendarApp: App {
    @State private var presenter = CalendarDayPresenter()

    var body: some Scene {
        WindowGroup {
            CalendarDayScreen(presenter: presenter)
        }
    }
}
