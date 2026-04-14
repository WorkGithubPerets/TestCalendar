import CoreGraphics
import Foundation

struct CalendarAppointmentPlacement: Identifiable, Equatable {
    let appointment: CalendarAppointment
    let column: Int
    let columnCount: Int
    let x: CGFloat
    let y: CGFloat
    let width: CGFloat
    let height: CGFloat

    var id: CalendarAppointment.ID {
        appointment.id
    }
}
