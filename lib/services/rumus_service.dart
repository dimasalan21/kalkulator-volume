import 'dart:math';

class RumusService {
  static const double pi = 3.141592653589793;

  /// Menghitung volume kubus
  /// V = s³
  static double hitungKubus({required double sisi}) {
    return pow(sisi, 3).toDouble();
  }

  /// Menghitung volume tabung
  /// V = π × r² × t
  static double hitungTabung({
    required double jariJari,
    required double tinggi,
  }) {
    return pi * pow(jariJari, 2) * tinggi;
  }

  /// Menghitung volume kerucut
  /// V = ⅓ × π × r² × t
  static double hitungKerucut({
    required double jariJari,
    required double tinggi,
  }) {
    return (1 / 3) * pi * pow(jariJari, 2) * tinggi;
  }

  /// Format angka hasil perhitungan
  static String formatVolume(double volume) {
    if (volume == volume.truncateToDouble()) {
      return volume.toStringAsFixed(0);
    }
    // Round to 4 decimal places
    return double.parse(volume.toStringAsFixed(4)).toString();
  }

  /// Format dengan pemisah ribuan
  static String formatVolumeReadable(double volume) {
    String formatted = formatVolume(volume);
    List<String> parts = formatted.split('.');
    String intPart = parts[0];
    String result = '';
    int count = 0;

    for (int i = intPart.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) {
        result = '.$result';
      }
      result = intPart[i] + result;
      count++;
    }

    if (parts.length > 1) {
      result = '$result,${parts[1]}';
    }

    return result;
  }
}
