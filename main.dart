import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'introscreen.dart';
import 'splashscreen.dart';
import 'directory_screen.dart';
void main() {
  runApp(const KnowTixApp());
}
class KnowTixApp extends StatelessWidget {
  const KnowTixApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KnowTix',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF080E1A),
      ),
      home:const SplashScreen(),
    );
  }
}
class _GridBackground extends StatelessWidget {
  const _GridBackground();
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _GridPainter());
  }
}
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00D4FF).withOpacity(0.04)
      ..strokeWidth = 0.5;
    const spacing = 36.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0,y), Offset(size.width, y), paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
enum Corner { topLeft, topRight, bottomLeft, bottomRight }
class _CornerBracket extends StatelessWidget {
  final Corner corner;
  const _CornerBracket({required this.corner});
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size:const Size(28, 28),
      painter: _BracketPainter(corner: corner),
    );
  }
}
class _BracketPainter extends CustomPainter {
  final Corner corner;
  _BracketPainter({required this.corner});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00D4FF).withOpacity(0.5)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.square;
    final w = size.width;
    final h = size.height;
    switch (corner) {
      case Corner.topLeft:
        canvas.drawLine(const Offset(0, 12), const Offset(0, 0), paint);
        canvas.drawLine(const  Offset(0, 0), const Offset(12, 0), paint);
        break;
      case Corner.topRight:
        canvas.drawLine(Offset(w - 12, 0), Offset(w, 0), paint);
        canvas.drawLine(Offset(w, 0), Offset(w, 12), paint);
        break;
      case Corner.bottomLeft:
        canvas.drawLine(Offset(0, h - 12), Offset(0, h), paint);
        canvas.drawLine(Offset(0, h), Offset(12, h), paint);
        break;
      case Corner.bottomRight:
        canvas.drawLine(Offset(w - 12, h), Offset(w, h), paint);
        canvas.drawLine(Offset(w, h), Offset(w, h - 12), paint);
        break;
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
class _LogoWithRings extends StatelessWidget {
  final double ring1Scale;
  final double ring2Scale;
  final double ring3Scale;
  const _LogoWithRings({
    required this.ring1Scale,
    required this.ring2Scale,
    required this.ring3Scale,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.scale(
            scale: ring3Scale,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF00D4FF).withOpacity(0.12),
                  width: 1,
                ),
              ),
            ),
          ),
          Transform.scale(
            scale: ring2Scale,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF00D4FF).withOpacity(0.22),
                  width: 1,
                ),
              ),
            ),
          ),
          Transform.scale(
            scale: ring1Scale,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF00D4FF).withOpacity(0.4),
                  width: 1.2,
                ),
              ),
            ),
          ),
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF0D1A2E),
              border: Border.all(
                color: const Color(0xFF00D4FF).withOpacity(0.6),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00D4FF).withOpacity(0),
                  blurRadius:20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Center(
              child: _BrainGearIcon(),
            ),
          ),
        ],
      ),
    );
  }
}
class _BrainGearIcon extends StatelessWidget {
  const _BrainGearIcon();
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(36,36),
      painter: _BrainGearPainter(),
    );
  }
}
class _BrainGearPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00D4FF)
      ..style = PaintingStyle.fill;
    final cx = size.width/2;
    final cy = size.height/2+2;
    final headPath = Path();
    headPath.addOval(Rect.fromCenter(
      center: Offset(cx, cy - 6),
      width: 18,
      height: 20,
    ));
    headPath.addRect(Rect.fromCenter(
      center: Offset(cx, cy + 6),
      width: 8,
      height: 6,
    ));
    canvas.drawPath(headPath, paint);
    final gearPaint = Paint()
      ..color = const Color(0xFF0D1A2E)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx + 4, cy - 9), 5, gearPaint);
    final gearOutline = Paint()
      ..color = const Color(0xFF00D4FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final gearCenter = Offset(cx + 4, cy - 9);
    const toothCount = 6;
    const innerR = 2.8;
    const outerR = 5;
    final gearPath = Path();
    for (int i = 0; i < toothCount * 2; i++) {
      final angle = (i * math.pi) / toothCount;
      final r = i.isEven ? outerR : innerR;
      final px = gearCenter.dx + r * math.cos(angle);
      final py = gearCenter.dy + r * math.sin(angle);
      if(i == 0) {
        gearPath.moveTo(px, py);
      }else{
        gearPath.lineTo(px, py);
      }
    }
    gearPath.close();
    canvas.drawPath(gearPath, gearOutline);
    canvas.drawCircle(gearCenter, 1.5, gearOutline);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
class _TitleSection extends StatelessWidget {
  const _TitleSection();
  @override
  Widget build(BuildContext context) {
    return Column(
      children : [
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'KNOW',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 44,
                  fontWeight: FontWeight.w900,
                  letterSpacing:4,
                  fontFamily: 'Times New Roman',
                ),
              ),
              TextSpan(
                text: 'TIX',
                style: TextStyle(
                  color: Color(0xFF00D4FF),
                  fontSize: 43,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  fontFamily: 'Times New Roman',
                  ),
              ),
            ],
          ),
        ),
        const SizedBox(height:14),
        const Text(
          'IGNITE YOUR BRILLIANCE',
          style: TextStyle(
            color: Color(0xFF6A8FAF),
            fontSize:11,
            letterSpacing:3.5,
            fontFamily: 'Times New Roman',
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
class _PageIndicator extends StatelessWidget {
  const _PageIndicator();
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 24,
          height: 3,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color:const Color(0xFF00D4FF),
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 6,
          height: 3,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: const Color(0xFF2A3A4A),
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 6,
          height: 3,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            color: const Color(0xFF2A3A4A),
          ),
        ),
      ],
    );
  }
}