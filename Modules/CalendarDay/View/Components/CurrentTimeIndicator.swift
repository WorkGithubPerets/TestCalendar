import SwiftUI

struct CurrentTimeIndicator: View {
    let minuteOfDay: Int

    var body: some View {
        HStack(spacing: 8) {
            Text(timeLabel)
                .font(AppTypography.subtitle3SemiBoldLower)
                .tracking(0.8)
                .foregroundStyle(AppColors.accentText)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(AppColors.accent)
                .clipShape(Capsule())

            Rectangle()
                .fill(AppColors.accent)
                .frame(height: AppSpacing.timelineCurrentIndicatorLineWidth)
        }
        .frame(height: AppSpacing.timelineCurrentIndicatorHeight)
    }

    private var timeLabel: String {
        let hour24 = max(0, minuteOfDay / 60)
        let minute = max(0, minuteOfDay % 60)
        let suffix = hour24 < 12 ? "am" : "pm"
        let hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12
        let minuteText = minute < 10 ? "0\(minute)" : "\(minute)"
        return "\(hour12):\(minuteText)\(suffix)"
    }
}
