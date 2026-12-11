# Bodyfit SDK for iOS

[한국어](README.ko.md)

Find Bodyfit scales, measure body composition over Bluetooth, and recalculate stored results.

## Requirements

- iOS 15 or later, on iPhone and iPad. Mac Catalyst isn't supported.
- A real device. The iOS Simulator has no Bluetooth, so scanning and measuring there throw
  `BodyfitError.bluetoothOff`.

## Installation

### Swift Package Manager

1. In Xcode, choose File > Add Package Dependencies.
2. Enter the package URL: `https://github.com/BfitAppCoach/bodyfit-sdk-ios`
3. Add the Bodyfit library to your app target.

If you manage dependencies in a `Package.swift` file, add the package there instead:

```swift
dependencies: [
    .package(url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios", from: "1.0.0")
]
```

### Manual installation

1. Download `Bodyfit.xcframework.zip` from the [latest release](https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/latest) and unzip it.
2. Drag `Bodyfit.xcframework` into your Xcode project.
3. In your app target's General tab, under Frameworks, Libraries, and Embedded Content,
   set Bodyfit to **Embed & Sign**.

## App setup

Add the `NSBluetoothAlwaysUsageDescription` key to your app's Info.plist, with a sentence that tells the
person why your app needs Bluetooth.

New Xcode projects don't have an Info.plist file. Add the key in your app target's Info tab, where it's
listed as "Privacy - Bluetooth Always Usage Description". Without the key, iOS ends your app the first time it
scans or measures.

## Quick start

Call `measure` before the person steps on the scale.

```swift
import Bodyfit

// Create one Bodyfit for your whole app, and keep it.
let bodyfit = Bodyfit()

func quickStart() async throws {
    // Find a scale. Scanning doesn't stop by itself, so give up after 30 seconds.
    let scanTask = Task { () -> FoundScale? in
        for try await scale in bodyfit.scan() {
            return scale  // Leaving the loop stops scanning.
        }
        return nil  // The scan was cancelled after 30 seconds.
    }
    let timeoutTask = Task {
        try await Task.sleep(nanoseconds: 30_000_000_000)
        scanTask.cancel()
    }
    let found = try await scanTask.value
    timeoutTask.cancel()

    guard let scale = found else {
        print("No scale found. Step on the scale to turn it on.")
        return
    }

    // Measure a person.
    let profile = Profile(heightCm: 172, age: 35, sex: .male)

    for try await event in bodyfit.measure(scaleID: scale.scaleID, profile: profile) {
        switch event {
        case .phase(let phase):
            print(phase)
        case .weight(let kg, _):
            print(kg)
        case .done(let result, let record):
            print(result)
            save(record)
        case .rejected(let error, let record):
            print(record.weightKg, error)  // error tells why body composition is missing.
            save(record)
        @unknown default:
            break
        }
    }
}
```

## Documentation

Guides and the API reference: <https://bfitappcoach.github.io/bodyfit-sdk-ios/documentation/bodyfit>

## License

See [LICENSE](LICENSE).

## Support

For support, contact your Bodyfit representative.
