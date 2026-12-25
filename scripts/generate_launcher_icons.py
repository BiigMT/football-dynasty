#!/usr/bin/env python3
"""Generate Android launcher icon resources from the Football Dynasty SVG."""
from pathlib import Path
import sys
import cairosvg

root = Path(__file__).resolve().parents[1]
svg = root / "assets" / "branding" / "football_dynasty_icon.svg"
res = Path(sys.argv[1]) / "app" / "src" / "main" / "res"
if not svg.is_file():
    raise SystemExit(f"Missing launcher icon source: {svg}")

sizes = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
for density, size in sizes.items():
    folder = res / f"mipmap-{density}"
    folder.mkdir(parents=True, exist_ok=True)
    output = folder / "ic_launcher.png"
    cairosvg.svg2png(url=str(svg), write_to=str(output), output_width=size, output_height=size)
    (folder / "ic_launcher_round.png").write_bytes(output.read_bytes())

# Keep the adaptive foreground separate from the adaptive-icon XML to avoid
# a resource cycle. It uses the same artwork as the legacy launcher icons.
drawable = res / "drawable-nodpi"
drawable.mkdir(parents=True, exist_ok=True)
cairosvg.svg2png(
    url=str(svg),
    write_to=str(drawable / "ic_launcher_foreground.png"),
    output_width=432,
    output_height=432,
)

adaptive = res / "mipmap-anydpi-v26"
adaptive.mkdir(parents=True, exist_ok=True)
(adaptive / "ic_launcher.xml").write_text(
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
    '    <background android:drawable="@color/ic_launcher_background"/>\n'
    '    <foreground android:drawable="@drawable/ic_launcher_foreground"/>\n'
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
