import SwiftUI

struct BottomFadeOverlay: View {
    var body: some View {
        LinearGradient(
            colors: [AppColors.overlayBottom.opacity(0), AppColors.overlayBottom],
            startPoint: .top,
            endPoint: .bottom
        )
        .frame(height: AppSpacing.bottomFadeHeight)
        .allowsHitTesting(false)
    }
}
