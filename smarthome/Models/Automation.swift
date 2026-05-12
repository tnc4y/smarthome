import Foundation

enum TriggerType: String, CaseIterable {
    case time = "clock"
    case sunset = "sunset.fill"
    case sunrise = "sunrise.fill"
    case location = "location.fill"

    var displayName: String {
        switch self {
        case .time: "Saat"
        case .sunset: "Gün Batımı"
        case .sunrise: "Gün Doğumu"
        case .location: "Konum"
        }
    }
}

struct Automation: Identifiable {
    let id: UUID
    var name: String
    var triggerType: TriggerType
    var triggerValue: String
    var isEnabled: Bool

    init(id: UUID = UUID(), name: String, triggerType: TriggerType, triggerValue: String, isEnabled: Bool = true) {
        self.id = id
        self.name = name
        self.triggerType = triggerType
        self.triggerValue = triggerValue
        self.isEnabled = isEnabled
    }
}
