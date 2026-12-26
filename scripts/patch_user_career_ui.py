import sys
from pathlib import Path
root = Path(sys.argv[1])
def patch(path, old, new):
    p=root/path
    s=p.read_text(encoding='utf-8')
    if new in s: return
    if old not in s: raise SystemExit(f'UI patch anchor missing: {path}: {old[:50]!r}')
    p.write_text(s.replace(old,new,1),encoding='utf-8')
# Support both the original theme and the newer Press Start 2P / Silkscreen theme.
theme_path=root/'lib/theme/app_theme.dart'
theme=theme_path.read_text(encoding='utf-8')
legacy="""  static const navy = Color(0xFF08111D);
  static const panel = Color(0xFF111F30);
  static const panelLight = Color(0xFF1B3045);
  // The Dynasty interface now uses electric cyan as its signature accent.
  static const green = Color(0xFF00E5FF);
  static const gold = Color(0xFFFFC857);
  static const muted = Color(0xFF91A2B7);"""
palette="""  // Palette supplied in Pitch & Legacy: player career, match and retirement UI.
  static const navy = Color(0xFF14191F);
  static const panel = Color(0xFF1E252E);
  static const panelLight = Color(0xFF2F3947);
  static const green = Color(0xFF2E6F5E);
  static const gold = Color(0xFFD4A373);
  static const muted = Color(0xFF9AA5B4);
  static const bone = Color(0xFFE8DFD1);
  static const terracotta = Color(0xFFD95D39);
  static const pitchTurf = Color(0xFF1A3A31);
  static const pitchStripe = Color(0xFF1E4238);"""
if legacy in theme:
    theme=theme.replace(legacy,palette,1)
elif "static const navy = Color(0xFF101820);" in theme:
    theme=theme.replace("static const navy = Color(0xFF101820);","static const navy = Color(0xFF14191F);",1)
    theme=theme.replace("static const panel = Color(0xFF1B2830);","static const panel = Color(0xFF1E252E);",1)
    theme=theme.replace("static const panelLight = Color(0xFF263842);","static const panelLight = Color(0xFF2F3947);",1)
    if "static const pitchTurf" not in theme:
        theme=theme.replace("static const terracotta = Color(0xFFD95D39);","static const terracotta = Color(0xFFD95D39);\n  static const pitchTurf = Color(0xFF1A3A31);\n  static const pitchStripe = Color(0xFF1E4238);",1)
else:
    raise SystemExit('Unrecognized app theme palette; refusing unsafe replacement')
theme_path.write_text(theme,encoding='utf-8')
patch('lib/screens/become_legend_screen.dart',"  static const cyan=Color(0xFF00F0FF);","  static const cyan=Color(0xFFD95D39); // supplied terracotta accent")
patch('lib/screens/become_legend_screen.dart',"backgroundColor:const Color(0xFF090B0E),","backgroundColor:const Color(0xFF14191F),")
patch('lib/screens/become_legend_screen.dart',"appBar:AppBar(backgroundColor:const Color(0xFF090B0E),","appBar:AppBar(backgroundColor:const Color(0xFF1E252E),")
patch('lib/screens/become_legend_screen.dart',"gradient:const LinearGradient(colors:[Color(0xFF173B49),Color(0xFF111923)]),","gradient:const LinearGradient(colors:[Color(0xFF2E6F5E),Color(0xFF1E252E)]),")
patch('lib/screens/become_legend_screen.dart',"Text('This is a separate player-career save. Manager Career progress is not changed.',","Text('PLAYER CAREER • BUILD YOUR LEGACY',")
patch('lib/screens/match_screen.dart',"backgroundColor: const Color(0xFF101F31),","backgroundColor: const Color(0xFF1E252E),")
patch('lib/screens/match_screen.dart',"colors: [Color(0xFF203D52), Color(0xFF101F31), Color(0xFF091522)],","colors: [Color(0xFF2E6F5E), Color(0xFF1E252E), Color(0xFF14191F)],")
patch('lib/screens/match_screen.dart',"backgroundColor: const Color(0xFF203D52),","backgroundColor: const Color(0xFF1E252E),")
patch('lib/screens/match_screen.dart',"dropdownColor: const Color(0xFF203D52),","dropdownColor: const Color(0xFF1E252E),")
# Player career is the actual game entry point; manager mode stays inaccessible
# until the post-retirement transition exists.
patch('lib/app.dart',
"import 'screens/shell_screen.dart';\nimport 'screens/start_screen.dart';",
"import 'screens/become_legend_screen.dart';")
patch('lib/app.dart',
"    return game.career == null ? const StartScreen() : const ShellScreen();",
"    return const BecomeLegendScreen();")
# Keep the widget smoke test aligned with the player-first launch flow.
patch('test/widget_test.dart',
"import 'package:flutter_test/flutter_test.dart';",
"import 'package:flutter_test/flutter_test.dart';\nimport 'package:shared_preferences/shared_preferences.dart';")
patch('test/widget_test.dart',
"  testWidgets('shows the save-slot menu when no career exists', (tester) async {\n    await tester.pumpWidget(FootballDynastyApp(store: MemorySaveStore()));\n    await tester.pumpAndSettle();\n    expect(find.text('Career saves'), findsOneWidget);\n    expect(find.text('New career'), findsWidgets);\n  });",
"  testWidgets('opens player career creation before any manager career', (tester) async {\n    SharedPreferences.setMockInitialValues({});\n    await tester.pumpWidget(FootballDynastyApp(store: MemorySaveStore()));\n    await tester.pumpAndSettle();\n    expect(find.text('BECOME A LEGEND'), findsOneWidget);\n    expect(find.text('CREATE YOUR PLAYER'), findsOneWidget);\n    expect(find.text('START PLAYER CAREER'), findsOneWidget);\n    expect(find.text('Career saves'), findsNothing);\n  });")
print('Applied player-first entry flow and supplied slate/bone/terracotta/emerald/gold palette.')
