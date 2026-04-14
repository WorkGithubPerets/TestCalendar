import SwiftUI

struct TimelineAppointmentsLayer: View {
    let appointments: [CalendarAppointment]
    let timeline: CalendarTimelineConfig
    let containerWidth: CGFloat

    var body: some View {
        let placements = CalendarAppointmentLayoutEngine.makePlacements(
            appointments: appointments,
            timeline: timeline,
            containerWidth: containerWidth
        )

        ZStack(alignment: .topLeading) {
            ForEach(placements) { placement in
                AppointmentCard(appointment: placement.appointment)
                    .frame(width: placement.width, height: placement.height, alignment: .topLeading)
                    .offset(x: placement.x, y: placement.y)
            }
        }
    }
}
