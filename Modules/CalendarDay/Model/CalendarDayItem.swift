import Foundation

struct CalendarDayItem: Identifiable, Equatable {
    let id: UUID
    let weekday: String
    let dayNumber: Int
    let tone: CalendarDayTone
    let indicator: CalendarDayIndicator
}
