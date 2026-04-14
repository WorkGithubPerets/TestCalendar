import SwiftUI

struct AppointmentCard: View {
    let appointment: CalendarAppointment

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.cardInternalSpacing) {
            HStack(spacing: 6) {
                Text(appointment.clientName)
                    .font(AppTypography.subtitle1Bold)
                    .tracking(0.3)
                    .lineLimit(1)
                    .foregroundStyle(AppColors.textPrimary)

                Spacer(minLength: 4)

                HStack(alignment: .bottom, spacing: 2) {
                    Text(startHourLabel)
                        .font(AppTypography.title4Medium)
                        .tracking(-0.4)
                        .foregroundStyle(AppColors.textCardTime)

                    Text(startPeriodLabel)
                        .font(AppTypography.subtextMedium10)
                        .foregroundStyle(AppColors.textCardSubtime)
                }
            }

            Text(appointment.title)
                .font(AppTypography.subtitle3SemiBoldLower)
                .tracking(0.8)
                .lineLimit(2)
                .foregroundStyle(AppColors.textTag)

            if appointment.paymentStatus != .none && appointment.durationMinutes >= 55 {
                PaymentBadge(status: appointment.paymentStatus)
            }
        }
        .padding(.horizontal, AppSpacing.cardPaddingHorizontal)
        .padding(.vertical, AppSpacing.cardPaddingVertical)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(AppColors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppRadii.card, style: .continuous))
        .shadow(
            color: AppColors.shadow,
            radius: AppShadows.cardRadius,
            x: AppShadows.cardX,
            y: AppShadows.cardY
        )
    }

    private var startHourLabel: String {
        let hour = appointment.startMinute / 60
        let minutes = appointment.startMinute % 60
        let hour12 = hour % 12 == 0 ? 12 : hour % 12
        let minuteString = minutes < 10 ? "0\(minutes)" : "\(minutes)"
        return "\(hour12):\(minuteString)"
    }

    private var startPeriodLabel: String {
        appointment.startMinute / 60 < 12 ? "am" : "pm"
    }
}
