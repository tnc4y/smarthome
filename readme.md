# Akıllı Ev

SwiftUI ile geliştirilmiş akıllı ev yönetim uygulaması. Evdeki cihazları, odaları ve otomasyonları tek bir ekrandan yönetmeyi sağlar.

## Özellikler

- **Dashboard** — Aktif cihaz, otomasyon ve oda sayısını özetleyen kart görünümü; tüm cihazlara hızlı erişim
- **Odalar** — Odaları listeler, her odadaki toplam ve aktif cihaz sayısını gösterir; odaya tıklayınca o odanın cihazları açılır
- **Otomasyonlar** — Zaman, gün batımı veya konum tetikleyicili kurallar; toggle ile etkinleştirme/devre dışı bırakma

## Cihaz Tipleri

| Tip | Simge |
|-----|-------|
| Işık | `lightbulb.fill` |
| Termostat | `thermometer` |
| Kilit | `lock.fill` |
| Fan / Klima | `fan.fill` |
| Kamera | `camera.fill` |
| Hoparlör | `speaker.wave.2.fill` |

## Mimari

**MVVM** — `@Observable` (iOS 17+)

```
smarthome/
├── Models/
│   ├── Device.swift       # DeviceType enum + Device struct
│   ├── Room.swift
│   └── Automation.swift   # TriggerType enum + Automation struct
├── ViewModels/
│   └── HomeViewModel.swift  # Tüm state, toggle ve filtre fonksiyonları
└── Views/
    ├── DashboardView.swift
    ├── RoomsView.swift
    ├── RoomDetailView.swift
    ├── DeviceCardView.swift
    └── AutomationsView.swift
```

## Gereksinimler

- Xcode 16+
- iOS 17+
- Swift 5.9+

## Çalıştırma

1. `smarthome.xcodeproj` dosyasını Xcode ile aç
2. Simülatör veya fiziksel cihaz seç
3. `Cmd + R`
