import SwiftUI

struct EmptyStateNotice: View {
    let message: String
    private let iconAssetName = "empty-state-nothing-booked-icon"

    var body: some View {
        HStack(spacing: 8) {
            icon

            Text(message)
                .font(AppTypography.subtitle2SemiBoldLower)
                .tracking(0.6)
                .foregroundStyle(AppColors.textMuted)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }

    private var icon: some View {
        Image(iconAssetName)
            .renderingMode(.template)
            .resizable()
            .scaledToFit()
            .foregroundStyle(AppColors.textMuted)
            .frame(width: 16, height: 16)
    }
}
