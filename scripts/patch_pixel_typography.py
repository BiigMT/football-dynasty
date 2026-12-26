from pathlib import Path
import sys

root = Path(sys.argv[1])
pubspec = root / 'pubspec.yaml'
text = pubspec.read_text(encoding='utf-8')
if 'google_fonts:' not in text:
    marker = '\ndev_dependencies:'
    if marker not in text:
        raise SystemExit('Could not find dev_dependencies in pubspec.yaml')
    text = text.replace(marker, '\n  google_fonts: ^6.2.1\n' + marker, 1)
    pubspec.write_text(text, encoding='utf-8')
print('Added Google Fonts dependency for Press Start 2P and Silkscreen typography.')
