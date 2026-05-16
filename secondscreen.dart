import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'name_screen.dart';
class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});
  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}
class _OnboardingScreen1State extends State<OnboardingScreen1>
    with TickerProviderStateMixin{
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<double> _slideUp;
  late Animation<double> _glowPulse;
  late AnimationController _glowController;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
    _fadeIn = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );
    _slideUp = Tween<double>(begin: 40, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.3, 0.9, curve: Curves.easeOut),
      ),
    );
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
    _glowPulse = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.4, end: 0.9), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 0.4), weight: 50),
    ]).animate(_glowController);
  }
  @override
  void dispose() {
    _controller.dispose();
    _glowController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return Stack(
            children: [
              // Grid background
              const _GridBackground(),
              // Radial glow background
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 0.8,
                      colors: [
                        Color(0x26000000),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // Radial blue glow overlay
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 0.7,
                      colors: [
                        Color(0x2600E0FF),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // Corner decorations
              const _CornerDecorations(),
              // Top half — trophy illustration
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: size.height * 0.55,
                child: FadeTransition(
                  opacity: _fadeIn,
                  child: const _TrophySection(),
                ),
              ),
              Positioned(
                top: size.height * 0.55,
                left: 0,
                right: 0,
                child: FadeTransition(
                  opacity: _fadeIn,
                  child: Transform.translate(
                    offset: Offset(0, _slideUp.value),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Column(
                        children: [
                          RichText(
                            textAlign: TextAlign.center,
                            text: const TextSpan(
                              style: TextStyle(
                                fontFamily: 'Times new roman',
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 2,
                              ),
                              children: [
                                TextSpan(text: 'MASTER EVERY '),
                                TextSpan(
                                  text: 'TOPIC',
                                  style: TextStyle(
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        color: Color(0x9900E0FF),
                                        blurRadius: 10,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Choose from over 50 departments and thousands of sub-categories to challenge your knowledge.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0x99FFFFFF),
                              fontSize: 17,
                              height: 2.0,
                              fontFamily: 'Times New Roman',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // Bottom — button + dots
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: FadeTransition(
                  opacity: _fadeIn,
                  child: Padding(
                    padding:
                    const EdgeInsets.only(bottom: 64, left: 40, right: 40),
                    child: Column(
                      children: [
                        _NextButton(),
                        const SizedBox(height: 24),
                        const _PaginationDots(current: 1, total: 3),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
// ─── Grid background painter ──────────────────────────────────────────────────
class _GridBackground extends StatelessWidget {
  const _GridBackground();
  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: CustomPaint(painter: _GridPainter()),
    );
  }
}
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00E0FF).withOpacity(0.05)
      ..strokeWidth = 1;
    const step = 40.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
class _CornerDecorations extends StatelessWidget {
  const _CornerDecorations();
  @override
  Widget build(BuildContext context) {
    const color = Color(0x4D00E0FF);
    const size = 24.0;
    const stroke = 2.0;
    return const Stack(
      children: [
        // Top-left
        Positioned(
          top: 16,
          left: 16,
          child: _Corner(
              color: color, size: size, stroke: stroke, top: true, left: true),
        ),
        // Top-right
        Positioned(
          top: 16,
          right: 16,
          child: _Corner(
              color: color, size: size, stroke: stroke, top: true, left: false),
        ),
        // Bottom-left
        Positioned(
          bottom: 16,
          left: 16,
          child: _Corner(
              color: color, size: size, stroke: stroke, top: false, left: true),
        ),
        // Bottom-right
        Positioned(
          bottom: 16,
          right: 16,
          child: _Corner(
              color: color,
              size: size,
              stroke: stroke,
              top: false,
              left: false),
        ),
      ],
    );
  }
}
class _Corner extends StatelessWidget {
  final Color color;
  final double size;
  final double stroke;
  final bool top;
  final bool left;
  const _Corner(
      {required this.color,
        required this.size,
        required this.stroke,
        required this.top,
        required this.left});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _CornerPainter(
            color: color, stroke: stroke, top: top, left: left),
      ),
    );
  }
}
class _CornerPainter extends CustomPainter {
  final Color color;
  final double stroke;
  final bool top;
  final bool left;
  _CornerPainter(
      {required this.color,
        required this.stroke,
        required this.top,
        required this.left});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = stroke
      ..style = PaintingStyle.stroke;
    final x = left ? 0.0 : size.width;
    final y = top ? 0.0 : size.height;
    final dx = left ? size.width : -size.width;
    final dy = top ? size.height : -size.height;
    canvas.drawLine(Offset(x, y), Offset(x + dx, y), paint);
    canvas.drawLine(Offset(x, y), Offset(x, y + dy), paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
// Trophy section
class _TrophySection extends StatelessWidget {
  const _TrophySection();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 280,
        height: 280,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Floating icons
            const Positioned(
              top: 16,
              left: 16,
              child: _FloatingIcon(Icons.functions, size: 28),
            ),
            const Positioned(
              top: 48,
              right: 24,
              child: _FloatingIcon(Icons.science, size: 28),
            ),
            const Positioned(
              bottom: 64,
              left: 8,
              child: _FloatingIcon(Icons.palette, size: 22),
            ),
            const Positioned(
              bottom: 32,
              right: 48,
              child: _FloatingIcon(Icons.history_edu, size: 22),
            ),
            // Glow blob
            Container(
              width: 140,
              height: 140,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF00D4FF),
              ),
            ),
            // Outer ring
            Container(
              width: 128,
              height: 128,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0x4D00E0FF),
                  width: 1,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x8000E0FF),
                    blurRadius: 15,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF060D18),
                  borderRadius: BorderRadius.circular(100),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x6600E0FF),
                      blurRadius: 20,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.emoji_events,
                  color: Colors.blueGrey,
                  size: 60,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class _FloatingIcon extends StatelessWidget {
  final IconData icon;
  final double size;
  const _FloatingIcon(this.icon, {this.size = 24});
  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: const Color(0x9900E0FF), size: size);
  }
}
// ─── NEXT button ──────────────────────────────────────────────────────────────
class _NextButton extends StatefulWidget {
  @override
  State<_NextButton> createState() => _NextButtonState();
}
class _NextButtonState extends State<_NextButton> {
  bool _pressed = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const NameScreen(),
          ),
        );
      },
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF00D4FF), Color(0xFF00D4FF)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(
                color: Color(0x6600E0FF),
                blurRadius: 20,
                spreadRadius: 0,
              ),
            ],
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 32),
              Expanded(
                child: Text(
                  'NEXT',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 3,
                    fontFamily: 'Times New Roman',
                  ),
                ),
              ),
              Icon(Icons.arrow_forward, color: Colors.white, size: 20),
              SizedBox(width: 20),
            ],
          ),
        ),
      ),
    );
  }
}
// ─── Pagination dots ──────────────────────────────────────────────────────────
class _PaginationDots extends StatelessWidget {
  final int current;
  final int total;
  const _PaginationDots({required this.current, required this.total});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final isActive = i + 1 == current;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 32 : 20,
          height: 4,
          decoration: BoxDecoration(
            color: isActive ? Colors.blueGrey : const Color(0x33FFFFFF),
            borderRadius: BorderRadius.circular(100),
            boxShadow: isActive
                ? const [
              BoxShadow(
                color: Colors.blueGrey,
                blurRadius: 8,
                spreadRadius: 0,
              )
            ]
                : null,
          ),
        );
      }),
    );
  }
}