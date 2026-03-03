import 'package:flutter/material.dart';
import '../utils/constants.dart';

enum BangunRuang { kubus, tabung, kerucut }

class BangunModel {
  final BangunRuang type;
  final String name;
  final String emoji;
  final String description;
  final LinearGradient gradient;
  final List<String> inputLabels;
  final List<String> inputHints;
  final String rumus;

  const BangunModel({
    required this.type,
    required this.name,
    required this.emoji,
    required this.description,
    required this.gradient,
    required this.inputLabels,
    required this.inputHints,
    required this.rumus,
  });

  static const List<BangunModel> allBangun = [
    BangunModel(
      type: BangunRuang.kubus,
      name: 'Kubus',
      emoji: '⬛',
      description: 'Bangun ruang dengan 6 sisi persegi yang sama',
      gradient: AppConstants.kubusGradient,
      inputLabels: ['Sisi (s)'],
      inputHints: ['Masukkan panjang sisi'],
      rumus: 'V = s³',
    ),
    BangunModel(
      type: BangunRuang.tabung,
      name: 'Tabung',
      emoji: '🥫',
      description: 'Bangun ruang dengan alas dan tutup berbentuk lingkaran',
      gradient: AppConstants.tabungGradient,
      inputLabels: ['Jari-jari (r)', 'Tinggi (t)'],
      inputHints: ['Masukkan jari-jari', 'Masukkan tinggi'],
      rumus: 'V = π × r² × t',
    ),
    BangunModel(
      type: BangunRuang.kerucut,
      name: 'Kerucut',
      emoji: '🍦',
      description: 'Bangun ruang dengan alas lingkaran dan sisi miring',
      gradient: AppConstants.kerucutGradient,
      inputLabels: ['Jari-jari (r)', 'Tinggi (t)'],
      inputHints: ['Masukkan jari-jari', 'Masukkan tinggi'],
      rumus: 'V = ⅓ × π × r² × t',
    ),
  ];
}
