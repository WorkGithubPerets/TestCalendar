import SwiftUI

struct CalendarDayScreen: View {
    @Bindable var presenter: CalendarDayPresenter

    var body: some View {
        ZStack(alignment: .bottom) {
            AppColors.backgroundPrimary
                .ignoresSafeArea()

            Group {
                switch presenter.state.sceneState {
                case .error:
                    ErrorPanel(onRetry: presenter.retry)
                        .padding(.horizontal, AppSpacing.screenHorizontalPadding)
                        .transition(.opacity)

                case .loading:
                    LoadingPanel(onBack: presenter.backFromLoading)
                        .transition(.opacity.combined(with: .scale(scale: 0.99)))

                default:
                    VStack(spacing: 0) {
                        VStack(spacing: 0) {
                            CalendarHeaderSection(
                                title: presenter.state.headerTitle,
                                showsTodayPill: presenter.state.showsTodayPill,
                                onMenuTap: {},
                                onTodayTap: presenter.jumpToToday
                            )
                            .padding(.bottom, AppSpacing.screenVerticalGap)

                            CalendarDayStripSection(
                                days: presenter.state.days,
                                selectedDayID: presenter.state.selectedDayID,
                                showsMessage: presenter.state.showsDayStripMessage,
                                onDayTap: presenter.selectDay
                            )
                        }
                        .padding(.horizontal, AppSpacing.screenHorizontalPadding)
                        .padding(.top, AppSpacing.screenTopPadding)
                        .frame(maxWidth: .infinity, alignment: .top)
                        .background(AppColors.backgroundPrimary)
                        .zIndex(1)

                        CalendarTimelineSection(state: presenter.state)
                            .padding(.horizontal, AppSpacing.screenHorizontalPadding)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                            .zIndex(0)
                    }
                    .transition(.opacity)
                }
            }
            .animation(.easeInOut(duration: 0.24), value: presenter.state.sceneState)
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    CalendarDayScreen(presenter: CalendarDayPresenter())
}
