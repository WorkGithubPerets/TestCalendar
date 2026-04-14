import SwiftUI

struct LoadingPanel: View {
    let onBack: () -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            SkeletonBlocks()

            Button("back", action: onBack)
                .font(AppTypography.button1Bold)
                .foregroundStyle(AppColors.textPrimary)
                .padding(.horizontal, AppSpacing.dayOffButtonHorizontal)
                .padding(.vertical, AppSpacing.dayOffButtonVertical)
                .background(AppColors.dayOffButtonBackground)
                .clipShape(Capsule())
                .padding(.bottom, AppSpacing.loadingBackButtonBottomInset)
        }
    }
}
