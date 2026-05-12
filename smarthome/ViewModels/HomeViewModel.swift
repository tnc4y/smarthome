import Foundation
import Observation

@Observable
class HomeViewModel {
    var rooms: [Room] = []
    var devices: [Device] = []
    var automations: [Automation] = []

    init() {
        setupSampleData()
    }

    private func setupSampleData() {
        let salon = Room(name: "Salon", icon: "sofa.fill")
        let yatak = Room(name: "Yatak Odası", icon: "bed.double.fill")
        let mutfak = Room(name: "Mutfak", icon: "fork.knife")
        let banyo = Room(name: "Banyo", icon: "shower.fill")

        rooms = [salon, yatak, mutfak, banyo]

        devices = [
            Device(name: "Ana Işık", type: .light, roomID: salon.id, isOn: true, value: 0.8),
            Device(name: "TV Arkası Işık", type: .light, roomID: salon.id, isOn: false, value: 0.5),
            Device(name: "Termostat", type: .thermostat, roomID: salon.id, isOn: true, value: 0.65),
            Device(name: "Akıllı Kilit", type: .lock, roomID: salon.id, isOn: false),
            Device(name: "Hoparlör", type: .speaker, roomID: salon.id, isOn: false, value: 0.4),
            Device(name: "Yatak Odası Işık", type: .light, roomID: yatak.id, isOn: false, value: 0.3),
            Device(name: "Gece Lambası", type: .light, roomID: yatak.id, isOn: true, value: 0.2),
            Device(name: "Klima", type: .fan, roomID: yatak.id, isOn: true, value: 0.6),
            Device(name: "Güvenlik Kamerası", type: .camera, roomID: mutfak.id, isOn: true),
            Device(name: "Mutfak Işığı", type: .light, roomID: mutfak.id, isOn: true, value: 1.0),
            Device(name: "Banyo Işığı", type: .light, roomID: banyo.id, isOn: false, value: 0.7),
        ]

        automations = [
            Automation(name: "Sabah Rutini", triggerType: .time, triggerValue: "07:00", isEnabled: true),
            Automation(name: "Gece Modu", triggerType: .sunset, triggerValue: "", isEnabled: true),
            Automation(name: "Eve Dönüş", triggerType: .location, triggerValue: "500m", isEnabled: false),
            Automation(name: "Uyku Modu", triggerType: .time, triggerValue: "23:00", isEnabled: true),
        ]
    }

    func devices(for room: Room) -> [Device] {
        devices.filter { $0.roomID == room.id }
    }

    func toggleDevice(_ device: Device) {
        guard let index = devices.firstIndex(where: { $0.id == device.id }) else { return }
        devices[index].isOn.toggle()
    }

    func updateDeviceValue(_ device: Device, value: Double) {
        guard let index = devices.firstIndex(where: { $0.id == device.id }) else { return }
        devices[index].value = value
    }

    func toggleAutomation(_ automation: Automation) {
        guard let index = automations.firstIndex(where: { $0.id == automation.id }) else { return }
        automations[index].isEnabled.toggle()
    }

    var activeDeviceCount: Int {
        devices.filter(\.isOn).count
    }

    var activeAutomationCount: Int {
        automations.filter(\.isEnabled).count
    }
}
