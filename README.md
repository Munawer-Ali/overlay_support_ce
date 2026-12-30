# overlay_support_ce

[![pub package](https://img.shields.io/pub/v/overlay_support_ce.svg)](https://pub.dev/packages/overlay_support_ce)

A maintained fork of [overlay_support](https://pub.dev/packages/overlay_support) by boyan01, which has not been released since 2022. Same API.

**Switching from overlay_support:** change the dependency to `overlay_support_ce: ^2.3.3` and imports to `package:overlay_support_ce/overlay_support.dart`.

**What's new in this fork**
- Builds on current Flutter, Dart 3 (#95 by @must-david)
- `OverlaySupportEntry.isShowing` to check if a notification or toast is still on screen
- Lint clean

Provider support for `overlay`, make it easy to build **toast** and **In-App notification**.

**this library support ALL platform**

<img src="https://raw.githubusercontent.com/Munawer-Ali/overlay_support_ce/main/screenshots/overlay_support.png" width="360" alt="In-app notification shown with showSimpleNotification" />

## Interaction

If you want to see the ui effect of this library, just click
here [https://boyan01.github.io/overlay_support/#/](https://boyan01.github.io/overlay_support/#/)

## How To Use

1. add dependencies into you project `pubspec.yaml` file

    ```yaml
    dependencies:
        overlay_support: latest_version
    ```

   * the latest version is [![Pub](https://img.shields.io/pub/v/overlay_support.svg)](https://pub.dev/packages/overlay_support)
   * For project without migrate to null safety, please use version `overlay_support: 1.0.5-hotfix1`

2. wrap your AppWidget with `OverlaySupport`

```dart #build()
  return OverlaySupport.global(child: MaterialApp());
```

3. show toast or simple notifications

```dart
import 'package:overlay_support_ce/overlay_support.dart';

void onClick() {
    // popup a toast.
    toast('Hello world!');

    // show a notification at top of screen.
    showSimpleNotification(
        Text("this is a message from simple notification"),
        background: Colors.green);
}
```

more instructions check here :  [example/README.md](./example/README.md)

## License

see License File

## End

if you have some suggestion or advice, please open an issue to let me known. This will greatly help
the improvement of the usability of this project. Thanks.


## FAQ

**Is overlay_support still maintained?**
The original package has not had a release since 2022. `overlay_support_ce` is a maintained fork with the same API.

**How do I know if an overlay is currently displayed?**
Keep the entry returned by `showSimpleNotification` / `showOverlay` and check `entry.isShowing`.

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/overlay_support_ce/issues).
