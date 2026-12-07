# Flutter Calculator

A simple calculator built with Flutter. It supports addition, subtraction,
multiplication, division, decimals, percentages, sign changes, and chained
calculations. The interface adapts to portrait and landscape layouts.

## Supported platforms

The project includes Flutter targets for Android, iOS, web, Linux, macOS, and
Windows. Building a native app requires the corresponding platform SDK; iOS and
macOS builds require macOS, while Windows builds require Windows.

## Develop and test

Install the Flutter stable SDK, then run:

```sh
flutter pub get
flutter analyze
flutter test
flutter run
```

Choose a connected device with `flutter devices`, then pass its id to
`flutter run -d <device-id>`.

## Build releases

Run the relevant command on a machine configured for that platform:

```sh
flutter build web --release --base-href /Flutter_Calculator/ --no-wasm-dry-run
flutter build linux --release
flutter build apk --release
flutter build appbundle --release
flutter build windows --release
flutter build macos --release
flutter build ios --release --no-codesign
```

Web output is written to `build/web/`. Android APK and app bundle output is
written under `build/app/outputs/`. Store distribution for Android and Apple
platforms requires signing with your own developer credentials; never commit
signing keys or passwords to this repository.

## Publish the website with GitHub Pages

The `Flutter CI` workflow builds the web app and deploys it to GitHub Pages when
changes are pushed to `main`. In the repository settings, open **Pages** and set
the build and deployment source to **GitHub Actions**. The site will then be
available at:

<https://magelulamoon.github.io/Flutter_Calculator/>

## Push to GitHub

From the project directory:

```sh
git add .
git commit -m "Prepare Flutter calculator for deployment"
git push -u origin main
```

If this is a fresh clone, Git already has the `origin` remote. Otherwise, add
it with:

```sh
git remote add origin https://github.com/MageLulamoon/Flutter_Calculator.git
```
