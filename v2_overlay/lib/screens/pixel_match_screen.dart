import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../widgets/pixel_art.dart';

class PixelMatchScreen extends StatefulWidget {
  const PixelMatchScreen({super.key});
  @override
  State<PixelMatchScreen> createState() => _PixelMatchScreenState();
}

class _PixelMatchScreenState extends State<PixelMatchScreen> {
  final math.Random rng = math.Random();
  Timer? timer;
  double px = .50, py = .73, bx = .50, by = .73;
  double defenderX = .50, defenderY = .48;
  double keeperX = .50;
  int homeGoals = 0, awayGoals = 0, minute = 1;
  int shots = 0, shotsOnTarget = 0, passes = 0, tackles = 0;
  int stamina = 100;
  bool hasBall = true, halftime = false, finished = false;
  String message = 'KICK-OFF • MOVE INTO SPACE';
  String lastEvent = 'Your team has possession';
  bool sprinting = false;

  @override
  void initState() {
    super.initState();
    _startClock();
  }

  void _startClock() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || halftime || finished) return;
      setState(() {
        if (minute == 45) {
          halftime = true;
          message = 'HALF-TIME • MAKE YOUR ADJUSTMENTS';
          lastEvent = 'Half-time: $homeGoals-$awayGoals';
          return;
        }
        if (minute >= 90) {
          finished = true;
          message = 'FULL-TIME';
          lastEvent = 'Full-time: $homeGoals-$awayGoals';
          timer?.cancel();
          return;
        }
        minute++;
        _opponentTurn();
        stamina = math.min(100, stamina + (sprinting ? 0 : 1));
      });
    });
  }

  void _opponentTurn() {
    if (!hasBall) {
      defenderX += (px - defenderX) * .16;
      defenderY += (py - defenderY) * .16;
      if ((px - defenderX).abs() < .055 && (py - defenderY).abs() < .07) {
        hasBall = false;
        bx = defenderX;
        by = defenderY;
        message = 'TACKLED • WIN THE BALL BACK';
        lastEvent = 'The opposition wins possession';
      }
    } else {
      defenderX += (.5 - defenderX) * .08;
      defenderY += (.48 - defenderY) * .08;
    }
    keeperX += ((bx - keeperX) * .12).clamp(-.025, .025);
    keeperX = keeperX.clamp(.38, .62).toDouble();
  }

  void move(double dx, double dy) {
    if (finished || halftime) return;
    setState(() {
      final speed = sprinting && stamina > 0 ? .065 : .043;
      px = (px + dx * speed).clamp(.07, .93).toDouble();
      py = (py + dy * speed).clamp(.08, .91).toDouble();
      if (sprinting && stamina > 0) stamina = math.max(0, stamina - 3);
      if (hasBall) {
        bx = px;
        by = py - .025;
        message = 'CARRYING THE BALL';
        lastEvent = 'Move into space and look for a pass or shot';
      } else if ((px - bx).abs() < .09 && (py - by).abs() < .09) {
        hasBall = true;
        message = 'BALL RECOVERED';
        lastEvent = 'You win possession back';
      }
    });
  }

  void pass() {
    if (finished || halftime || !hasBall) return;
    setState(() {
      passes++;
      hasBall = true;
      bx = (px + (px < .5 ? .18 : -.18)).clamp(.08, .92).toDouble();
      by = (py - .12).clamp(.12, .88).toDouble();
      px = bx;
      py = by + .025;
      message = 'PASS COMPLETED';
      lastEvent = 'A teammate receives the pass';
    });
  }

  void shoot() {
    if (finished || halftime || !hasBall) return;
    setState(() {
      shots++;
      final distance = (py - .12).clamp(0.0, 1.0);
      final centrality = 1 - ((px - .5).abs() * 1.8).clamp(0.0, .9);
      final defenderPressure = ((px - defenderX).abs() < .13 && (py - defenderY).abs() < .18);
      final inRange = py < .48;
      final onTargetChance = (inRange ? .58 : .18) * centrality * (defenderPressure ? .55 : 1);
      final onTarget = rng.nextDouble() < onTargetChance;
      final goalChance = (inRange ? .24 : .025) * centrality *
          (1 - distance * .35) * (defenderPressure ? .45 : 1);
      hasBall = false;
      bx = .5;
      by = .16;
      if (onTarget) {
        shotsOnTarget++;
        if (rng.nextDouble() < goalChance) {
          homeGoals++;
          message = 'GOOOOAL!';
          lastEvent = 'A brilliant finish! $homeGoals-$awayGoals';
        } else {
          message = 'SAVED BY THE GOALKEEPER';
          lastEvent = 'The goalkeeper makes a save';
        }
      } else {
        message = 'SHOT WIDE';
        lastEvent = 'The shot misses the target';
      }
      px = .5;
      py = .70;
      hasBall = false;
    });
  }

  void tackle() {
    if (finished || halftime) return;
    setState(() {
      tackles++;
      final close = (px - defenderX).abs() < .22 && (py - defenderY).abs() < .25;
      if (!hasBall && close && rng.nextDouble() < .62) {
        hasBall = true;
        bx = px;
        by = py;
        message = 'CLEAN TACKLE • POSSESSION WON';
        lastEvent = 'You win the ball back';
      } else {
        message = 'TACKLE MISSED';
        lastEvent = 'Stay close and try again';
      }
    });
  }

  void resumeSecondHalf() {
    setState(() {
      halftime = false;
      minute = 46;
      message = 'SECOND HALF • KICK-OFF';
      lastEvent = 'The second half begins';
    });
  }

  void resetMatch() {
    timer?.cancel();
    setState(() {
      px = .5; py = .73; bx = .5; by = .73;
      defenderX = .5; defenderY = .48; keeperX = .5;
      homeGoals = 0; awayGoals = 0; minute = 1;
      shots = 0; shotsOnTarget = 0; passes = 0; tackles = 0;
      stamina = 100; hasBall = true; halftime = false; finished = false;
      message = 'KICK-OFF • MOVE INTO SPACE';
      lastEvent = 'Your team has possession';
    });
    _startClock();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fdNight,
      appBar: AppBar(
        backgroundColor: fdNight,
        title: const Text('PIXEL MATCH • LIVE'),
        actions: [IconButton(onPressed: resetMatch, icon: const Icon(Icons.refresh), tooltip: 'New match')],
      ),
      body: SafeArea(child: Column(children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            _scoreTeam('YOUR TEAM', homeGoals),
            const Spacer(),
            Column(children: [
              Text(halftime ? 'HT' : finished ? 'FT' : '$minute′',
                style: const TextStyle(color: fdGold, fontWeight: FontWeight.w900, fontSize: 22)),
              const Text('90 MIN', style: TextStyle(color: Colors.white38, fontSize: 8)),
            ]),
            const Spacer(),
            _scoreTeam('OPPONENT', awayGoals),
          ]),
        ),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: [
          const Text('STAMINA', style: TextStyle(color: Colors.white54, fontSize: 9, fontWeight: FontWeight.w800)),
          const SizedBox(width: 8),
          Expanded(child: LinearProgressIndicator(value: stamina / 100, minHeight: 6,
            backgroundColor: Colors.white12, valueColor: const AlwaysStoppedAnimation(fdGold))),
          const SizedBox(width: 8),
          Text('$stamina%', style: const TextStyle(color: fdGold, fontSize: 9)),
        ])),
        Expanded(child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
          child: ClipRRect(borderRadius: BorderRadius.circular(12),
            child: LayoutBuilder(builder: (context, constraints) => CustomPaint(
              size: Size(constraints.maxWidth, constraints.maxHeight),
              painter: _PixelMatchPitchPainter(px, py, bx, by, defenderX, defenderY, keeperX, hasBall),
              child: Stack(children: [
                Positioned(top: 12, left: 8, right: 8,
                  child: Text(message, textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w900,
                      shadows: [Shadow(color: Colors.black, blurRadius: 6)]))),
                if (halftime || finished)
                  Center(child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: fdNight.withOpacity(.94),
                      borderRadius: BorderRadius.circular(12), border: Border.all(color: fdGold)),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text(halftime ? 'HALF-TIME' : 'FULL-TIME',
                        style: const TextStyle(color: fdGold, fontWeight: FontWeight.w900, fontSize: 20)),
                      Text('$homeGoals - $awayGoals', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                      if (halftime) FilledButton(onPressed: resumeSecondHalf, child: const Text('START SECOND HALF')),
                      if (finished) FilledButton(onPressed: resetMatch, child: const Text('PLAY AGAIN')),
                    ]),
                  )),
              ]),
            )),
          ),
        )),
        Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 14), child: Column(children: [
          Text(lastEvent, maxLines: 1, overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: fdBone, fontSize: 10, fontWeight: FontWeight.w800)),
          const SizedBox(height: 7),
          Text('PASSES $passes   SHOTS $shots   ON TARGET $shotsOnTarget   TACKLES $tackles',
            style: const TextStyle(color: fdGold, fontSize: 9, fontWeight: FontWeight.w900)),
          const SizedBox(height: 9),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _control('↑', () => move(0, -1)),
            _control('←', () => move(-1, 0)),
            _control('↓', () => move(0, 1)),
            _control('→', () => move(1, 0)),
            SizedBox(width: 58, height: 42, child: FilledButton(
              onPressed: () => setState(() => sprinting = !sprinting),
              style: FilledButton.styleFrom(backgroundColor: sprinting ? fdGold : fdPanel, padding: EdgeInsets.zero),
              child: const Icon(Icons.bolt))),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            Expanded(child: FilledButton.icon(onPressed: pass, icon: const Icon(Icons.swap_horiz), label: const Text('PASS'),
              style: FilledButton.styleFrom(backgroundColor: fdGreen))),
            const SizedBox(width: 7),
            Expanded(child: FilledButton.icon(onPressed: tackle, icon: const Icon(Icons.shield), label: const Text('TACKLE'),
              style: FilledButton.styleFrom(backgroundColor: fdPanel))),
            const SizedBox(width: 7),
            Expanded(child: FilledButton.icon(onPressed: shoot, icon: const Icon(Icons.sports_soccer), label: const Text('SHOOT'),
              style: FilledButton.styleFrom(backgroundColor: fdRed))),
          ]),
        ])),
      ])),
    );
  }

  Widget _scoreTeam(String name, int goals) => Column(children: [
    Text(name, style: const TextStyle(color: Colors.white54, fontSize: 8, fontWeight: FontWeight.w800)),
    Text('$goals', style: const TextStyle(color: fdBone, fontWeight: FontWeight.w900, fontSize: 25)),
  ]);

  Widget _control(String label, VoidCallback fn) => SizedBox(width: 48, height: 42,
    child: FilledButton(onPressed: fn, style: FilledButton.styleFrom(backgroundColor: fdPanel, padding: EdgeInsets.zero),
      child: Text(label, style: const TextStyle(fontSize: 18))));
}

