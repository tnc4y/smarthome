import SwiftUI

struct AutomationsView: View {
    @Environment(HomeViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            List(viewModel.automations) { automation in
                AutomationRowView(automation: automation) {
                    viewModel.toggleAutomation(automation)
                }
            }
            .navigationTitle("Otomasyonlar")
        }
    }
}

private struct AutomationRowView: View {
    let automation: Automation
    let onToggle: () -> Void

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: automation.triggerType.rawValue)
                .font(.title2)
                .foregroundStyle(.orange)
                .frame(width: 44, height: 44)
                .background(Color.orange.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(automation.name)
                    .font(.headline)
                HStack(spacing: 4) {
                    Text(automation.triggerType.displayName)
                    if !automation.triggerValue.isEmpty {
                        Text("· \(automation.triggerValue)")
                    }
                }
                .font(.caption)
                .foregroundStyle(.secondary)
            }

            Spacer()

            Toggle("", isOn: Binding(get: { automation.isEnabled }, set: { _ in onToggle() }))
                .labelsHidden()
                .tint(.orange)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    AutomationsView()
        .environment(HomeViewModel())
}
