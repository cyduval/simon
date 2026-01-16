import 'package:flutter/material.dart';

enum GameModeType {
  classic,
  advanced1,
  advanced2,
  advanced3,
}

class GameMode {
  final GameModeType type;
  final String nameKey;
  final String descriptionKey;
  final int colorCount;
  final List<Color> colors;
  final List<Color> activeColors;
  final IconData icon;
  final double speedMultiplier;

  const GameMode({
    required this.type,
    required this.nameKey,
    required this.descriptionKey,
    required this.colorCount,
    required this.colors,
    required this.activeColors,
    required this.icon,
    this.speedMultiplier = 1.0,
  });

  static final classic = GameMode(
    type: GameModeType.classic,
    nameKey: 'classic',
    descriptionKey: 'classic_desc',
    colorCount: 4,
    colors: const [
      Color(0xFF2E7D32), // Vert
      Color(0xFFC62828), // Rouge
      Color(0xFFF9A825), // Jaune
      Color(0xFF1565C0), // Bleu
    ],
    activeColors: const [
      Color(0xFF66BB6A), // Vert clair
      Color(0xFFEF5350), // Rouge clair
      Color(0xFFFFEE58), // Jaune clair
      Color(0xFF42A5F5), // Bleu clair
    ],
    icon: Icons.play_circle_outline,
  );

  static final advanced1 = GameMode(
    type: GameModeType.advanced1,
    nameKey: 'advanced1',
    descriptionKey: 'advanced1_desc',
    colorCount: 6,
    colors: const [
      Color(0xFF2E7D32), // Vert
      Color(0xFFC62828), // Rouge
      Color(0xFFF9A825), // Jaune
      Color(0xFF1565C0), // Bleu
      Color(0xFF6A1B9A), // Violet
      Color(0xFFE65100), // Orange
    ],
    activeColors: const [
      Color(0xFF66BB6A),
      Color(0xFFEF5350),
      Color(0xFFFFEE58),
      Color(0xFF42A5F5),
      Color(0xFFAB47BC),
      Color(0xFFFF9800),
    ],
    icon: Icons.hexagon_outlined,
    speedMultiplier: 0.9,
  );

  static final advanced2 = GameMode(
    type: GameModeType.advanced2,
    nameKey: 'advanced2',
    descriptionKey: 'advanced2_desc',
    colorCount: 8,
    colors: const [
      Color(0xFF2E7D32), // Vert
      Color(0xFFC62828), // Rouge
      Color(0xFFF9A825), // Jaune
      Color(0xFF1565C0), // Bleu
      Color(0xFF6A1B9A), // Violet
      Color(0xFFE65100), // Orange
      Color(0xFF00838F), // Cyan
      Color(0xFFC2185B), // Rose
    ],
    activeColors: const [
      Color(0xFF66BB6A),
      Color(0xFFEF5350),
      Color(0xFFFFEE58),
      Color(0xFF42A5F5),
      Color(0xFFAB47BC),
      Color(0xFFFF9800),
      Color(0xFF26C6DA),
      Color(0xFFEC407A),
    ],
    icon: Icons.speed,
    speedMultiplier: 0.75,
  );

  static final advanced3 = GameMode(
    type: GameModeType.advanced3,
    nameKey: 'advanced3',
    descriptionKey: 'advanced3_desc',
    colorCount: 10,
    colors: const [
      Color(0xFF2E7D32), // Vert
      Color(0xFFC62828), // Rouge
      Color(0xFFF9A825), // Jaune
      Color(0xFF1565C0), // Bleu
      Color(0xFF6A1B9A), // Violet
      Color(0xFFE65100), // Orange
      Color(0xFF00838F), // Cyan
      Color(0xFFC2185B), // Rose
      Color(0xFF4E342E), // Marron
      Color(0xFF37474F), // Gris
    ],
    activeColors: const [
      Color(0xFF66BB6A),
      Color(0xFFEF5350),
      Color(0xFFFFEE58),
      Color(0xFF42A5F5),
      Color(0xFFAB47BC),
      Color(0xFFFF9800),
      Color(0xFF26C6DA),
      Color(0xFFEC407A),
      Color(0xFF8D6E63),
      Color(0xFF78909C),
    ],
    icon: Icons.whatshot,
    speedMultiplier: 0.6,
  );

  static List<GameMode> get allModes => [classic, advanced1, advanced2, advanced3];
}
