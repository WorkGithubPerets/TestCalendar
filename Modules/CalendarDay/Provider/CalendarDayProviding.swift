protocol CalendarDayProviding {
    func makeInitialState(currentMinute: Int) -> CalendarDayFeatureState
    func makeState(selectedDayID: CalendarDayItem.ID, currentMinute: Int) -> CalendarDayFeatureState
    func todayDayID() -> CalendarDayItem.ID
}
