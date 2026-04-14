import SwiftUI

struct SkeletonBlocks: View {
    @State private var shimmerProgress: CGFloat = -1.2

    var body: some View {
        skeletonLayout
            .overlay {
                GeometryReader { proxy in
                    LinearGradient(
                        colors: [
                            Color.clear,
                            AppColors.shimmerAccent.opacity(0.55),
                            Color.clear
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(width: proxy.size.width * 0.42)
                    .rotationEffect(.degrees(18))
                    .offset(x: shimmerProgress * proxy.size.width * 1.8)
                    .blendMode(.plusLighter)
                }
                .mask(skeletonLayout)
            }
            .onAppear {
                shimmerProgress = -1.2
                withAnimation(.linear(duration: 1.25).repeatForever(autoreverses: false)) {
                    shimmerProgress = 1.2
                }
            }
    }

    private var skeletonLayout: some View {
        VStack(spacing: AppSpacing.screenVerticalGap) {
            headerPlaceholder
            dayStripPlaceholder

            VStack(spacing: AppSpacing.shimmerTimelineGap) {
                timelineRowPlaceholder(cardHeight: 104, primaryWidth: 78, secondaryWidth: 52, tagWidth: 84)
                timelineRowPlaceholder(cardHeight: 104, primaryWidth: 72, secondaryWidth: 52, tagWidth: 72)
                timelineRowPlaceholder(cardHeight: 140, primaryWidth: 86, secondaryWidth: 54, tagWidth: 68)
            }
            .padding(.top, 26)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, AppSpacing.screenHorizontalPadding)
        .padding(.top, AppSpacing.screenTopPadding)
    }

    private var headerPlaceholder: some View {
        HStack(spacing: AppSpacing.headerControlsGap) {
            Capsule()
                .fill(AppColors.shimmerBase)
                .frame(width: AppSpacing.shimmerHeaderWidth, height: AppSpacing.shimmerHeaderHeight)

            Spacer(minLength: 0)

            Circle()
                .fill(AppColors.shimmerBase)
                .frame(width: AppSpacing.headerCircleControlSize, height: AppSpacing.headerCircleControlSize)
        }
    }

    private var dayStripPlaceholder: some View {
        HStack(spacing: AppSpacing.dayStripItemSpacing) {
            ForEach(0..<7, id: \.self) { _ in
                RoundedRectangle(cornerRadius: AppRadii.dayChip, style: .continuous)
                    .fill(AppColors.shimmerBase)
                    .frame(width: AppSpacing.shimmerDayChipWidth, height: AppSpacing.shimmerDayChipHeight)
            }
        }
    }

    private func timelineRowPlaceholder(
        cardHeight: CGFloat,
        primaryWidth: CGFloat,
        secondaryWidth: CGFloat,
        tagWidth: CGFloat
    ) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Capsule()
                .fill(AppColors.shimmerBase)
                .frame(
                    width: AppSpacing.shimmerTimeLabelWidth,
                    height: AppSpacing.shimmerTimeLabelHeight
                )
                .padding(.top, 8)

            RoundedRectangle(cornerRadius: AppRadii.card, style: .continuous)
                .fill(AppColors.shimmerBase)
                .frame(maxWidth: .infinity)
                .frame(height: cardHeight)
                .overlay(alignment: .top) {
                    VStack(spacing: 4) {
                        HStack {
                            Capsule()
                                .fill(AppColors.shimmerAccent)
                                .frame(width: primaryWidth, height: 16)

                            Spacer(minLength: 0)

                            Capsule()
                                .fill(AppColors.shimmerAccent)
                                .frame(width: secondaryWidth, height: 16)
                        }

                        HStack {
                            Capsule()
                                .fill(AppColors.shimmerAccent)
                                .frame(width: tagWidth, height: 16)

                            Spacer(minLength: 0)
                        }
                    }
                    .padding(.horizontal, AppSpacing.cardPaddingHorizontal)
                    .padding(.top, AppSpacing.cardPaddingVertical)
                }
        }
    }
}
