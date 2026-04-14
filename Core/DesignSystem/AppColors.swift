import SwiftUI

enum AppColors {
    // Colors & Overlays.md tokens
    static let backgroundPrimary = Color(hex: 0x121212) // Black_shade / 500
    static let cardBackground = Color(hex: 0x191919) // Grey_shade / 500
    static let cardMutedBackground = Color(hex: 0x161616) // Black_shade / 475

    static let timelineGrid = Color(hex: 0x1C1C1C) // Black_shade / 425
    static let timelineHour = Color(hex: 0xDDDDDD) // Grey_tint / 150
    static let timelinePeriod = Color(hex: 0x6A6A6A)

    static let textPrimary = Color(hex: 0xFBFBFB)
    static let textTitle = Color(hex: 0xFDFDFD)
    static let textSecondary = Color(hex: 0x929292) // Black_tint / 500
    static let textMuted = Color(hex: 0x9B9B9B) // Black_tint / 450
    static let textCardTime = Color(hex: 0xACACAC)
    static let textCardSubtime = Color(hex: 0x545454) // Grey_shade / 150
    static let textTag = Color(hex: 0x888888)

    static let dayChipTextInactive = Color(hex: 0x4D4D4D) // Black_shade / 200
    static let dayChipTextActive = Color(hex: 0xF4F4F4)
    static let dayChipSubTextActive = Color(hex: 0x929292)
    static let dayChipIndicatorMuted = Color(hex: 0x393939)
    static let dayChipSelectedBorder = Color(hex: 0x2F2F2F) // Black_shade / 350

    static let glassBackground = Color(hex: 0x1C1C1C, alpha: 0.75)

    static let accent = Color(hex: 0x659075) // Primary / 300
    static let accentText = Color(hex: 0x0A130E) // Primary / 900

    static let statusPaymentFailed = Color(hex: 0xC5565A) // Red / 400
    static let statusNoCard = Color(hex: 0x793235) // Red / 600

    static let errorButtonBackground = Color(hex: 0xE0E0E0)
    static let errorButtonText = Color(hex: 0x121212)
    static let dayOffButtonBackground = Color(hex: 0x232323)

    static let shimmerBase = Color(hex: 0x161616)
    static let shimmerAccent = Color(hex: 0x1C1C1C)

    static let overlayBottom = Color(hex: 0x121212)
    static let shadow = Color.black.opacity(0.22)
}
