#!/usr/bin/env python3
"""Generate Android launcher icon resources from the Football Dynasty SVG."""
from pathlib import Path
import cairosvg

root = Path(__file__).resolve().parents[1]
svg = root / "assets" / "branding" / "football_dynasty_icon.svg"
res = Path(__import__("sys").argv[1]) / "app" / "src" / "main" / "res"
if not svg.is_file():
    raise SystemExit(f"Missing launcher icon source: {svg}")

sizes = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
for density, size in sizes.items():
    folder = res / f"mipmap-{density}"
    folder.mkdir(parents=True, exist_ok=True)
    output = folder / "ic_launcher.png"
    cairosvg.svg2png(url=str(svg), write_to=str(output), output_width=size, output_height=size)
    (folder / "ic_launcher_round.png").write_bytes(output.read_bytes())

# Android 8+ adaptive icon resource. The same branded artwork is kept as the
# foreground so the generated icon remains consistent across launcher versions.
adaptive = res / "mipmap-anydpi-v26"
adaptive.mkdir(parents=True, exist_ok=True)
adaptive.write_text(
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
    '    <background android:drawable="@color/ic_launcher_background"/>\n'
    '    <foreground android:drawable="@mipmap/ic_launcher"/>\n'
    '</adaptive-icon>\n',
    encoding="utf-8",
)
values = res / "values"
values.mkdir(parents=True, exist_ok=True)
(values / "ic_launcher_background.xml").write_text(
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<resources><color name="ic_launcher_background">#07111D</color></resources>\n',
    encoding="utf-8",
)
print("Football Dynasty launcher icons generated for all Android densities.")
