enum CalendarDayIndicator: Equatable {
    case none
    case dots(Int)
    case text(String)
    case icon(systemName: String)
}
