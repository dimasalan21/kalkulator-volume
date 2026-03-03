# Kalkulator Volume Bangun Ruang

Aplikasi Flutter untuk menghitung volume bangun ruang (Kubus, Tabung, dan Kerucut).

## Fitur
- Hitung volume **Kubus** (V = s³)
- Hitung volume **Tabung** (V = π × r² × t)
- Hitung volume **Kerucut** (V = ⅓ × π × r² × t)
- UI dark mode modern
- Validasi input
- Tampilan rumus interaktif

## Cara Menjalankan

### Prasyarat
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0

### Instalasi

```bash
# Clone repository
git clone https://github.com/username/kalkulator_volume.git
cd kalkulator_volume

# Install dependencies
flutter pub get

# Jalankan aplikasi
flutter run
```

## Struktur Folder

```
kalkulator_volume/
├── lib/
│   ├── main.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── kubus_screen.dart
│   │   ├── tabung_screen.dart
│   │   └── kerucut_screen.dart
│   ├── widgets/
│   │   ├── custom_textfield.dart
│   │   ├── result_card.dart
│   │   └── custom_button.dart
│   ├── models/
│   │   └── bangun_model.dart
│   ├── services/
│   │   └── rumus_service.dart
│   ├── utils/
│   │   └── constants.dart
│   └── routes/
│       └── app_routes.dart
├── assets/
│   └── images/
├── pubspec.yaml
└── README.md
```

## Rumus yang Digunakan

| Bangun Ruang | Rumus |
|---|---|
| Kubus | V = s³ |
| Tabung | V = π × r² × t |
| Kerucut | V = ⅓ × π × r² × t |

## Teknologi
- Flutter 3.x
- Dart 3.x
- Material Design 3
