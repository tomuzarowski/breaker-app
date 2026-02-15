import SwiftUI
import Combine
import AppKit

@MainActor
final class TimerViewModel: ObservableObject {
    // MARK: - Published State
    @Published var status: TimerStatus = .idle
    @Published var selectedPreset: Int? = 20 // minutes
    @Published var remainingTime: TimeInterval = 20 * 60
    @Published var customHours: Int = 0
    @Published var customMinutes: Int = 0

    // MARK: - Computed Properties
    var selectedDuration: TimeInterval {
        if let preset = selectedPreset {
            return TimeInterval(preset * 60)
        }
        return TimeInterval(customHours * 3600 + customMinutes * 60)
    }

    var formattedTime: String {
        Self.format(time: remainingTime, showHours: selectedDuration >= 3600)
    }

    static func format(time: TimeInterval, showHours: Bool = false) -> String {
        let total = Int(ceil(time))
        if showHours {
            let h = total / 3600
            let m = (total % 3600) / 60
            let s = total % 60
            if h > 0 {
                return String(format: "%02d:%02d:%02d", h, m, s)
            }
            return String(format: "%02d:%02d", m, s)
        }
        let m = total / 60
        let s = total % 60
        return String(format: "%02d:%02d", m, s)
    }

    var elapsedFraction: Double {
        guard selectedDuration > 0 else { return 0 }
        return 1.0 - (remainingTime / selectedDuration)
    }

    var dotDiameter: CGFloat {
        DS.Sizing.dotMin + (DS.Sizing.dotMax - DS.Sizing.dotMin) * elapsedFraction
    }

    var dotOpacity: Double {
        1.0 - 0.58 * elapsedFraction
    }

    var canStart: Bool {
        selectedDuration > 0
    }

    var isCustomSelected: Bool {
        selectedPreset == nil
    }

    // MARK: - Timer State
    private var timerCancellable: AnyCancellable?
    private var startDate: Date?
    private var elapsedBeforePause: TimeInterval = 0
    private var totalDuration: TimeInterval = 0

    // MARK: - Actions
    func selectPreset(_ minutes: Int) {
        guard status == .idle || status == .finished else { return }
        selectedPreset = minutes
        customHours = 0
        customMinutes = 0
        remainingTime = TimeInterval(minutes * 60)
        if status == .finished { status = .idle }
    }

    func selectCustom() {
        guard status == .idle || status == .finished else { return }
        selectedPreset = nil
        remainingTime = selectedDuration
        if status == .finished { status = .idle }
    }

    func setCustomTime(hours: Int, minutes: Int) {
        guard status == .idle || status == .finished else { return }
        let h = max(hours, 0)
        let m = max(minutes, 0)
        customHours = h
        customMinutes = m
        selectedPreset = nil
        remainingTime = TimeInterval(h * 3600 + m * 60)
        if status == .finished { status = .idle }
    }

    func start() {
        guard canStart else { return }
        status = .running
        totalDuration = selectedDuration
        elapsedBeforePause = 0
        startDate = Date()
        startTicking()
    }

    func pause() {
        status = .paused
        if let startDate {
            elapsedBeforePause += Date().timeIntervalSince(startDate)
        }
        startDate = nil
        timerCancellable?.cancel()
        timerCancellable = nil
    }

    func resume() {
        status = .running
        startDate = Date()
        startTicking()
    }

    func togglePlayPause() {
        switch status {
        case .idle, .finished:
            start()
        case .running:
            pause()
        case .paused:
            resume()
        }
    }

    func reset() {
        timerCancellable?.cancel()
        timerCancellable = nil
        startDate = nil
        elapsedBeforePause = 0
        status = .idle
        remainingTime = selectedDuration
    }

    // MARK: - Private
    private func startTicking() {
        timerCancellable = Timer.publish(every: 0.1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }

    private func tick() {
        var elapsed = elapsedBeforePause
        if let startDate {
            elapsed += Date().timeIntervalSince(startDate)
        }
        let remaining = max(totalDuration - elapsed, 0)
        remainingTime = remaining

        if remaining <= 0 {
            timerCancellable?.cancel()
            timerCancellable = nil
            status = .finished
            playFinishAlert()
        }
    }

    private func playFinishAlert() {
        NSApp.activate(ignoringOtherApps: true)

        guard let sound = NSSound(named: "Glass") else { return }
        for i in 0..<3 {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 1.0) {
                sound.stop()
                sound.play()
            }
        }
    }
}
