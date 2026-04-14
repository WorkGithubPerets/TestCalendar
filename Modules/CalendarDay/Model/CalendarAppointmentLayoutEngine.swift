import CoreGraphics

enum CalendarAppointmentLayoutEngine {
    static func makePlacements(
        appointments: [CalendarAppointment],
        timeline: CalendarTimelineConfig,
        containerWidth: CGFloat
    ) -> [CalendarAppointmentPlacement] {
        guard !appointments.isEmpty else {
            return []
        }

        let usableWidth = max(
            0,
            containerWidth - timeline.appointmentsLeadingInset - timeline.appointmentsTrailingInset
        )

        let clusters = overlapClusters(from: appointments)

        return clusters.flatMap { cluster in
            placements(
                for: cluster,
                usableWidth: usableWidth,
                timeline: timeline
            )
        }
    }

    private static func overlapClusters(from appointments: [CalendarAppointment]) -> [[CalendarAppointment]] {
        let sorted = appointments.sorted {
            if $0.startMinute == $1.startMinute {
                return $0.endMinute < $1.endMinute
            }
            return $0.startMinute < $1.startMinute
        }

        var clusters: [[CalendarAppointment]] = []
        var currentCluster: [CalendarAppointment] = []
        var currentClusterEnd = Int.min

        for appointment in sorted {
            if currentCluster.isEmpty {
                currentCluster = [appointment]
                currentClusterEnd = appointment.endMinute
                continue
            }

            if appointment.startMinute < currentClusterEnd {
                currentCluster.append(appointment)
                currentClusterEnd = max(currentClusterEnd, appointment.endMinute)
            } else {
                clusters.append(currentCluster)
                currentCluster = [appointment]
                currentClusterEnd = appointment.endMinute
            }
        }

        if !currentCluster.isEmpty {
            clusters.append(currentCluster)
        }

        return clusters
    }

    private static func placements(
        for cluster: [CalendarAppointment],
        usableWidth: CGFloat,
        timeline: CalendarTimelineConfig
    ) -> [CalendarAppointmentPlacement] {
        var columnEndMinutes: [Int] = []
        var assignmentByID: [CalendarAppointment.ID: Int] = [:]

        let sortedCluster = cluster.sorted {
            if $0.startMinute == $1.startMinute {
                return $0.endMinute < $1.endMinute
            }
            return $0.startMinute < $1.startMinute
        }

        for appointment in sortedCluster {
            if let reusableColumn = columnEndMinutes.firstIndex(where: { appointment.startMinute >= $0 }) {
                assignmentByID[appointment.id] = reusableColumn
                columnEndMinutes[reusableColumn] = appointment.endMinute
            } else {
                assignmentByID[appointment.id] = columnEndMinutes.count
                columnEndMinutes.append(appointment.endMinute)
            }
        }

        let columnCount = max(columnEndMinutes.count, 1)
        let totalGap = timeline.appointmentColumnGap * CGFloat(max(columnCount - 1, 0))
        let columnWidth = max(0, (usableWidth - totalGap) / CGFloat(columnCount))

        return sortedCluster.compactMap { appointment in
            guard let column = assignmentByID[appointment.id] else {
                return nil
            }

            let x = timeline.appointmentsLeadingInset + CGFloat(column) * (columnWidth + timeline.appointmentColumnGap)
            let y = timeline.yPosition(for: appointment.startMinute)
            let height = timeline.height(for: appointment.durationMinutes)

            return CalendarAppointmentPlacement(
                appointment: appointment,
                column: column,
                columnCount: columnCount,
                x: x,
                y: y,
                width: columnWidth,
                height: height
            )
        }
    }
}
