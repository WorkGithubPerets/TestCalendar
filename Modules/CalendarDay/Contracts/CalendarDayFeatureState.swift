import Foundation

struct CalendarDayFeatureState: Equatable {
    var sceneState: CalendarSceneState
    var days: [CalendarDayItem]
    var selectedDayID: CalendarDayItem.ID
    var appointments: [CalendarAppointment]
    var timeline: CalendarTimelineConfig
    var currentMinute: Int

    var selectedDay: CalendarDayItem? {
        days.first { $0.id == selectedDayID }
    }

    var headerTitle: String {
        "march"
    }

    var showsTodayPill: Bool {
        sceneState == .futureDayOff || sceneState == .futureEmpty
    }

    var showsDayStripMessage: Bool {
        sceneState == .todayEmpty || sceneState == .futureEmpty
    }

    var showsCurrentTimeIndicator: Bool {
        sceneState == .today || sceneState == .todayEmpty
    }

    var showsHeader: Bool {
        sceneState != .error
    }

    var showsDayStrip: Bool {
        sceneState != .error
    }

    var showsTimeline: Bool {
        sceneState != .error
    }
}
