import 'package:flutter/material.dart';
import 'introscreen.dart';
enum Corner { topLeft, topRight, bottomLeft, bottomRight }
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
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
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
class _CornerBracket extends StatelessWidget {
  final Corner corner;
  const _CornerBracket({required this.corner});
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(28, 28),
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
        canvas.drawLine(const Offset(0, 0), const Offset(12, 0), paint);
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
class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late AnimationController _buttonController;
  late Animation<double> _ring1Scale;
  late Animation<double> _ring2Scale;
  late Animation<double> _ring3Scale;
  late Animation<double> _logoFade;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;
  late Animation<double> _buttonFade;
  late Animation<Offset> _buttonSlide;
  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    // Fade in animation for logo + text
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
    // Button entrance animation
    _buttonController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 700),
    );
    // Staggered ring pulse
    _ring1Scale = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeInOut),
      ),
    );
    _ring2Scale = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: const Interval(0.15, 0.65, curve: Curves.easeInOut),
      ),
    );
    _ring3Scale = Tween<double>(begin: 0.97, end: 1.03).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: const Interval(0.3, 0.8, curve: Curves.easeInOut),
      ),
    );
    // Logo fade
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    // Text fade + slide
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );
    // Button entrance (starts after main fade)
    Future.delayed(const Duration(milliseconds: 900),() {
      if (mounted) _buttonController.forward();
    });
    _buttonFade = Tween<double>(begin:0.0,end:1.0).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeOut),
    );
    _buttonSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeOut),
    );
  }
  @override
  void dispose() {
    _pulseController.dispose();
    _fadeController.dispose();
    _buttonController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080E1A),
      body: Stack(
        children: [
          Positioned.fill(child: _GridBackground()),
          Positioned(top: 24, left: 24, child: _CornerBracket(corner: Corner.topLeft)),
          Positioned(top: 24, right: 24, child: _CornerBracket(corner: Corner.topRight)),
          Positioned(bottom: 24, left: 24, child: _CornerBracket(corner: Corner.bottomLeft)),
          Positioned(bottom: 24, right: 24, child: _CornerBracket(corner: Corner.bottomRight)),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: FadeTransition(
                      opacity: _logoFade,
                      child: AnimatedBuilder(
                        animation: _pulseController,
                        builder: (context, child) {
                          return _LogoWithRings(
                            ring1Scale: _ring1Scale.value,
                            ring2Scale: _ring2Scale.value,
                            ring3Scale: _ring3Scale.value,
                          );
                        },
                      ),
                    ),
                  ),
                ),
                SlideTransition(
                  position: _textSlide,
                  child: FadeTransition(
                    opacity: _textFade,
                    child: const _TitleSection(),
                  ),
                ),
                const SizedBox(height: 60),
                SlideTransition(
                  position: _buttonSlide,
                  child: FadeTransition(
                    opacity: _buttonFade,
                    child: const _GetStartedButton(),
                  ),
                ),
                const SizedBox(height: 48),
                // Page indicator dots
                FadeTransition(
                  opacity: _buttonFade,
                  child: const _PageIndicator(),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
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
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00D4FF).withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.psychology,
                color: Color(0xFF00D4FF),
                size: 36,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class _TitleSection extends StatelessWidget {
  const _TitleSection();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // KNOWTIX with two colors
        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'KNOW',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 44,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  fontFamily: 'Times New Roman',
                ),
              ),
              TextSpan(
                text: 'TIX',
                style: TextStyle(
                  color: Color(0xFF00D4FF),
                  fontSize: 44,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  fontFamily: 'Times New Roman',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 0.8,
              color: const Color(0xFF00D4FF).withOpacity(0.4),
            ),
            const SizedBox(width: 6),
            Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF00D4FF),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: 40,
              height: 0.8,
              color: const Color(0xFF00D4FF).withOpacity(0.4),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'IGNITE YOUR BRILLIANCE',
          style: TextStyle(
            color: Color(0xFF6A8FAF),
            fontSize: 11,
            letterSpacing:3.5,
            fontFamily: 'Times New Roman',
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
class _GetStartedButton extends StatefulWidget {
  const _GetStartedButton();
  @override
  State<_GetStartedButton> createState() => _GetStartedButtonState();
}
class _GetStartedButtonState extends State<_GetStartedButton> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const IntroScreen(),
            ),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: double.infinity,
          height: 58,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: _pressed
                ? const Color(0xFF00B8D9)
                : const Color(0xFF00D4FF),
            boxShadow: _pressed
                ? []
                : [
              BoxShadow(
                color: const Color(0xFF00D4FF).withOpacity(0.35),
                blurRadius: 24,
                offset: const Offset(0,6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'GET STARTED',
                style: TextStyle(
                  color: Color(0xFF060D18),
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.5,
                  fontFamily: 'Times New Roman',
                ),
              ),
              const SizedBox(width: 10),
              AnimatedSlide(
                offset: _pressed
                    ? const Offset(0.3,0)
                    : Offset.zero,
                duration: const Duration(milliseconds:0),
                child: const Icon(
                  Icons.arrow_forward,
                  color: Color(0xFF060D18),
                  size:18
                ),
              ),
            ],
          ),
        ),
      ),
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
            color: const Color(0xFF00D4FF),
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
