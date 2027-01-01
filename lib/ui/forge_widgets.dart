// Stays on flutter/material until flex_color_picker supports material_ui.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// The Splash GenX mark: a dashed safe-zone square with a sparkle, on an
/// azure tile.
class ForgeMark extends StatelessWidget {
  const ForgeMark({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Forge.azure,
        borderRadius: BorderRadius.circular(size / 3),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A0F172A),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: CustomPaint(painter: _MarkPainter()),
    );
  }
}

class _MarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Drawn on the 36 × 36 grid of the Stitch SVG, inset to a 24 px glyph.
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(size.width * (24 / 36) / 36);
    canvas.translate(-18, -18);

    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.75;
    final square = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 6, 24, 24),
          const Radius.circular(6),
        ),
      );
    for (final metric in square.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 5) {
        canvas.drawPath(metric.extractPath(d, d + 3), stroke);
      }
    }

    final sparkle = Path()
      ..moveTo(18, 10)
      ..lineTo(20.5, 15.5)
      ..lineTo(26, 18)
      ..lineTo(20.5, 20.5)
      ..lineTo(18, 26)
      ..lineTo(15.5, 20.5)
      ..lineTo(10, 18)
      ..lineTo(15.5, 15.5)
      ..close();
    canvas.drawPath(sparkle, Paint()..color = Colors.white);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => false;
}

/// Small monospace label in a pill, e.g. "iOS AppIcon".
class SpecChip extends StatelessWidget {
  const SpecChip(
    this.label, {
    super.key,
    this.background,
    this.foreground,
    this.radius = 999,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
  });

  final String label;
  final Color? background;
  final Color? foreground;
  final double radius;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final c = ForgeColors.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: background ?? c.panelMuted,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: c.lineSubtle),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: foreground ?? c.inkMuted),
      ),
    );
  }
}

/// White card with the Forge border and a faint shadow.
class ForgePanel extends StatelessWidget {
  const ForgePanel({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    final c = ForgeColors.of(context);
    return Container(
      padding: padding,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: c.panel,
        borderRadius: BorderRadius.circular(Forge.cardRadius),
        border: Border.all(color: c.lineSubtle),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D0F172A),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: child,
    );
  }
}
