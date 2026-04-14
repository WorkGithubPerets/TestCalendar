import SwiftUI

struct DayCountDots: View {
    let count: Int
    let tint: Color

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<min(count, 3), id: \.self) { _ in
                Circle()
                    .fill(tint)
                    .frame(width: 4, height: 4)
            }
        }
        .frame(height: 4)
    }
}
