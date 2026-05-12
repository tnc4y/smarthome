import SwiftUI

struct DeviceCardView: View {
    let device: Device
    let onToggle: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: device.type.rawValue)
                    .font(.title2)
                    .foregroundStyle(device.isOn ? device.type.color : .secondary)
                Spacer()
                Toggle("", isOn: Binding(get: { device.isOn }, set: { _ in onToggle() }))
                    .labelsHidden()
                    .tint(device.type.color)
            }

            Spacer()

            Text(device.name)
                .font(.callout)
                .fontWeight(.medium)
                .lineLimit(1)

            Text(device.type.displayName)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(height: 120)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(device.isOn ? device.type.color.opacity(0.12) : Color(.systemGray6))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .strokeBorder(device.isOn ? device.type.color.opacity(0.3) : .clear, lineWidth: 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 16))
        .onTapGesture { onToggle() }
    }
}
