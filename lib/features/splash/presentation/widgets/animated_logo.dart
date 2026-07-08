import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';

/// Ícone de marca do VisionFlow: um anel em gradiente que sugere o
/// "obturador"/aperture de uma lente, com o traço se desenhando na entrada.
class AnimatedLogoMark extends StatelessWidget {
  final double progress;
  final double size;

  const AnimatedLogoMark({super.key, required this.progress, this.size = 96});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _AperturePainter(progress: progress),
      ),
    );
  }
}

class _AperturePainter extends CustomPainter {
  final double progress;

  _AperturePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2;
    final strokeWidth = size.width * 0.09;

    final gradient = SweepGradient(
      startAngle: -1.5708,
      colors: const [
        AppColors.primary,
        AppColors.secondary,
        AppColors.tertiary,
        AppColors.primary,
      ],
      transform: const GradientRotation(-1.5708),
    );

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = gradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      );

    const sweep = 6.2832; // 2π
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - strokeWidth / 2),
      -1.5708,
      sweep * progress,
      false,
      paint,
    );

    // Núcleo central pulsante sutil, simboliza a "lente".
    final corePaint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.16 * progress);
    canvas.drawCircle(center, radius * 0.42, corePaint);
  }

  @override
  bool shouldRepaint(covariant _AperturePainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// Título "VisionFlow" revelado letra a letra com leve deslizamento e
/// desfoque de entrada, seguido de um brilho (shimmer) em gradiente.
class AnimatedBrandTitle extends StatelessWidget {
  final double progress;

  const AnimatedBrandTitle({super.key, required this.progress});

  static const String _text = 'VisionFlow';

  @override
  Widget build(BuildContext context) {
    final letters = _text.split('');
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(letters.length, (index) {
        final letterStart = index / letters.length;
        final letterEnd = letterStart + (1 / letters.length);
        final letterProgress =
            ((progress - letterStart) / (letterEnd - letterStart))
                .clamp(0.0, 1.0);

        return Opacity(
          opacity: letterProgress,
          child: Transform.translate(
            offset: Offset(0, (1 - letterProgress) * 12),
            child: Text(
              letters[index],
              style: GoogleFonts.manrope(
                fontSize: 34,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
                color: Colors.white,
              ),
            ),
          ),
        );
      }),
    );
  }
}
