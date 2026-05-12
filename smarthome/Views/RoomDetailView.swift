import SwiftUI

struct RoomDetailView: View {
    @Environment(HomeViewModel.self) private var viewModel
    let room: Room

    private let columns = [GridItem(.flexible()), GridItem(.flexible())]

    private var devices: [Device] {
        viewModel.devices(for: room)
    }

    var body: some View {
        ScrollView {
            if devices.isEmpty {
                ContentUnavailableView(
                    "Cihaz Yok",
                    systemImage: "wifi.slash",
                    description: Text("Bu odada henüz cihaz bulunmuyor")
                )
                .padding(.top, 60)
            } else {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(devices) { device in
                        DeviceCardView(device: device) {
                            viewModel.toggleDevice(device)
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle(room.name)
        .navigationBarTitleDisplayMode(.large)
    }
}
