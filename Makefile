APP := .build/Scamper.app
CONTENTS := $(APP)/Contents

.PHONY: app test

app:
	swift build -j 2 -c release --product Scamper
	mkdir -p $(CONTENTS)/MacOS $(CONTENTS)/Resources
	cp .build/release/Scamper $(CONTENTS)/MacOS/
	cp Resources/Info.plist $(CONTENTS)/
	cp Resources/Scamper.icns $(CONTENTS)/Resources/
	if xattr -p com.apple.FinderInfo $(APP) >/dev/null 2>&1; then xattr -d com.apple.FinderInfo $(APP); fi
	codesign --force --sign - --options runtime $(APP)
	codesign --verify --strict $(APP)

test:
	swift test -j 2
