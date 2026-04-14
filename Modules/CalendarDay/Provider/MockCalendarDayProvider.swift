import Foundation

struct MockCalendarDayProvider: CalendarDayProviding {
    private let timeline = CalendarTimelineConfig(
        startHour: 8,
        endHour: 22,
        hourRowHeight: AppSpacing.timelineRowHeight,
        rowsTopInset: AppSpacing.timelineRowsTopInset,
        appointmentsLeadingInset: AppSpacing.timelineAppointmentsLeading,
        appointmentsTrailingInset: AppSpacing.timelineAppointmentsTrailing,
        appointmentColumnGap: AppSpacing.timelineAppointmentColumnGap,
        appointmentMinimumHeight: AppSpacing.timelineAppointmentMinHeight
    )
    private let days: [CalendarDayItem]
    private let stateByDayID: [CalendarDayItem.ID: CalendarSceneState]
    private let appointmentsByState: [CalendarSceneState: [CalendarAppointment]]
    private let todayID: CalendarDayItem.ID

    init() {
        let dayOne = CalendarDayItem(
            id: Self.dayID(13),
            weekday: "mo",
            dayNumber: 13,
            tone: .active,
            indicator: .text("16")
        )
        let dayTwo = CalendarDayItem(
            id: Self.dayID(14),
            weekday: "tu",
            dayNumber: 14,
            tone: .active,
            indicator: .icon(systemName: "moon.fill")
        )
        let dayThree = CalendarDayItem(
            id: Self.dayID(15),
            weekday: "we",
            dayNumber: 15,
            tone: .active,
            indicator: .text("14")
        )
        let dayFour = CalendarDayItem(
            id: Self.dayID(16),
            weekday: "th",
            dayNumber: 16,
            tone: .active,
            indicator: .text("10")
        )
        let dayFive = CalendarDayItem(
            id: Self.dayID(17),
            weekday: "fr",
            dayNumber: 17,
            tone: .active,
            indicator: .text("9")
        )
        let daySix = CalendarDayItem(
            id: Self.dayID(18),
            weekday: "sa",
            dayNumber: 18,
            tone: .active,
            indicator: .icon(systemName: "moon.fill")
        )
        let daySeven = CalendarDayItem(
            id: Self.dayID(19),
            weekday: "su",
            dayNumber: 19,
            tone: .active,
            indicator: .text("6")
        )

        days = [dayOne, dayTwo, dayThree, dayFour, dayFive, daySix, daySeven]
        todayID = dayOne.id

        stateByDayID = [
            dayOne.id: .today,
            dayTwo.id: .todayEmpty,
            dayThree.id: .loading,
            dayFour.id: .error,
            dayFive.id: .todayDayOff,
            daySix.id: .futureDayOff,
            daySeven.id: .futureEmpty
        ]

        appointmentsByState = [
            .today: [
                CalendarAppointment(
                    id: Self.appointmentID(1),
                    title: "lymphatic massage",
                    clientName: "amelia",
                    startMinute: 9 * 60 + 15,
                    durationMinutes: 90,
                    paymentStatus: .paymentFailed
                ),
                CalendarAppointment(
                    id: Self.appointmentID(2),
                    title: "facial detox",
                    clientName: "isabella",
                    startMinute: 9 * 60 + 45,
                    durationMinutes: 60,
                    paymentStatus: .noCard
                ),
                CalendarAppointment(
                    id: Self.appointmentID(3),
                    title: "sports massage",
                    clientName: "mia",
                    startMinute: 13 * 60,
                    durationMinutes: 75,
                    paymentStatus: .none
                )
            ]
        ]
    }

    func makeInitialState(currentMinute: Int) -> CalendarDayFeatureState {
        makeState(selectedDayID: todayID, currentMinute: currentMinute)
    }

    func makeState(selectedDayID: CalendarDayItem.ID, currentMinute: Int) -> CalendarDayFeatureState {
        let resolvedDayID = stateByDayID.keys.contains(selectedDayID) ? selectedDayID : todayID
        let sceneState = stateByDayID[resolvedDayID] ?? .today

        return CalendarDayFeatureState(
            sceneState: sceneState,
            days: days,
            selectedDayID: resolvedDayID,
            appointments: appointmentsByState[sceneState] ?? [],
            timeline: timeline,
            currentMinute: currentMinute
        )
    }

    func todayDayID() -> CalendarDayItem.ID {
        todayID
    }

    private static func dayID(_ value: Int) -> UUID {
        UUID(uuidString: "00000000-0000-0000-0000-\(zeroPadded(value))") ?? UUID()
    }

    private static func appointmentID(_ value: Int) -> UUID {
        UUID(uuidString: "10000000-0000-0000-0000-\(zeroPadded(value))") ?? UUID()
    }

    private static func zeroPadded(_ value: Int) -> String {
        let raw = String(value)
        let paddingCount = max(0, 12 - raw.count)
        return String(repeating: "0", count: paddingCount) + raw
    }
}
