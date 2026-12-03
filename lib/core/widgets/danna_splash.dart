// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_motion.dart';
import '../theme/app_spacing.dart';

class DannaSplashScreen extends StatefulWidget {
  const DannaSplashScreen({super.key});

  @override
  State<DannaSplashScreen> createState() => _DannaSplashScreenState();
}

class _DannaSplashScreenState extends State<DannaSplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _markReveal;
  late final Animation<double> _nameReveal;
  late final Animation<double> _taglineReveal;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: AppMotion.splash)
      ..forward();
    _markReveal = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.08, 0.58, curve: Curves.easeOutCubic),
    );
    _nameReveal = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.52, 0.78, curve: Curves.easeOutCubic),
    );
    _taglineReveal = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.72, 0.92, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reduceMotion && _controller.isAnimating) _controller.stop();
    final reveal = reduceMotion ? 1.0 : _markReveal.value;

    return ColoredBox(
      key: const ValueKey<String>('danna-splash-background'),
      color: Colors.white,
      child: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppColors.softHeroGradient),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                SizedBox(
                  width: 212,
                  height: 212,
                  child: CustomPaint(
                    painter: _DannaRevealPainter(reveal: reveal),
                    child: ClipRect(
                      clipper: _LogoRevealClipper(reveal),
                      child: Image.asset(
                        'assets/images/danna_logo.png',
                        width: 212,
                        height: 212,
                        fit: BoxFit.contain,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                ClipRect(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    heightFactor: reduceMotion ? 1 : _nameReveal.value,
                    widthFactor: reduceMotion ? 1 : _nameReveal.value,
                    child: Opacity(
                      opacity: reduceMotion ? 1 : _nameReveal.value,
                      child: const Text(
                        'DANNA',
                        style: TextStyle(
                          color: AppColors.navy,
                          fontSize: 30,
                          height: 1,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 7,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                ClipRect(
                  child: Align(
                    alignment: AlignmentDirectional.bottomCenter,
                    heightFactor: reduceMotion ? 1 : _taglineReveal.value,
                    child: Opacity(
                      opacity: reduceMotion ? 1 : _taglineReveal.value,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.xl,
                        ),
                        child: Text(
                          'Connecting Care. Protecting Beginnings.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.onSurfaceMuted,
                            fontSize: 13,
                            height: 1.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LogoRevealClipper extends CustomClipper<Rect> {
  const _LogoRevealClipper(this.progress);

  final double progress;

  @override
  Rect getClip(Size size) => Rect.fromLTWH(
    0,
    size.height * (1 - progress),
    size.width,
    size.height * progress,
  );

  @override
  bool shouldReclip(_LogoRevealClipper oldClipper) =>
      oldClipper.progress != progress;
}

class _DannaRevealPainter extends CustomPainter {
  const _DannaRevealPainter({required this.reveal});

  final double reveal;

  @override
  void paint(Canvas canvas, Size size) {
    if (reveal <= 0) return;
    final paint = Paint()
      ..color = AppColors.brandBlue.withValues(alpha: 0.24)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(size.width * 0.12, size.height * 0.82);
    path.cubicTo(
      size.width * 0.28,
      size.height * 0.58,
      size.width * 0.18,
      size.height * 0.28,
      size.width * 0.52,
      size.height * 0.12,
    );
    path.cubicTo(
      size.width * 0.82,
      size.height * 0.24,
      size.width * 0.72,
      size.height * 0.68,
      size.width * 0.88,
      size.height * 0.82,
    );
    canvas.drawPath(_partialPath(path, reveal), paint);
  }

  Path _partialPath(Path path, double progress) {
    final metrics = path.computeMetrics().single;
    return metrics.extractPath(0, metrics.length * progress);
  }

  @override
  bool shouldRepaint(_DannaRevealPainter oldDelegate) =>
      oldDelegate.reveal != reveal;
}