class _PixelMatchPitchPainter extends CustomPainter {
  final double x, y, bx, by, defenderX, defenderY, keeperX;
  final bool hasBall;
  _PixelMatchPitchPainter(this.x, this.y, this.bx, this.by, this.defenderX, this.defenderY, this.keeperX, this.hasBall);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..style = PaintingStyle.fill;
    canvas.drawRect(Offset.zero & size, p..color = const Color(0xFF1D573E));
    for (var i = 0; i < 12; i++) {
      p.color = i.isEven ? const Color(0xFF245F43) : const Color(0xFF1D573E);
      canvas.drawRect(Rect.fromLTWH(0, i * size.height / 12, size.width, size.height / 12), p);
    }
    p.color = const Color(0xFFD9E6D4); p.style = PaintingStyle.stroke; p.strokeWidth = 2;
    canvas.drawRect(Rect.fromLTWH(7, 7, size.width - 14, size.height - 14), p);
    canvas.drawLine(Offset(0, size.height * .5), Offset(size.width, size.height * .5), p);
    canvas.drawCircle(Offset(size.width * .5, size.height * .5), size.width * .13, p);
    canvas.drawRect(Rect.fromLTWH(size.width * .29, 7, size.width * .42, size.height * .16), p);
    canvas.drawRect(Rect.fromLTWH(size.width * .29, size.height * .84, size.width * .42, size.height * .16), p);
    p.style = PaintingStyle.fill;
    void player(double x, double y, Color color, {bool keeper = false}) {
      final cx = size.width * x, cy = size.height * y;
      p.color = color;
      canvas.drawRect(Rect.fromCenter(center: Offset(cx, cy), width: keeper ? 17 : 13, height: keeper ? 19 : 16), p);
      p.color = const Color(0xFFFFD7B0);
      canvas.drawRect(Rect.fromCenter(center: Offset(cx, cy - 12), width: 9, height: 8), p);
    }
    player(defenderX, defenderY, const Color(0xFFD95B55));
    player(.34, .42, const Color(0xFFD95B55));
    player(.66, .42, const Color(0xFFD95B55));
    player(keeperX, .12, const Color(0xFFFFC857), keeper: true);
    player(x, y, const Color(0xFFF1F0E8));
    p.color = Colors.white;
    canvas.drawCircle(Offset(size.width * bx, size.height * by), 5, p);
    p.color = const Color(0xFFFFC857);
    canvas.drawRect(Rect.fromCenter(center: Offset(size.width * x, size.height * y + 17), width: 14, height: 3), p);
  }

  @override
  bool shouldRepaint(covariant _PixelMatchPitchPainter old) =>
      old.x != x || old.y != y || old.bx != bx || old.by != by ||
      old.defenderX != defenderX || old.defenderY != defenderY || old.keeperX != keeperX || old.hasBall != hasBall;
}
