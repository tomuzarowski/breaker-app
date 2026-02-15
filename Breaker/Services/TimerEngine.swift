import Foundation
import Combine

@MainActor
final class TimerEngine {
    var onTick: ((TimeInterval) -> Void)?
    var onFinish: (() -> Void)?

    private var totalDuration: TimeInterval = 0
    private var startDate: Date?
    private var elapsedBeforePause: TimeInterval = 0
    private var cancellable: AnyCancellable?

    func start(duration: TimeInterval) {
        totalDuration = duration
        elapsedBeforePause = 0
        startDate = Date()
        startTicking()
    }

    func pause() {
        guard let startDate else { return }
        elapsedBeforePause += Date().timeIntervalSince(startDate)
        self.startDate = nil
        cancellable?.cancel()
        cancellable = nil
    }

    func resume() {
        startDate = Date()
        startTicking()
    }

    func stop() {
        cancellable?.cancel()
        cancellable = nil
        startDate = nil
        elapsedBeforePause = 0
    }

    private func startTicking() {
        cancellable = Timer.publish(every: 0.1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.tick()
            }
    }

    private func tick() {
        let elapsed = currentElapsed()
        let remaining = max(totalDuration - elapsed, 0)

        if remaining <= 0 {
            cancellable?.cancel()
            cancellable = nil
            onTick?(0)
            onFinish?()
        } else {
            onTick?(remaining)
        }
    }

    private func currentElapsed() -> TimeInterval {
        guard let startDate else { return elapsedBeforePause }
        return elapsedBeforePause + Date().timeIntervalSince(startDate)
    }
}
