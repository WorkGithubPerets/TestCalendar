import SwiftUI

struct ErrorPanel: View {
    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: AppSpacing.statePanelPrimaryGap) {
            VStack(spacing: 12) {
                Text("something went wrong")
                    .font(AppTypography.h4Bold)
                    .foregroundStyle(AppColors.textTitle)
                    .multilineTextAlignment(.center)

                Text("check your connection and try again")
                    .font(AppTypography.text2Medium)
                    .foregroundStyle(AppColors.textSecondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 40)

            Button("try again", action: onRetry)
                .font(AppTypography.button1Bold)
                .foregroundStyle(AppColors.errorButtonText)
                .padding(.horizontal, 32)
                .padding(.vertical, 16)
                .background(AppColors.errorButtonBackground)
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
