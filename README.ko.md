# iOS 용 바디핏 SDK

[English](README.md)

바디핏을 찾고, 블루투스로 체성분을 측정하고, 저장한 결과를 다시 계산합니다.

## 요구 사항

- iOS 15 이상, iPhone 과 iPad. Mac Catalyst 는 지원하지 않습니다.
- 실제 기기. iOS 시뮬레이터에는 블루투스가 없어서, 시뮬레이터에서는 찾기와 측정이
  `BodyfitError.bluetoothOff` 를 던집니다.

## 설치

### Swift Package Manager

1. Xcode 에서 File > Add Package Dependencies 를 고릅니다.
2. 패키지 주소를 넣습니다: `https://github.com/BfitAppCoach/bodyfit-sdk-ios`
3. Bodyfit 라이브러리를 앱 타깃에 추가합니다.

`Package.swift` 파일로 의존성을 관리한다면 거기에 패키지를 추가합니다.

```swift
dependencies: [
    .package(url: "https://github.com/BfitAppCoach/bodyfit-sdk-ios", from: "1.0.1")
]
```

### 직접 설치

1. [최신 릴리스](https://github.com/BfitAppCoach/bodyfit-sdk-ios/releases/latest)에서 `Bodyfit.xcframework.zip` 을 받아 압축을 풉니다.
2. `Bodyfit.xcframework` 를 Xcode 프로젝트에 끌어다 놓습니다.
3. 앱 타깃의 General 탭에서 Frameworks, Libraries, and Embedded Content 아래의 Bodyfit 을
   **Embed & Sign** 으로 설정합니다.

## 앱 설정

앱의 Info.plist 에 `NSBluetoothAlwaysUsageDescription` 키를 넣고, 앱이 블루투스를 왜 쓰는지 알려 주는
문장을 적습니다.

새 Xcode 프로젝트에는 Info.plist 파일이 없습니다. 앱 타깃의 Info 탭에 키를 넣으세요. 그곳에서는
"Privacy - Bluetooth Always Usage Description" 으로 보입니다. 이 키가 없으면 앱이 처음 바디핏을 찾거나
측정할 때 iOS 가 앱을 종료합니다.

## 빠른 시작

사용자가 바디핏에 올라서기 전에 `measure` 를 호출합니다.

```swift
import Bodyfit

// 앱 전체에서 Bodyfit 을 하나만 만들어 계속 씁니다.
let bodyfit = Bodyfit()

func quickStart() async throws {
    // 바디핏을 찾습니다. 찾기는 저절로 멈추지 않으므로 30초가 지나면 그만둡니다.
    let scanTask = Task { () -> FoundScale? in
        for try await scale in bodyfit.scan() {
            return scale  // 반복문을 빠져나오면 찾기를 멈춥니다.
        }
        return nil  // 30초가 지나 찾기가 취소되었습니다.
    }
    let timeoutTask = Task {
        try await Task.sleep(nanoseconds: 30_000_000_000)
        scanTask.cancel()
    }
    let found = try await scanTask.value
    timeoutTask.cancel()

    guard let scale = found else {
        print("바디핏을 찾지 못했습니다. 바디핏에 올라서서 켜 주세요.")
        return
    }

    // 사용자를 측정합니다.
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
            print(record.weightKg, error)  // error 가 체성분이 없는 이유를 알려 줍니다.
            save(record)
        @unknown default:
            break
        }
    }
}
```

## 문서

- [안내 글(한국어)](https://bfitappcoach.github.io/bodyfit-sdk-ios/documentation/bodyfit/bodyfit-ko)
- [안내 글과 API 문서(영어)](https://bfitappcoach.github.io/bodyfit-sdk-ios/documentation/bodyfit)

## 라이선스

[LICENSE](LICENSE) 를 참고하세요.

## 문의

문의는 바디핏 담당자에게 연락해 주세요.
