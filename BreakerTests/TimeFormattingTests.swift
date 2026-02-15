import XCTest
@testable import Breaker

final class TimeFormattingTests: XCTestCase {

    func testFormatZero() {
        XCTAssertEqual(TimerViewModel.format(time: 0), "00:00")
    }

    func testFormat20Minutes() {
        XCTAssertEqual(TimerViewModel.format(time: 20 * 60), "20:00")
    }

    func testFormat1Hour() {
        XCTAssertEqual(TimerViewModel.format(time: 60 * 60), "60:00")
    }

    func testFormat90Seconds() {
        XCTAssertEqual(TimerViewModel.format(time: 90), "01:30")
    }

    func testFormatFractionalSecondRoundsUp() {
        // 59.1 seconds should display as 01:00 (ceil to 60)
        XCTAssertEqual(TimerViewModel.format(time: 59.1), "01:00")
    }

    func testFormat59Seconds() {
        XCTAssertEqual(TimerViewModel.format(time: 59), "00:59")
    }

    func testFormat1Second() {
        XCTAssertEqual(TimerViewModel.format(time: 1), "00:01")
    }

    func testFormatSmallFraction() {
        // 0.5 seconds should ceil to 1
        XCTAssertEqual(TimerViewModel.format(time: 0.5), "00:01")
    }

    func testFormat25Minutes30Seconds() {
        XCTAssertEqual(TimerViewModel.format(time: 25 * 60 + 30), "25:30")
    }
}
