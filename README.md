# whale-erp-pickup-app

웨일ERP 픽업오더 고객 앱 (Flutter, Android · iOS).

- 계획: 명세 보관소 「WHALE ERP PICKUP」
- 화면 퍼블리싱: [whale-erp-pickup-app-pub](https://github.com/nalpari/whale-erp-pickup-app-pub)
- 진행 현황: [docs/progress.md](docs/progress.md)
- 개발 규칙 · 명령: [CLAUDE.md](CLAUDE.md)

## 실행과 빌드

```bash
flutter pub get
flutter run
```

```bash
flutter build apk --release
```

```bash
flutter build ios --simulator
```

iOS 빌드에는 Xcode와 CocoaPods가 필요합니다.

### 빌드된 APK 위치

`flutter build apk --debug`는 debug APK를, `flutter build apk --release`는 release APK를 만듭니다. 파일은 프로젝트 루트 기준으로 아래 경로에 생깁니다. 경로는 플랫폼과 상관없이 같고 구분자만 다릅니다.

| 플랫폼 | debug APK | release APK |
| --- | --- | --- |
| macOS | `build/app/outputs/flutter-apk/app-debug.apk` | `build/app/outputs/flutter-apk/app-release.apk` |
| Linux | `build/app/outputs/flutter-apk/app-debug.apk` | `build/app/outputs/flutter-apk/app-release.apk` |
| Windows | `build\app\outputs\flutter-apk\app-debug.apk` | `build\app\outputs\flutter-apk\app-release.apk` |

같은 폴더에 체크섬 파일(`.apk.sha1`)도 함께 생깁니다. `flutter run`도 debug APK를 같은 경로에 다시 빌드해서 덮어씁니다.

`android/key.properties`(저장소에 넣지 않음, 형식은 `android/key.properties.example`)가 없으면 release APK는 debug 키로 서명되고 빌드할 때 경고가 나옵니다. 스토어에 올릴 수 없는 빌드입니다.

검사와 테스트:

```bash
flutter analyze
flutter test
```
