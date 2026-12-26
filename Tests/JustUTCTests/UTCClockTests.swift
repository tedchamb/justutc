import Foundation
import Testing
@testable import JustUTC

@Test func showsUTCRegardlessOfLocalTimeOrHourCycle() throws {
    let date = try Date("2026-07-01T12:05:17-07:00", strategy: .iso8601)
    #expect(UTCClock(at: date).title == "19:05 UTC")
}

@Test func crossesMidnightOnTheMinuteBoundary() throws {
    let midnight = try Date("2026-01-01T00:00:00Z", strategy: .iso8601)
    let before = UTCClock(at: midnight.addingTimeInterval(-0.25))
    #expect(before.title == "23:59 UTC")
    #expect(before.nextMinute == midnight)

    let after = UTCClock(at: midnight)
    #expect(after.title == "00:00 UTC")
    #expect(after.nextMinute == midnight.addingTimeInterval(60))
}
