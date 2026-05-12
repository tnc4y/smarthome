import SwiftUI

struct DashboardView: View {
    @Environment(HomeViewModel.self) private var viewModel

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    summarySection
                    devicesSection
                }
                .padding()
            }
            .navigationTitle("Akıllı Ev")
        }
    }

    private var summarySection: some View {
        HStack(spacing: 12) {
            SummaryCard(title: "Aktif Cihaz", value: "\(viewModel.activeDeviceCount)", icon: "power", color: .blue)
            SummaryCard(title: "Otomasyon", value: "\(viewModel.activeAutomationCount)", icon: "bolt.fill", color: .orange)
            SummaryCard(title: "Oda", value: "\(viewModel.rooms.count)", icon: "house.fill", color: .green)
        }
    }

    private var devicesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Tüm Cihazlar")
                .font(.title3)
                .fontWeight(.bold)

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(viewModel.devices) { device in
                    DeviceCardView(device: device) {
                        viewModel.toggleDevice(device)
                    }
                }
            }
        }
    }
}

private struct SummaryCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(color)
            Text(value)
                .font(.title)
                .fontWeight(.bold)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(color.opacity(0.1))
        )
    }
}

#Preview {
    DashboardView()
        .environment(HomeViewModel())
}
