import SwiftUI

struct TransportControls: View {
    let status: TimerStatus
    let canStart: Bool
    let onPlayPause: () -> Void
    let onReset: () -> Void

    var showReset: Bool {
        status != .idle
    }

    var body: some View {
        HStack(spacing: 20) {
            // Reset button
            if showReset {
                Button(action: onReset) {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(DS.Colors.secondaryText)
                        .frame(width: DS.Sizing.resetButton, height: DS.Sizing.resetButton)
                        .background(DS.Colors.grayFill)
                        .clipShape(Circle())
                }
                .buttonStyle(.plain)
            }

            // Play/Pause button
            Button(action: onPlayPause) {
                Image(systemName: playPauseIcon)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: DS.Sizing.playButton, height: DS.Sizing.playButton)
                    .background(DS.Colors.greenAccent)
                    .clipShape(Circle())
                    .shadow(color: DS.Colors.greenAccent.opacity(0.4), radius: DS.Shadows.playButtonBlur, y: 4)
            }
            .buttonStyle(.plain)
            .disabled(!canStart && status == .idle)
        }
    }

    private var playPauseIcon: String {
        switch status {
        case .running:
            return "pause.fill"
        default:
            return "play.fill"
        }
    }
}
