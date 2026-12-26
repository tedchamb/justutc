APP := build/JustUTC.app

.PHONY: app
app:
	swift build -c release
	mkdir -p "$(APP)/Contents/MacOS"
	cp Info.plist "$(APP)/Contents/Info.plist"
	cp .build/release/JustUTC "$(APP)/Contents/MacOS/JustUTC"
	codesign --force --sign - "$(APP)"
