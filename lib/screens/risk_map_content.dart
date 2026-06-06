import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class RiskMapContent extends StatelessWidget {
  const RiskMapContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Fake map with gradient zones
        CustomPaint(
          size: const Size(double.infinity, double.infinity),
          painter: _MockMapPainter(),
        ),

        // Top bar
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.background,
                  AppColors.background.withOpacity(0.9),
                  Colors.transparent,
                ],
              ),
            ),
            child: Row(
              children: [
                Text(
                  'Mapa de Risco',
                  style: GoogleFonts.inter(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.filter_list_outlined,
                      color: AppColors.textSecondary, size: 20),
                ),
              ],
            ),
          ),
        ),

        // User location dot
        Center(
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(color: Colors.blue.withOpacity(0.5), blurRadius: 10, spreadRadius: 4),
              ],
            ),
          ),
        ),

        // Risk alert popup
        Positioned(
          bottom: 100,
          left: 16,
          right: 16,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.riskCritical.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.warning_amber_rounded,
                      color: AppColors.riskCritical, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Risco muito alto',
                        style: GoogleFonts.inter(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Região com possibilidade de\nalagamentos e deslizamentos.',
                        style: GoogleFonts.inter(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Legend
        Positioned(
          bottom: 16,
          left: 16,
          right: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _LegendItem(color: AppColors.riskLow, label: 'Baixo'),
                _LegendItem(color: AppColors.riskModerate, label: 'Moderado'),
                _LegendItem(color: AppColors.riskHigh, label: 'Alto'),
                _LegendItem(color: AppColors.riskCritical, label: 'Muito alto'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendItem({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _MockMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Draw dark map background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF1A1C18),
    );

    // Draw grid lines (streets)
    final streetPaint = Paint()
      ..color = const Color(0xFF2D2F28)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), streetPaint);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), streetPaint);
    }

    // Thicker main roads
    final mainRoadPaint = Paint()
      ..color = const Color(0xFF3A3C35)
      ..strokeWidth = 3;
    canvas.drawLine(Offset(0, size.height * 0.4), Offset(size.width, size.height * 0.4), mainRoadPaint);
    canvas.drawLine(Offset(0, size.height * 0.65), Offset(size.width, size.height * 0.65), mainRoadPaint);
    canvas.drawLine(Offset(size.width * 0.35, 0), Offset(size.width * 0.35, size.height), mainRoadPaint);
    canvas.drawLine(Offset(size.width * 0.7, 0), Offset(size.width * 0.7, size.height), mainRoadPaint);

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Low risk zone (outermost)
    final lowPaint = Paint()
      ..color = AppColors.riskLow.withOpacity(0.15)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), 200, lowPaint);

    // Moderate zone
    final modPaint = Paint()
      ..color = AppColors.riskModerate.withOpacity(0.2)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx, cy), 140, modPaint);

    // High risk zone
    final highPaint = Paint()
      ..color = AppColors.riskHigh.withOpacity(0.25)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx + 20, cy - 20), 90, highPaint);

    // Critical zone
    final critPaint = Paint()
      ..color = AppColors.riskCritical.withOpacity(0.35)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(cx + 20, cy - 20), 45, critPaint);
  }

  @override
  bool shouldRepaint(_) => false;
}
