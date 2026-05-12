import SwiftUI

struct RoomsView: View {
    @Environment(HomeViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            List(viewModel.rooms) { room in
                NavigationLink {
                    RoomDetailView(room: room)
                } label: {
                    RoomRowView(
                        room: room,
                        deviceCount: viewModel.devices(for: room).count,
                        activeCount: viewModel.devices(for: room).filter(\.isOn).count
                    )
                }
            }
            .navigationTitle("Odalar")
        }
    }
}

private struct RoomRowView: View {
    let room: Room
    let deviceCount: Int
    let activeCount: Int

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: room.icon)
                .font(.title2)
                .foregroundStyle(.blue)
                .frame(width: 44, height: 44)
                .background(Color.blue.opacity(0.1))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 4) {
                Text(room.name)
                    .font(.headline)
                Text("\(deviceCount) cihaz · \(activeCount) aktif")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    RoomsView()
        .environment(HomeViewModel())
}
