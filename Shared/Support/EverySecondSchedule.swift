// Author: David M. Anderson
// Built with AI assistance (Claude, Anthropic)

import SwiftUI

/// Ticks on the whole second, so every view reading the time redraws at the same instants and shows the same reading.
struct EverySecondSchedule: TimelineSchedule {
    func entries(from startDate: Date, mode: TimelineScheduleMode) -> some Sequence<Date> {
        let first = Date(timeIntervalSinceReferenceDate: startDate.timeIntervalSinceReferenceDate.rounded(.down))
        return sequence(first: first) { $0.addingTimeInterval(1) }
    }
}

extension TimelineSchedule where Self == EverySecondSchedule {
    static var everySecond: EverySecondSchedule { EverySecondSchedule() }
}
