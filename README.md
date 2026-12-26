# JustUTC

JustUTC shows the time in the macOS menu bar as **19:05 UTC**. It uses a
24-hour clock regardless of your Mac's time zone or 12-hour setting. There
is no Dock icon or settings window. Click the clock to quit.

To keep the clock near the right edge, hold Command and drag the time
along the menu bar. macOS remembers your placement across launches, but
can still hide items when space is tight.

## Build and run

JustUTC runs on macOS 13 or later. Building it requires Swift 6. Xcode 16.0
requires at least macOS 14.5; check [Apple's system requirements](https://developer.apple.com/xcode/system-requirements)
for later Xcode versions.

If JustUTC is running, click the clock and choose **Quit JustUTC** before
rebuilding or replacing the app. To build and open it from the repository root:

```sh
make
open build/JustUTC.app
```

To keep it, drag `build/JustUTC.app` into Applications. To start it when
you sign in, add it under **System Settings > General > Login Items**.

Run the clock tests with `swift test`.
