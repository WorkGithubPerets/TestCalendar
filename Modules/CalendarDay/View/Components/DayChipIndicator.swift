import SwiftUI

struct DayChipIndicator: View {
    let indicator: CalendarDayIndicator
    let tint: Color

    var body: some View {
        Group {
            switch indicator {
            case let .dots(count):
                DayCountDots(count: count, tint: tint)

            case let .text(value):
                Text(value)
                    .font(AppTypography.calendarWeekdayMedium9)
                    .tracking(0.9)
                    .foregroundStyle(tint)
                    .lineLimit(1)

            case let .icon(systemName):
                Image(systemName: systemName)
                    .font(.system(size: 8, weight: .semibold))
                    .foregroundStyle(tint)
                    .frame(width: AppSpacing.dayChipIconSize, height: AppSpacing.dayChipIconSize)

            case .none:
                Color.clear
            }
        }
        .frame(height: AppSpacing.dayChipIndicatorHeight)
        .frame(minWidth: AppSpacing.dayChipIconSize)
    }
}
