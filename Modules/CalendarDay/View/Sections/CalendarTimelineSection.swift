import SwiftUI

struct CalendarTimelineSection: View {
    let state: CalendarDayFeatureState

    var body: some View {
        switch state.sceneState {
        case .loading:
            SkeletonBlocks()
                .transition(.opacity)

        case .todayDayOff:
            DayOffNotice(message: "enjoy your day off!", actionTitle: "update hours")
                .transition(.opacity.combined(with: .scale(scale: 0.985)))

        case .futureDayOff:
            DayOffNotice(message: "hope it will be a good one malik", actionTitle: "update hours")
                .transition(.opacity.combined(with: .scale(scale: 0.985)))

        case .todayEmpty, .futureEmpty:
            timelineContent(showsAppointments: false)
                .transition(.opacity)

        case .today:
            timelineContent(showsAppointments: true)
                .transition(.opacity)

        case .error:
            EmptyView()
        }
    }

    private func timelineContent(showsAppointments: Bool) -> some View {
        ScrollView {
            GeometryReader { proxy in
                ZStack(alignment: .topLeading) {
                    TimelineGridLayer(timeline: state.timeline)

                    if showsAppointments {
                        TimelineAppointmentsLayer(
                            appointments: state.appointments,
                            timeline: state.timeline,
                            containerWidth: proxy.size.width
                        )
                    }

                    if state.showsCurrentTimeIndicator {
                        CurrentTimeIndicator(minuteOfDay: state.currentMinute)
                            .frame(
                                width: proxy.size.width + AppSpacing.screenHorizontalPadding * 2,
                                alignment: .leading
                            )
                            .offset(
                                x: -AppSpacing.screenHorizontalPadding,
                                y: state.timeline.yPosition(for: state.currentMinute) - AppSpacing.timelineCurrentIndicatorHeight / 2.0
                            )
                    }
                }
                .frame(maxWidth: .infinity, alignment: .top)
            }
            .frame(height: state.timeline.contentHeight)
        }
        .scrollClipDisabled()
    }
}
