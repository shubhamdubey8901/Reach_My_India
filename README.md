# ReachMyIndia (RMI)

ReachMyIndia (RMI) is a Flutter-based mobile platform that empowers urban and rural entrepreneurs to deliver essential business services to citizens across India. The app is designed to bridge the digital divide and provide access to services in remote and underserved areas.

## 🚀 Features
- User authentication and profile management
- Location-based service delivery
- Digital Agreement Signing service - Implemented
- Integration with PayU payment gateway
- Push notifications and alerts

## 🛠️ Setup Instructions
- Java Version 17

### Prerequisites
- Flutter SDK (= 3.5.3)
- Android Studio or VS Code

### Installation
```bash
git clone https://github.com/appdevdeepak2024/reachmyindia_repo
cd reachmyindia
flutter pub get
```

### Run the App
```bash
flutter run
```
### To generate build
```When trying to generate build, In android/app/build.gradle,
Comment:  implementation 'io.flutter:flutter_embedding_debug:1.0.0'(Keep this uncomment while debugging)
Uncomment : implementation 'io.flutter:flutter_embedding_release:1.0.0'"
```
```Staging : 
flutter build apk --no-tree-shake-icons --target=lib/main_stg.dart
```
```Staging : 
flutter build apk --no-tree-shake-icons --target=lib/main_prod.dart
```

## To generate freezed model
## (flutter pub run build_runner build --delete-conflicting-outputs)

## 📋 Usage Guide
- Configure Firebase in `android/app/google-services.json`

## 📱 Platforms Supported
- Android
