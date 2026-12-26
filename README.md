# JustUTC

JustUTC shows the time in the macOS menu bar as **19:05 UTC**. It uses a
24-hour clock regardless of your Mac's time zone or 12-hour setting. There
is no Dock icon or settings window. Click the clock to quit.

## Build and run

Requires macOS 13 or later and a Swift 6 toolchain (Xcode 16 or later).
From the repository root:

```sh
make
open build/JustUTC.app
```

To keep it, drag `build/JustUTC.app` into Applications. To start it when
you sign in, add it under **System Settings > General > Login Items**.

Run the clock tests with `swift test`.
