// Author: David M. Anderson
// Built with AI assistance (Claude, Anthropic)

import SwiftUI
import XCTest
@testable import Bogentag_Watch_App

final class ClockTests: XCTestCase {
    func testViewsStartedAtDifferentMomentsTickTogether() {
        let early = Date(timeIntervalSinceReferenceDate: 1_000_000.3)
        let late = Date(timeIntervalSinceReferenceDate: 1_000_007.8)
        let earlyTicks = ticks(from: early, count: 12)
        let lateTicks = ticks(from: late, count: 4)
        XCTAssertEqual(Array(earlyTicks.suffix(5).prefix(4)), lateTicks)
    }

    func testTheFirstTickIsTheSecondUnderway() {
        let start = Date(timeIntervalSinceReferenceDate: 1_000_000.3)
        XCTAssertEqual(ticks(from: start, count: 2), [1_000_000, 1_000_001].map(Date.init(timeIntervalSinceReferenceDate:)))
    }

    private func ticks(from start: Date, count: Int) -> [Date] {
        Array(EverySecondSchedule().entries(from: start, mode: .normal).prefix(count))
    }
}
