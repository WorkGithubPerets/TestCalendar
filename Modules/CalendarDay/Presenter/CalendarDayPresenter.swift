import Observation

@Observable
@MainActor
final class CalendarDayPresenter {
    private static let fixedCurrentMinute = 11 * 60 + 30

    private let provider: any CalendarDayProviding
    private var previousDayID: CalendarDayItem.ID?
    var state: CalendarDayFeatureState

    init(provider: any CalendarDayProviding = MockCalendarDayProvider()) {
        self.provider = provider
        state = provider.makeInitialState(currentMinute: Self.fixedCurrentMinute)
    }

    func selectDay(_ dayID: CalendarDayItem.ID) {
        if dayID != state.selectedDayID {
            previousDayID = state.selectedDayID
        }
        state = provider.makeState(selectedDayID: dayID, currentMinute: state.currentMinute)
    }

    func jumpToToday() {
        state = provider.makeState(selectedDayID: provider.todayDayID(), currentMinute: state.currentMinute)
    }

    func retry() {
        state = provider.makeState(selectedDayID: provider.todayDayID(), currentMinute: state.currentMinute)
    }

    func backFromLoading() {
        let fallbackDayID = previousDayID ?? provider.todayDayID()
        state = provider.makeState(selectedDayID: fallbackDayID, currentMinute: state.currentMinute)
    }
}
