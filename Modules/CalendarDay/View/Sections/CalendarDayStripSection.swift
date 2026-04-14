import SwiftUI

struct CalendarDayStripSection: View {
    let days: [CalendarDayItem]
    let selectedDayID: CalendarDayItem.ID
    let showsMessage: Bool
    let onDayTap: (CalendarDayItem.ID) -> Void

    var body: some View {
        VStack(spacing: showsMessage ? AppSpacing.dayStripMessageGap : 0) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppSpacing.dayStripItemSpacing) {
                    ForEach(days) { day in
                        DayChip(
                            item: day,
                            isSelected: day.id == selectedDayID,
                            onTap: { onDayTap(day.id) }
                        )
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)
            }
            .contentMargins(.horizontal, 0, for: .scrollContent)

            if showsMessage {
                EmptyStateNotice(message: "nothing booked yet")
                    .frame(height: 16)
            }
        }
    }
}
