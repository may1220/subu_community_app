# SuBuu Community


## Build bundle
### Upload to playstore with `--flavor prod`

### Dev
```
flutter build appbundle --target-platform android-arm,android-arm64,android-x64 --flavor dev -t lib/main_dev.dart
```
### Staging
```
flutter build appbundle --target-platform android-arm,android-arm64,android-x64 --flavor staging -t lib/main_staging.dart
```
### Production
```
flutter build appbundle --target-platform android-arm,android-arm64,android-x64 --flavor prod -t lib/main_prod.dart
```

## Build release apk
### Dev
```
flutter build apk --split-per-abi --flavor dev -t lib/main_dev.dart
```
### Staging
```
flutter build apk --split-per-abi --flavor staging -t lib/main_staging.dart
```
### Prod
```
flutter build apk --split-per-abi --flavor prod -t lib/main_prod.dart
```


## Easy Localization
```
flutter pub run easy_localization:generate -S "assets/lang" -O "lib/lang"
```
```
flutter pub run easy_localization:generate -S "assets/lang" -O "lib/lang" -o locale_keys.g.dart -f keys
```

## version check
adb shell dumpsys package com.tunyat.subuu.community | findstr version