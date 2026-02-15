import SwiftUI

struct PresetButton: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(isSelected ? .white : DS.Colors.primaryText)
                .frame(width: DS.Sizing.presetWidth, height: DS.Sizing.presetHeight)
                .background(isSelected ? DS.Colors.greenAccent : DS.Colors.grayFill)
                .clipShape(RoundedRectangle(cornerRadius: DS.Radii.preset))
                .overlay(
                    RoundedRectangle(cornerRadius: DS.Radii.preset)
                        .stroke(isSelected ? DS.Colors.greenBorder : .clear, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
