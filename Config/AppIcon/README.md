# App icon + splash outline

Source: `genie-source.png` (512 px line art).

Regenerate (needs `brew install potrace`):

```bash
cd Config/AppIcon
sips -Z 1536 genie-source.png --out /tmp/mid.png && sips -s format bmp /tmp/mid.png --out /tmp/mid.bmp
potrace /tmp/mid.bmp -b svg -k 0.55 -t 10 -a 1.1 -O 0.6 -o genie.svg
python3 convert.py genie.svg ../../ancientPlaces/Resources/Outlines/GenieOutline.txt
swiftc -O -o /tmp/render render.swift ../../ancientPlaces/Core/Utilities/OutlinePathParser.swift
/tmp/render ../../ancientPlaces/Resources/Outlines/GenieOutline.txt ../../ancientPlaces/Resources/Assets.xcassets/AppIcon.appiconset
```

Subpaths in the outline are sorted left to right, so the splash draws the wings first.
