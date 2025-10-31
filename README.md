# Apple Ecosystem Starter

Complete Apple ecosystem integration with all major frameworks for iOS 18+ / macOS 15+.

## 🍎 Frameworks Included

### WidgetKit
- Home screen widgets
- Lock screen widgets
- Timeline providers
- Multiple sizes

### App Intents
- Siri shortcuts
- Spotlight integration
- App shortcuts
- Custom intents

### CloudKit
- Private database
- Public database
- Shared database
- Async/await API

### StoreKit 2
- Product loading
- Purchase handling
- Transaction verification
- Subscription management

### HealthKit
- Step count
- Heart rate
- Workout data
- Authorization

### MapKit
- Interactive maps
- Markers and annotations
- Location services
- Realistic elevation

### VisionKit
- Document scanning
- Text recognition
- Image analysis

## 📦 Installation

```swift
dependencies: [
    .package(url: "https://github.com/durellwilson/apple-ecosystem-starter.git", from: "1.0.0")
]
```

## 🚀 Quick Start

### Widgets

```swift
import WidgetKit

@main
struct MyWidgetBundle: WidgetBundle {
    var body: some Widget {
        AppWidget()
    }
}
```

### App Intents

```swift
import AppIntents

struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// Siri: "Quick action in MyApp"
```

### CloudKit

```swift
let service = CloudKitService()

// Save record
let record = CKRecord(recordType: "Item")
record["name"] = "Test"
try await service.save(record)

// Query records
let query = CKQuery(recordType: "Item", predicate: NSPredicate(value: true))
let records = try await service.query(query)
```

### StoreKit

```swift
let store = StoreKitService()

// Load products
let products = try await store.loadProducts(ids: ["com.app.premium"])

// Purchase
if let product = products.first {
    let transaction = try await store.purchase(product)
}
```

### HealthKit

```swift
let health = HealthKitService()

// Request permission
try await health.requestAuthorization()

// Fetch steps
let steps = try await health.fetchSteps(
    from: Date().addingTimeInterval(-86400),
    to: Date()
)
```

### MapKit

```swift
LocationMapView(
    coordinate: CLLocationCoordinate2D(
        latitude: 42.3314,
        longitude: -83.0458
    )
)
```

### VisionKit

```swift
@State private var scannedImages: [UIImage] = []

DocumentScannerView(scannedImages: $scannedImages)
```

## 🏗️ Architecture

### Actor-Based Services
All services use actors for thread safety:
- CloudKitService
- StoreKitService
- HealthKitService
- LocationService

### SwiftUI Integration
Native SwiftUI views:
- LocationMapView
- DocumentScannerView
- WidgetView

### Async/Await
Modern concurrency throughout:
```swift
Task {
    let data = try await service.fetch()
}
```

## 🎯 Use Cases

### Productivity App
- Widgets for quick access
- CloudKit sync
- Document scanning
- Siri shortcuts

### Health & Fitness
- HealthKit integration
- Workout tracking
- Location mapping
- Premium subscriptions

### Social App
- CloudKit sharing
- Location features
- In-app purchases
- App shortcuts

## 📱 Platform Support

- ✅ iOS 18+
- ✅ macOS 15+
- ✅ watchOS 11+
- ✅ tvOS 18+
- ✅ visionOS 2+

## 🎓 Best Practices

1. **Request permissions** before accessing sensitive data
2. **Handle errors** gracefully with try/catch
3. **Use actors** for thread-safe operations
4. **Test on device** for hardware features
5. **Follow HIG** for UI/UX

## 🔐 Privacy

Add to Info.plist:
```xml
<key>NSHealthShareUsageDescription</key>
<string>Access health data</string>

<key>NSLocationWhenInUseUsageDescription</key>
<string>Show your location</string>

<key>NSCameraUsageDescription</key>
<string>Scan documents</string>
```

## 🤝 Contributing

Built for Detroit's Swift community!

## 📝 License

MIT License

---

**Complete Apple ecosystem in one package** 🚀
