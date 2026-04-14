import SwiftUI

struct PaymentBadge: View {
    let status: PaymentStatus

    var body: some View {
        switch status {
        case .none:
            EmptyView()

        case .paymentFailed:
            outlinedBadge(
                text: "payment failed",
                color: AppColors.statusPaymentFailed
            )

        case .noCard:
            outlinedBadge(
                text: "no card",
                color: AppColors.statusNoCard
            )
        }
    }

    private func outlinedBadge(text: String, color: Color) -> some View {
        Text(text)
            .font(AppTypography.statusBold)
            .tracking(0.1)
            .foregroundStyle(color)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .overlay {
                Capsule()
                    .stroke(color, lineWidth: 0.5)
            }
    }
}
