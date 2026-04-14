import Foundation

struct CalendarAppointment: Identifiable, Equatable {
    let id: UUID
    let title: String
    let clientName: String
    let startMinute: Int
    let durationMinutes: Int
    let paymentStatus: PaymentStatus

    var endMinute: Int {
        startMinute + durationMinutes
    }
}
