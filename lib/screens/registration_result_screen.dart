import 'package:flutter/material.dart';

import '../models/registration_data.dart';
import '../theme/app_theme.dart';
import '../widgets/primary_button.dart';

class RegistrationResultScreen extends StatelessWidget {
  const RegistrationResultScreen({super.key, required this.data});

  final RegistrationData data;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(color: AppColors.background),
            ),
          ),
          Positioned(
            top: -140,
            left: -80,
            child: _glow(AppColors.gold.withValues(alpha: 0.16), 380),
          ),
          Positioned(
            bottom: -160,
            right: -100,
            child: _glow(AppColors.gold.withValues(alpha: 0.10), 440),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 32,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildBadge(),
                      const SizedBox(height: 24),
                      Text(
                        'Pendaftaran Berhasil',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Terima kasih, ${data.name}. Akun Anda telah terdaftar.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 28),
                      _buildSummaryCard(context),
                      const SizedBox(height: 28),
                      PrimaryButton(
                        label: 'Daftar Lagi',
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge() {
    return Center(
      child: Container(
        width: 76,
        height: 76,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [AppColors.gold, AppColors.goldLight],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.gold.withValues(alpha: 0.45),
              blurRadius: 34,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Icon(
          Icons.check_rounded,
          size: 40,
          color: AppColors.goldDark,
        ),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(AppTheme.radius + 4),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Column(
        children: [
          _row(
            context,
            icon: Icons.person_outline,
            label: 'Nama Lengkap',
            value: data.name,
          ),
          const _Divider(),
          _row(
            context,
            icon: Icons.mail_outline,
            label: 'Email',
            value: data.email,
          ),
          const _Divider(),
          _row(
            context,
            icon: Icons.lock_outline,
            label: 'Kata Sandi',
            value: '••••••••',
          ),
          const _Divider(),
          _row(
            context,
            icon: Icons.schedule_outlined,
            label: 'Waktu Pendaftaran',
            value: data.formattedRegisteredAt,
          ),
        ],
      ),
    );
  }

  Widget _row(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.gold.withValues(alpha: 0.12),
            ),
            child: Icon(icon, size: 18, color: AppColors.gold),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 3),
                Text(value, style: Theme.of(context).textTheme.bodyLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _glow(Color color, double size) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
          ),
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Divider(height: 1, color: AppColors.border),
    );
  }
}
