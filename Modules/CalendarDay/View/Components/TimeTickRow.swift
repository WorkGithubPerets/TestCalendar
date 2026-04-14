import SwiftUI

struct TimeTickRow: View {
    let hour: Int
    let rowHeight: CGFloat

    var body: some View {
        HStack(spacing: AppSpacing.timelineGridInset) {
            HStack(alignment: .bottom, spacing: 2) {
                Text(hourNumber)
                    .font(AppTypography.title3SemiBold)
                    .foregroundStyle(AppColors.timelineHour)
                    .lineLimit(1)

                Text(period)
                    .font(AppTypography.subtitle2MediumLower)
                    .foregroundStyle(AppColors.timelinePeriod)
                    .lineLimit(1)
            }
                .frame(width: AppSpacing.timelineLabelWidth, alignment: .trailing)

            Path { path in
                path.move(to: .zero)
                path.addLine(to: CGPoint(x: 10_000, y: 0))
            }
            .stroke(style: StrokeStyle(lineWidth: 1, dash: [4, 4]))
            .foregroundStyle(AppColors.timelineGrid)
            .frame(height: 1)
        }
        .frame(height: rowHeight, alignment: .topLeading)
    }

    private var hourNumber: String {
        String(hour % 12 == 0 ? 12 : hour % 12)
    }

    private var period: String {
        hour < 12 ? "am" : "pm"
    }
}
