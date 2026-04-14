import SwiftUI

struct CalendarHeaderSection: View {
    let title: String
    let showsTodayPill: Bool
    let onMenuTap: () -> Void
    let onTodayTap: () -> Void

    var body: some View {
        HStack(spacing: AppSpacing.headerControlsGap) {
            Text(title)
                .font(AppTypography.title1Bold)
                .foregroundStyle(AppColors.textTitle)
                .lineLimit(1)

            Spacer(minLength: 0)

            if showsTodayPill {
                Button("today", action: onTodayTap)
                    .font(AppTypography.button1Bold)
                    .foregroundStyle(AppColors.textPrimary)
                    .padding(.horizontal, AppSpacing.headerButtonHorizontal)
                    .padding(.vertical, AppSpacing.headerButtonVertical)
                    .background(AppColors.glassBackground)
                    .clipShape(Capsule())
                    .transition(.move(edge: .trailing).combined(with: .opacity))
            }

            Button(action: onMenuTap) {
                Image(systemName: "chevron.down")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(AppColors.textPrimary)
                    .frame(width: AppSpacing.headerCircleControlSize, height: AppSpacing.headerCircleControlSize)
                    .background(AppColors.glassBackground)
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
        }
        .frame(height: 40)
    }
}
