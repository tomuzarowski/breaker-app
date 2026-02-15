import SwiftUI

struct ProgressCircleView: View {
    let elapsedFraction: Double
    let dotDiameter: CGFloat
    let dotOpacity: Double
    let formattedTime: String
    var isFinished: Bool = false

    @State private var isPulsing = false

    var body: some View {
        VStack(spacing: 18) {
            // Progress circle with dot
            ZStack {
                Circle()
                    .fill(DS.Colors.progressCircleFill)
                    .frame(width: DS.Sizing.progressCircle, height: DS.Sizing.progressCircle)

                Circle()
                    .stroke(DS.Colors.grayFill, lineWidth: DS.Sizing.progressStroke)
                    .frame(width: DS.Sizing.progressCircle, height: DS.Sizing.progressCircle)

                Circle()
                    .trim(from: 0, to: elapsedFraction)
                    .stroke(
                        DS.Colors.greenAccent,
                        style: StrokeStyle(lineWidth: DS.Sizing.progressStroke, lineCap: .round)
                    )
                    .frame(width: DS.Sizing.progressCircle, height: DS.Sizing.progressCircle)
                    .rotationEffect(.degrees(-90))
                    .scaleEffect(isFinished && isPulsing ? 1.06 : 1.0)
                    .opacity(isFinished && isPulsing ? 0.7 : 1.0)

                ParticleView(
                    elapsedFraction: elapsedFraction,
                    centerDiameter: dotDiameter,
                    opacityMultiplier: dotOpacity,
                    isActive: !isFinished
                )
                .animation(.easeInOut(duration: 0.3), value: dotDiameter)

                if isFinished {
                    Text("Time's up!")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundStyle(DS.Colors.greenAccent)
                        .transition(.opacity)
                }
            }
            .animation(
                isFinished
                    ? .easeInOut(duration: 0.8).repeatForever(autoreverses: true)
                    : .default,
                value: isPulsing
            )
            .onChange(of: isFinished) { finished in
                isPulsing = finished
            }

            // Timer text below the circle
            Text(formattedTime)
                .font(.system(size: DS.Typography.timerSize, weight: .bold).monospacedDigit())
                .tracking(DS.Typography.timerLetterSpacing)
                .foregroundStyle(DS.Colors.primaryText)
        }
    }
}
