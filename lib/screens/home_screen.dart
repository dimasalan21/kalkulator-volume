import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/bangun_model.dart';
import '../routes/app_routes.dart';
import '../utils/constants.dart';
import '../utils/theme_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDark = themeProvider.isDarkMode;

    return Scaffold(
      backgroundColor: AppConstants.bgPrimary(isDark),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              _buildHeader(context, isDark, themeProvider),
              const SizedBox(height: 40),
              _buildSubtitle(isDark),
              const SizedBox(height: 32),
              _buildBangunList(context, isDark),
              const SizedBox(height: 32),
              _buildInfoCard(isDark),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark, ThemeProvider themeProvider) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: AppConstants.primaryGradient,
            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            boxShadow: [BoxShadow(color: AppConstants.accentColor.withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: const Icon(Icons.view_in_ar_rounded, color: Colors.white, size: 28),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Kalkulator', style: TextStyle(color: AppConstants.txtSecondary(isDark), fontSize: 16, fontWeight: FontWeight.w500)),
              Text('Volume\nBangun Ruang', style: TextStyle(color: AppConstants.txtPrimary(isDark), fontSize: 28, fontWeight: FontWeight.w800, height: 1.1, letterSpacing: -1)),
            ],
          ),
        ),
        // ── Tombol toggle tema ──────────────────────────────
        GestureDetector(
          onTap: () => themeProvider.toggleTheme(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: AppConstants.bgSecondary(isDark),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppConstants.borderCol(isDark)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                key: ValueKey(isDark),
                color: isDark ? const Color(0xFFFBBF24) : AppConstants.accentSecondary,
                size: 22,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubtitle(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: AppConstants.bgSecondary(isDark),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: AppConstants.borderCol(isDark)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: AppConstants.accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.info_outline_rounded, color: AppConstants.accentColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Pilih bangun ruang di bawah untuk menghitung volumenya dengan rumus yang tepat.',
              style: TextStyle(color: AppConstants.txtSecondary(isDark), fontSize: 13, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBangunList(BuildContext context, bool isDark) {
    final items = [
      {'model': BangunModel.allBangun[0], 'route': AppRoutes.kubus,   'icon': Icons.crop_square_rounded},
      {'model': BangunModel.allBangun[1], 'route': AppRoutes.tabung,  'icon': Icons.pending_rounded},
      {'model': BangunModel.allBangun[2], 'route': AppRoutes.kerucut, 'icon': Icons.change_history_rounded},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Pilih Bangun Ruang', style: TextStyle(color: AppConstants.txtPrimary(isDark), fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 16),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildBangunCard(context, isDark: isDark, model: item['model'] as BangunModel, route: item['route'] as String, icon: item['icon'] as IconData),
        )),
      ],
    );
  }

  Widget _buildBangunCard(BuildContext context, {required bool isDark, required BangunModel model, required String route, required IconData icon}) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        decoration: BoxDecoration(
          color: AppConstants.bgSecondary(isDark),
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          border: Border.all(color: AppConstants.borderCol(isDark)),
          boxShadow: isDark ? [] : [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(
              width: 56, height: 56,
              decoration: BoxDecoration(gradient: model.gradient, borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                boxShadow: [BoxShadow(color: model.gradient.colors.first.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))]),
              child: Icon(icon, color: Colors.white, size: 26),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(model.name, style: TextStyle(color: AppConstants.txtPrimary(isDark), fontSize: 17, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(model.description, style: TextStyle(color: AppConstants.txtSecondary(isDark), fontSize: 12, height: 1.4)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: model.gradient.colors.first.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                    child: Text(model.rumus, style: TextStyle(color: model.gradient.colors.first, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: AppConstants.borderCol(isDark), borderRadius: BorderRadius.circular(8)),
              child: Icon(Icons.arrow_forward_ios_rounded, color: AppConstants.txtSecondary(isDark), size: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [AppConstants.accentColor.withOpacity(0.1), AppConstants.accentSecondary.withOpacity(0.1)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: AppConstants.accentColor.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline_rounded, color: AppConstants.accentColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tips Penggunaan', style: TextStyle(color: AppConstants.txtPrimary(isDark), fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Text('Masukkan nilai dalam satuan yang konsisten (cm, m, dll) untuk hasil yang akurat.', style: TextStyle(color: AppConstants.txtSecondary(isDark), fontSize: 12, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}