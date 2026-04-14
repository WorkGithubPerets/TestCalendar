import CoreGraphics

struct CalendarTimelineConfig: Equatable {
    let startHour: Int
    let endHour: Int
    let hourRowHeight: CGFloat
    let rowsTopInset: CGFloat
    let appointmentsLeadingInset: CGFloat
    let appointmentsTrailingInset: CGFloat
    let appointmentColumnGap: CGFloat
    let appointmentMinimumHeight: CGFloat

    var visibleHours: [Int] {
        Array(startHour...endHour)
    }

    var dayStartMinute: Int {
        startHour * 60
    }

    var dayEndMinute: Int {
        endHour * 60
    }

    var contentHeight: CGFloat {
        rowsTopInset + CGFloat(endHour - startHour + 1) * hourRowHeight + AppSpacing.timelineContentBottomPadding
    }

    func yPosition(for minuteOfDay: Int) -> CGFloat {
        let clamped = max(dayStartMinute, min(dayEndMinute, minuteOfDay))
        let minutesFromStart = clamped - dayStartMinute
        return rowsTopInset + CGFloat(minutesFromStart) * hourRowHeight / 60.0
    }

    func height(for durationMinutes: Int) -> CGFloat {
        let rawHeight = CGFloat(max(durationMinutes, 1)) * hourRowHeight / 60.0
        return max(appointmentMinimumHeight, rawHeight)
    }
}
