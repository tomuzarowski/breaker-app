import XCTest
@testable import Breaker

@MainActor
final class TimerViewModelTests: XCTestCase {

    func testInitialState() {
        let vm = TimerViewModel()
        XCTAssertEqual(vm.status, .idle)
        XCTAssertEqual(vm.selectedPreset, 20)
        XCTAssertEqual(vm.remainingTime, 20 * 60)
        XCTAssertTrue(vm.canStart)
    }

    func testSelectPreset() {
        let vm = TimerViewModel()
        vm.selectPreset(40)
        XCTAssertEqual(vm.selectedPreset, 40)
        XCTAssertEqual(vm.remainingTime, 40 * 60)
    }

    func testSelectPresetIgnoredWhileRunning() {
        let vm = TimerViewModel()
        vm.start()
        vm.selectPreset(60)
        XCTAssertEqual(vm.selectedPreset, 20) // unchanged
    }

    func testSetCustomTime() {
        let vm = TimerViewModel()
        vm.setCustomTime(hours: 1, minutes: 30)
        XCTAssertNil(vm.selectedPreset)
        XCTAssertEqual(vm.customHours, 1)
        XCTAssertEqual(vm.customMinutes, 30)
        XCTAssertEqual(vm.remainingTime, 90 * 60)
    }

    func testSetCustomTimeClampsValues() {
        let vm = TimerViewModel()
        // Over max (120 min): should be rejected
        vm.setCustomTime(hours: 2, minutes: 30)
        // Should keep previous values since 150 min > 120 min
        XCTAssertEqual(vm.selectedPreset, 20)
    }

    func testStartChangesStatus() {
        let vm = TimerViewModel()
        vm.start()
        XCTAssertEqual(vm.status, .running)
    }

    func testPauseChangesStatus() {
        let vm = TimerViewModel()
        vm.start()
        vm.pause()
        XCTAssertEqual(vm.status, .paused)
    }

    func testResetRestoresIdleState() {
        let vm = TimerViewModel()
        vm.selectPreset(40)
        vm.start()
        vm.reset()
        XCTAssertEqual(vm.status, .idle)
        XCTAssertEqual(vm.remainingTime, 40 * 60)
    }

    func testElapsedFractionStartsAtZero() {
        let vm = TimerViewModel()
        XCTAssertEqual(vm.elapsedFraction, 0, accuracy: 0.001)
    }

    func testDotDiameterAtStart() {
        let vm = TimerViewModel()
        XCTAssertEqual(vm.dotDiameter, DS.Sizing.dotMin, accuracy: 0.1)
    }

    func testDotOpacityAtStart() {
        let vm = TimerViewModel()
        XCTAssertEqual(vm.dotOpacity, 1.0, accuracy: 0.01)
    }

    func testTogglePlayPauseFromIdle() {
        let vm = TimerViewModel()
        vm.togglePlayPause()
        XCTAssertEqual(vm.status, .running)
    }

    func testTogglePlayPauseFromRunning() {
        let vm = TimerViewModel()
        vm.togglePlayPause()
        vm.togglePlayPause()
        XCTAssertEqual(vm.status, .paused)
    }

    func testTogglePlayPauseFromPaused() {
        let vm = TimerViewModel()
        vm.start()
        vm.pause()
        vm.togglePlayPause()
        XCTAssertEqual(vm.status, .running)
    }
}
