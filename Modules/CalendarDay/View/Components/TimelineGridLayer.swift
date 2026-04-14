import SwiftUI

struct TimelineGridLayer: View {
    let timeline: CalendarTimelineConfig

    var body: some View {
        VStack(spacing: 0) {
            ForEach(timeline.visibleHours, id: \.self) { hour in
                TimeTickRow(hour: hour, rowHeight: timeline.hourRowHeight)
            }
        }
        .padding(.top, timeline.rowsTopInset)
    }
}
