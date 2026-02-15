import SwiftUI

struct TimerScreen: View {
    @StateObject private var viewModel = TimerViewModel()

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [DS.Colors.gradientTop, DS.Colors.gradientBottom],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    Text("Breaker")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(DS.Colors.primaryText)
                        .padding(.top, 16)

                    // Preset buttons
                    presetSection

                    // Custom time
                    if viewModel.isCustomSelected {
                        CustomTimePicker(viewModel: viewModel)
                            .disabled(viewModel.status == .running || viewModel.status == .paused)
                    }

                    // Timer card
                    timerCard

                    // Transport controls
                    TransportControls(
                        status: viewModel.status,
                        canStart: viewModel.canStart,
                        onPlayPause: viewModel.togglePlayPause,
                        onReset: viewModel.reset
                    )
                    .padding(.top, 4)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
    }

    // MARK: - Preset Section
    private var presetSection: some View {
        HStack(spacing: 12) {
            ForEach(TimerConfig.presets, id: \.self) { minutes in
                PresetButton(
                    label: "\(minutes) min",
                    isSelected: viewModel.selectedPreset == minutes,
                    action: { viewModel.selectPreset(minutes) }
                )
            }

            PresetButton(
                label: "Custom",
                isSelected: viewModel.isCustomSelected,
                action: viewModel.selectCustom
            )
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .frame(maxWidth: .infinity)
        .background(DS.Colors.cardFill)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radii.section))
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radii.section)
                .stroke(DS.Colors.cardBorder, lineWidth: 1)
        )
    }

    // MARK: - Timer Card
    private var timerCard: some View {
        VStack(spacing: 0) {
            ProgressCircleView(
                elapsedFraction: viewModel.elapsedFraction,
                dotDiameter: viewModel.dotDiameter,
                dotOpacity: viewModel.dotOpacity,
                formattedTime: viewModel.formattedTime,
                isFinished: viewModel.status == .finished
            )
            .padding(.vertical, 32)
        }
        .animation(.easeInOut(duration: 0.4), value: viewModel.status == .finished)
        .frame(maxWidth: .infinity)
        .background(DS.Colors.cardFill)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radii.timerCard))
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radii.timerCard)
                .stroke(DS.Colors.cardBorder, lineWidth: 1)
        )
    }
}

#Preview {
    TimerScreen()
}
