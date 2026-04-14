import SwiftUI

struct DayChip: View {
    let item: CalendarDayItem
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: AppSpacing.dayChipInnerGap) {
                Text(item.weekday.uppercased())
                    .font(AppTypography.calendarWeekdayMedium9)
                    .tracking(0.9)
                    .foregroundStyle(primaryTextTint)
                    .frame(height: AppSpacing.dayChipWeekdayHeight)

                Text(String(item.dayNumber))
                    .font(AppTypography.calendarWeekdayBold14)
                    .tracking(-0.14)
                    .foregroundStyle(primaryTextTint)
                    .frame(height: AppSpacing.dayChipNumberHeight)

                DayChipIndicator(indicator: item.indicator, tint: secondaryTint)
            }
            .padding(.vertical, AppSpacing.dayChipVertical)
            .frame(width: AppSpacing.dayChipWidth, height: AppSpacing.dayChipHeight)
            .background(AppColors.backgroundPrimary)
            .overlay {
                if isSelected {
                    RoundedRectangle(cornerRadius: AppRadii.dayChip, style: .continuous)
                        .stroke(AppColors.dayChipSelectedBorder, lineWidth: 1.2)
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: AppRadii.dayChip, style: .continuous))
        }
        .buttonStyle(.plain)
    }

    private var primaryTextTint: Color {
        if isSelected {
            return AppColors.dayChipTextActive
        }
        return item.tone == .active ? AppColors.dayChipTextActive : AppColors.dayChipTextInactive
    }

    private var secondaryTint: Color {
        if isSelected {
            return AppColors.dayChipSubTextActive
        }
        return item.tone == .active ? AppColors.dayChipSubTextActive : AppColors.dayChipIndicatorMuted
    }
}
