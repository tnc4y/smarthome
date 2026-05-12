import SwiftUI

enum DeviceType: String, CaseIterable {
    case light = "lightbulb.fill"
    case thermostat = "thermometer"
    case lock = "lock.fill"
    case fan = "fan.fill"
    case camera = "camera.fill"
    case speaker = "speaker.wave.2.fill"

    var displayName: String {
        switch self {
        case .light: "Işık"
        case .thermostat: "Termostat"
        case .lock: "Kilit"
        case .fan: "Fan"
        case .camera: "Kamera"
        case .speaker: "Hoparlör"
        }
    }

    var color: Color {
        switch self {
        case .light: .yellow
        case .thermostat: .orange
        case .lock: .red
        case .fan: .blue
        case .camera: .purple
        case .speaker: .green
        }
    }
}

struct Device: Identifiable {
    let id: UUID
    var name: String
    var type: DeviceType
    var roomID: UUID
    var isOn: Bool
    var value: Double

    init(id: UUID = UUID(), name: String, type: DeviceType, roomID: UUID, isOn: Bool = false, value: Double = 0.5) {
        self.id = id
        self.name = name
        self.type = type
        self.roomID = roomID
        self.isOn = isOn
        self.value = value
    }
}
