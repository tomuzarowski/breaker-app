import SwiftUI

struct CustomTimePicker: View {
    @ObservedObject var viewModel: TimerViewModel

    @State private var hoursText: String = "00"
    @State private var minutesText: String = "20"
    @FocusState private var hoursFocused: Bool
    @FocusState private var minutesFocused: Bool

    var body: some View {
        VStack(alignment: .center, spacing: 8) {
            Text("Custom time")
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(DS.Colors.mutedText)
                .frame(maxWidth: .infinity, alignment: .center)

            HStack(spacing: 8) {
                Spacer()

                timeBox(text: $hoursText, focused: $hoursFocused)

                Text(":")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Color(hex: "A1A1A8"))

                timeBox(text: $minutesText, focused: $minutesFocused)

                Spacer()
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 12)
        .background(DS.Colors.cardFill)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radii.section))
        .overlay(
            RoundedRectangle(cornerRadius: DS.Radii.section)
                .stroke(DS.Colors.cardBorder, lineWidth: 1)
        )
        .onChange(of: viewModel.selectedPreset) { _, newValue in
            if newValue != nil {
                hoursText = "00"
                minutesText = "00"
            }
        }
        .onChange(of: hoursFocused) { _, focused in
            if !focused { padField(&hoursText) }
        }
        .onChange(of: minutesFocused) { _, focused in
            if !focused { padField(&minutesText) }
        }
    }

    private func timeBox(text: Binding<String>, focused: FocusState<Bool>.Binding) -> some View {
        TextField("00", text: text)
            .focused(focused)
            .textFieldStyle(.plain)
            .multilineTextAlignment(.center)
            .font(.system(size: 24, weight: .bold))
            .foregroundStyle(DS.Colors.primaryText)
            .frame(width: 72, height: 36)
            .background(DS.Colors.grayFill)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(DS.Colors.cardBorder, lineWidth: 1)
            )
            .onChange(of: text.wrappedValue) { _, newValue in
                let filtered = String(newValue.filter(\.isNumber).prefix(2))
                if filtered != newValue {
                    text.wrappedValue = filtered
                }
                commitTime()
            }
            .onSubmit {
                padField(&hoursText)
                padField(&minutesText)
            }
    }

    private func padField(_ field: inout String) {
        let value = Int(field) ?? 0
        field = String(format: "%02d", value)
        commitTime()
    }

    private func commitTime() {
        let h = Int(hoursText) ?? 0
        let m = Int(minutesText) ?? 0
        viewModel.setCustomTime(hours: h, minutes: m)
    }
}
