import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/bangun_model.dart';
import '../services/rumus_service.dart';
import '../utils/constants.dart';
import '../utils/theme_provider.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/result_card.dart';
import '../widgets/custom_button.dart';

class KerucutScreen extends StatefulWidget {
  const KerucutScreen({super.key});

  @override
  State<KerucutScreen> createState() => _KerucutScreenState();
}

class _KerucutScreenState extends State<KerucutScreen> {
  final TextEditingController _radiusController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  String _hasil = '0';
  bool _hasResult = false;
  String _errorMessage = '';

  final BangunModel _model = BangunModel.allBangun[2];

  @override
  void dispose() {
    _radiusController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }

  void _hitung() {
    setState(() => _errorMessage = '');
    final String rText = _radiusController.text.trim();
    final String tText = _tinggiController.text.trim();
    if (rText.isEmpty || tText.isEmpty) {
      setState(() => _errorMessage = 'Mohon masukkan semua nilai');
      return;
    }
    final double? r = double.tryParse(rText);
    final double? t = double.tryParse(tText);
    if (r == null || r <= 0 || t == null || t <= 0) {
      setState(() => _errorMessage = 'Nilai jari-jari dan tinggi harus angka positif');
      return;
    }
    final double volume = RumusService.hitungKerucut(jariJari: r, tinggi: t);
    setState(() {
      _hasil = RumusService.formatVolume(volume);
      _hasResult = true;
    });
  }

  void _reset() {
    setState(() {
      _radiusController.clear();
      _tinggiController.clear();
      _hasil = '0';
      _hasResult = false;
      _errorMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Provider.of<ThemeProvider>(context).isDarkMode;

    return Scaffold(
      backgroundColor: AppConstants.bgPrimary(isDark),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppBar(context, isDark),
              const SizedBox(height: 32),
              _buildIllustration(isDark),
              const SizedBox(height: 32),
              _buildInputSection(isDark),
              const SizedBox(height: 24),
              if (_errorMessage.isNotEmpty) _buildError(),
              if (_hasResult) ...[
                const SizedBox(height: 8),
                ResultCard(
                  volume: _hasil,
                  rumus: 'V = ⅓ × π × ${_radiusController.text}² × ${_tinggiController.text}',
                  satuan: 'cm³ (centimeter kubik)',
                  gradient: _model.gradient,
                ),
                const SizedBox(height: 16),
              ],
              const SizedBox(height: 8),
              CustomButton(
                label: 'Hitung Volume',
                onPressed: _hitung,
                gradient: _model.gradient,
                icon: Icons.calculate_rounded,
              ),
              const SizedBox(height: 12),
              CustomButton(
                label: 'Reset',
                onPressed: _reset,
                isOutlined: true,
                icon: Icons.refresh_rounded,
              ),
              const SizedBox(height: 32),
              _buildRumusCard(isDark),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, bool isDark) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppConstants.bgSecondary(isDark),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppConstants.borderCol(isDark)),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppConstants.txtPrimary(isDark),
              size: 18,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Volume',
              style: TextStyle(
                color: AppConstants.txtSecondary(isDark),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              _model.name,
              style: TextStyle(
                color: AppConstants.txtPrimary(isDark),
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIllustration(bool isDark) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        color: AppConstants.bgSecondary(isDark),
        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
        border: Border.all(color: AppConstants.borderCol(isDark)),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: _model.gradient,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: _model.gradient.colors.first.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(Icons.change_history_rounded, color: Colors.white, size: 40),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _model.name,
                  style: TextStyle(
                    color: AppConstants.txtPrimary(isDark),
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _model.description,
                  style: TextStyle(
                    color: AppConstants.txtSecondary(isDark),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppConstants.successColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'V = ⅓ × π × r² × t',
                    style: TextStyle(
                      color: AppConstants.successColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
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

  Widget _buildInputSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Masukkan Ukuran',
          style: TextStyle(
            color: AppConstants.txtPrimary(isDark),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Jari-jari (r)',
          hint: 'Contoh: 7',
          controller: _radiusController,
          onChanged: (_) => setState(() => _errorMessage = ''),
        ),
        const SizedBox(height: 16),
        CustomTextField(
          label: 'Tinggi (t)',
          hint: 'Contoh: 10',
          controller: _tinggiController,
          onChanged: (_) => setState(() => _errorMessage = ''),
        ),
      ],
    );
  }

  Widget _buildError() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFF4D4D).withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
        border: Border.all(color: const Color(0xFFFF4D4D).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline_rounded, color: Color(0xFFFF4D4D), size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _errorMessage,
              style: const TextStyle(color: Color(0xFFFF4D4D), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRumusCard(bool isDark) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: AppConstants.bgSecondary(isDark),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: AppConstants.borderCol(isDark)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cara Menghitung',
            style: TextStyle(
              color: AppConstants.txtPrimary(isDark),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          _buildStep('1', 'Tentukan jari-jari alas kerucut (r)', isDark),
          _buildStep('2', 'Tentukan tinggi kerucut (t)', isDark),
          _buildStep('3', 'Gunakan nilai π = 3.14159265...', isDark),
          _buildStep('4', 'Hitung: V = (1/3) × π × r² × t', isDark),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppConstants.successColor.withOpacity(0.07),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text(
                'V = ⅓ × π × r² × t',
                style: TextStyle(
                  color: AppConstants.successColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(String number, String text, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              gradient: _model.gradient,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: AppConstants.txtSecondary(isDark),
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}