import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class SafeRoutesScreen extends StatefulWidget {
  const SafeRoutesScreen({super.key});

  @override
  State<SafeRoutesScreen> createState() => _SafeRoutesScreenState();
}

class _SafeRoutesScreenState extends State<SafeRoutesScreen> {
  int _selectedMode = 1; // 0=car, 1=walk, 2=bike

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Rotas Seguras',
          style: GoogleFonts.inter(
            color: AppColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search inputs
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _LocationInput(
                  icon: Icons.my_location,
                  hint: 'Minha localização',
                  color: AppColors.primary,
                ),
                const SizedBox(height: 10),
                _LocationInput(
                  icon: Icons.location_on,
                  hint: 'Abrigo mais próximo',
                  color: AppColors.riskLow,
                ),
              ],
            ),
          ),

          // Transport mode selector
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _TransportMode(
                  icon: Icons.directions_car_outlined,
                  selected: _selectedMode == 0,
                  onTap: () => setState(() => _selectedMode = 0),
                ),
                const SizedBox(width: 12),
                _TransportMode(
                  icon: Icons.directions_walk_outlined,
                  selected: _selectedMode == 1,
                  onTap: () => setState(() => _selectedMode = 1),
                ),
                const SizedBox(width: 12),
                _TransportMode(
                  icon: Icons.directions_bike_outlined,
                  selected: _selectedMode == 2,
                  onTap: () => setState(() => _selectedMode = 2),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Mock Map with Route
          Expanded(
            child: Stack(
              children: [
                CustomPaint(
                  size: const Size(double.infinity, double.infinity),
                  painter: _RoutePainter(),
                ),

                // Route info card at bottom
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.border,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rota sugerida',
                                  style: GoogleFonts.inter(
                                    color: AppColors.textMuted,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  '15 min  (1,2 km)',
                                  style: GoogleFonts.inter(
                                    color: AppColors.textPrimary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Caminhando',
                                  style: GoogleFonts.inter(
                                    color: AppColors.textSecondary,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        PrimaryButton(
                          text: 'Iniciar navegação',
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Navegação iniciada!'),
                                backgroundColor: AppColors.success,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationInput extends StatelessWidget {
  final IconData icon;
  final String hint;
  final Color color;

  const _LocationInput({
    required this.icon,
    required this.hint,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Text(
            hint,
            style: GoogleFonts.inter(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
          const Spacer(),
          const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 18),
        ],
      ),
    );
  }
}

class _TransportMode extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TransportMode({
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Icon(
          icon,
          color: selected ? Colors.white : AppColors.textSecondary,
          size: 22,
        ),
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Dark map background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF1A1C18),
    );

    // Grid
    final gridPaint = Paint()
      ..color = const Color(0xFF2A2C25)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 35) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 35) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Main roads
    final roadPaint = Paint()
      ..color = const Color(0xFF3A3C35)
      ..strokeWidth = 4;
    canvas.drawLine(Offset(0, size.height * 0.35), Offset(size.width, size.height * 0.35), roadPaint);
    canvas.drawLine(Offset(0, size.height * 0.6), Offset(size.width, size.height * 0.6), roadPaint);
    canvas.drawLine(Offset(size.width * 0.3, 0), Offset(size.width * 0.3, size.height), roadPaint);
    canvas.drawLine(Offset(size.width * 0.7, 0), Offset(size.width * 0.7, size.height), roadPaint);

    // Route path
    final routePath = Path();
    routePath.moveTo(size.width * 0.2, size.height * 0.75);
    routePath.lineTo(size.width * 0.2, size.height * 0.35);
    routePath.lineTo(size.width * 0.55, size.height * 0.35);
    routePath.lineTo(size.width * 0.55, size.height * 0.2);

    canvas.drawPath(
      routePath,
      Paint()
        ..color = AppColors.riskLow
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Start marker
    canvas.drawCircle(
      Offset(size.width * 0.2, size.height * 0.75),
      8,
      Paint()..color = AppColors.primary,
    );
    canvas.drawCircle(
      Offset(size.width * 0.2, size.height * 0.75),
      5,
      Paint()..color = Colors.white,
    );

    // End marker (shelter)
    final markerPaint = Paint()..color = AppColors.riskLow;
    canvas.drawCircle(Offset(size.width * 0.55, size.height * 0.2), 14, markerPaint);
    canvas.drawCircle(
      Offset(size.width * 0.55, size.height * 0.2),
      10,
      Paint()..color = const Color(0xFF1A1C18),
    );
    canvas.drawCircle(
      Offset(size.width * 0.55, size.height * 0.2),
      5,
      Paint()..color = AppColors.riskLow,
    );
  }

  @override
  bool shouldRepaint(_) => false;
}
