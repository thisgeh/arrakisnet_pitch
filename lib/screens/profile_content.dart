import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/mock_data.dart';
import 'login_screen.dart';

class ProfileContent extends StatefulWidget {
  const ProfileContent({super.key});

  @override
  State<ProfileContent> createState() => _ProfileContentState();
}

class _ProfileContentState extends State<ProfileContent> {
  bool _notificationsEnabled = true;
  bool _offlineMode = false;

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // User avatar + name
          const SizedBox(height: 8),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceVariant,
              border: Border.all(color: AppColors.border, width: 2),
            ),
            child: const Icon(Icons.person, color: AppColors.textSecondary, size: 34),
          ),
          const SizedBox(height: 12),
          Text(
            user.name,
            style: GoogleFonts.inter(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            user.email,
            style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13),
          ),

          const SizedBox(height: 28),

          // Options list
          _Section(
            children: [
              _ProfileOption(
                icon: Icons.person_outline,
                label: 'Meus dados',
                onTap: () {},
              ),
              const Divider(color: AppColors.divider, height: 1),
              _ProfileOption(
                icon: Icons.phone_outlined,
                label: 'Contatos de emergência',
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 16),

          _Section(
            children: [
              _ProfileToggle(
                icon: Icons.notifications_outlined,
                label: 'Notificações',
                value: _notificationsEnabled,
                onChanged: (v) => setState(() => _notificationsEnabled = v),
              ),
              const Divider(color: AppColors.divider, height: 1),
              _ProfileToggle(
                icon: Icons.wifi_off_outlined,
                label: 'Modo offline',
                value: _offlineMode,
                onChanged: (v) => setState(() => _offlineMode = v),
              ),
            ],
          ),

          const SizedBox(height: 16),

          _Section(
            children: [
              _ProfileOption(
                icon: Icons.help_outline,
                label: 'Ajuda e suporte',
                onTap: () {},
              ),
              const Divider(color: AppColors.divider, height: 1),
              _ProfileOption(
                icon: Icons.info_outline,
                label: 'Sobre o ArrakisNet',
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 16),

          _Section(
            children: [
              _ProfileOption(
                icon: Icons.logout_outlined,
                label: 'Sair da conta',
                color: AppColors.sosRed,
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 32),

          Text(
            'ArrakisNet v1.0.0',
            style: GoogleFonts.inter(
              color: AppColors.textMuted,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final List<Widget> children;

  const _Section({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }
}

class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _ProfileOption({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.textPrimary;
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Icon(icon, color: c, size: 22),
      title: Text(
        label,
        style: GoogleFonts.inter(color: c, fontSize: 14, fontWeight: FontWeight.w500),
      ),
      trailing: Icon(
        Icons.chevron_right,
        color: color != null ? c.withOpacity(0.5) : AppColors.textMuted,
        size: 20,
      ),
    );
  }
}

class _ProfileToggle extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ProfileToggle({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      leading: Icon(icon, color: AppColors.textPrimary, size: 22),
      title: Text(
        label,
        style: GoogleFonts.inter(
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primary.withOpacity(0.3)
              : AppColors.border,
        ),
      ),
    );
  }
}
