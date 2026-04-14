import SwiftUI

struct DayOffNotice: View {
    let message: String
    let actionTitle: String

    var body: some View {
        VStack(spacing: AppSpacing.statePanelPrimaryGap) {
            VStack(spacing: 12) {
                Text("day off")
                    .font(AppTypography.h4Bold)
                    .foregroundStyle(AppColors.textTitle)
                    .multilineTextAlignment(.center)

                Text(message)
                    .font(AppTypography.text2Medium)
                    .foregroundStyle(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
            }

            Button(actionTitle) {}
                .font(AppTypography.button1Bold)
                .foregroundStyle(AppColors.textPrimary)
                .padding(.horizontal, AppSpacing.dayOffButtonHorizontal)
                .padding(.vertical, AppSpacing.dayOffButtonVertical)
                .background(AppColors.dayOffButtonBackground)
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
