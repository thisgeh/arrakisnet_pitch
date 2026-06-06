import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import '../widgets/shared_widgets.dart';

class OperationalPanelContent extends StatelessWidget {
  const OperationalPanelContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Painel Operacional',
            style: GoogleFonts.inter(
              color: AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),

          // Stats grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.4,
            children: [
              StatCard(
                label: 'SOS ativos',
                value: '${MockData.activeSos}',
                valueColor: AppColors.sosRed,
                backgroundColor: AppColors.sosRed.withOpacity(0.08),
              ),
              StatCard(
                label: 'Pessoas em risco',
                value: '${MockData.peopleAtRisk}',
                valueColor: AppColors.riskHigh,
                backgroundColor: AppColors.riskHigh.withOpacity(0.08),
              ),
              StatCard(
                label: 'Ocorrências',
                value: '${MockData.incidents}',
                valueColor: AppColors.warning,
                backgroundColor: AppColors.warning.withOpacity(0.08),
              ),
              StatCard(
                label: 'Equipes em campo',
                value: '${MockData.teamsInField}',
                valueColor: AppColors.success,
                backgroundColor: AppColors.success.withOpacity(0.08),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Occurrences map
          SectionHeader(
            title: 'Mapa de ocorrências',
            action: 'Ver tudo',
            onAction: () {},
          ),
          const SizedBox(height: 12),

          Container(
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
              color: const Color(0xFF1A1C18),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: CustomPaint(
                painter: _OccurrenceMapPainter(),
                child: Stack(
                  children: [
                    // Cluster badges
                    Positioned(
                      top: 55, left: 42,
                      child: _ClusterBadge(count: 8, color: AppColors.riskCritical),
                    ),
                    Positioned(
                      top: 80, left: 160,
                      child: _ClusterBadge(count: 7, color: AppColors.riskHigh),
                    ),
                    Positioned(
                      top: 130, left: 100,
                      child: _ClusterBadge(count: 3, color: AppColors.riskHigh),
                    ),
                    Positioned(
                      top: 100, right: 60,
                      child: _ClusterBadge(count: 3, color: AppColors.warning),
                    ),
                    Positioned(
                      top: 60, right: 40,
                      child: _ClusterBadge(count: 3, color: AppColors.warning),
                    ),
                    Positioned(
                      bottom: 40, left: 80,
                      child: _ClusterBadge(count: 3, color: AppColors.riskHigh),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Active SOS list
          SectionHeader(title: 'SOS Ativos Recentes'),
          const SizedBox(height: 12),
          ..._mockSosList.map((sos) => _SosListItem(sos: sos)),

          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(
                'Ver todas as ocorrências',
                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

final _mockSosList = [
  (name: 'Maria Santos', location: 'R. das Flores, 45', time: '09:15', status: 'Equipe enviada'),
  (name: 'João Silva', location: 'Av. Brasil, 320', time: '09:02', status: 'Em análise'),
  (name: 'Ana Oliveira', location: 'R. Central, 88', time: '08:50', status: 'Recebido'),
];

class _SosListItem extends StatelessWidget {
  final ({String name, String location, String time, String status}) sos;

  const _SosListItem({required this.sos});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.sosRed.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.sos_rounded, color: AppColors.sosRed, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sos.name,
                  style: GoogleFonts.inter(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  sos.location,
                  style: GoogleFonts.inter(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                sos.time,
                style: GoogleFonts.inter(color: AppColors.textMuted, fontSize: 11),
              ),
              const SizedBox(height: 3),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  sos.status,
                  style: GoogleFonts.inter(
                    color: AppColors.primary,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ClusterBadge extends StatelessWidget {
  final int count;
  final Color color;

  const _ClusterBadge({required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.background, width: 2),
      ),
      child: Center(
        child: Text(
          '$count',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _OccurrenceMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF1A1C18),
    );

    final grid = Paint()
      ..color = const Color(0xFF252720)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 25) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 25) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final road = Paint()
      ..color = const Color(0xFF333530)
      ..strokeWidth = 3;
    canvas.drawLine(Offset(0, size.height * 0.4), Offset(size.width, size.height * 0.4), road);
    canvas.drawLine(Offset(0, size.height * 0.7), Offset(size.width, size.height * 0.7), road);
    canvas.drawLine(Offset(size.width * 0.35, 0), Offset(size.width * 0.35, size.height), road);
    canvas.drawLine(Offset(size.width * 0.65, 0), Offset(size.width * 0.65, size.height), road);
  }

  @override
  bool shouldRepaint(_) => false;
}
