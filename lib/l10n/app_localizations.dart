import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Home Screen
      'app_title': 'SIMON X',
      'test_memory': 'Test your memory',
      'settings': 'Settings',
      
      // Game Modes
      'classic': 'Classic',
      'classic_desc': '4 colors • Traditional mode',
      'advanced1': 'Advanced I',
      'advanced1_desc': '6 colors • Hexagons',
      'advanced2': 'Advanced II',
      'advanced2_desc': '8 colors • Fast',
      'advanced3': 'Expert',
      'advanced3_desc': '10 colors • Ultra fast',
      
      // Game Screen
      'watch': 'WATCH',
      'your_turn': 'YOUR TURN!',
      
      // Game Over Screen
      'game_over': 'GAME OVER',
      'score': 'SCORE',
      'home': 'Home',
      'play_again': 'Play Again',
      
      // Settings Screen
      'language': 'Language',
      'sound': 'Sound',
      'sound_on': 'On',
      'sound_off': 'Off',
      'about': 'About',
      'version': 'Version',
    },
    'fr': {
      // Home Screen
      'app_title': 'SIMON X',
      'test_memory': 'Testez votre mémoire',
      'settings': 'Paramètres',
      
      // Game Modes
      'classic': 'Classique',
      'classic_desc': '4 couleurs • Mode traditionnel',
      'advanced1': 'Avancé I',
      'advanced1_desc': '6 couleurs • Hexagones',
      'advanced2': 'Avancé II',
      'advanced2_desc': '8 couleurs • Rapide',
      'advanced3': 'Expert',
      'advanced3_desc': '10 couleurs • Ultra rapide',
      
      // Game Screen
      'watch': 'REGARDE',
      'your_turn': 'À TOI !',
      
      // Game Over Screen
      'game_over': 'PARTIE TERMINÉE',
      'score': 'SCORE',
      'home': 'Accueil',
      'play_again': 'Rejouer',
      
      // Settings Screen
      'language': 'Langue',
      'sound': 'Son',
      'sound_on': 'Activé',
      'sound_off': 'Désactivé',
      'about': 'À propos',
      'version': 'Version',
    },
    'es': {
      // Home Screen
      'app_title': 'SIMON X',
      'test_memory': 'Pon a prueba tu memoria',
      'settings': 'Ajustes',
      
      // Game Modes
      'classic': 'Clásico',
      'classic_desc': '4 colores • Modo tradicional',
      'advanced1': 'Avanzado I',
      'advanced1_desc': '6 colores • Hexágonos',
      'advanced2': 'Avanzado II',
      'advanced2_desc': '8 colores • Rápido',
      'advanced3': 'Experto',
      'advanced3_desc': '10 colores • Ultra rápido',
      
      // Game Screen
      'watch': 'MIRA',
      'your_turn': '¡TU TURNO!',
      
      // Game Over Screen
      'game_over': 'FIN DEL JUEGO',
      'score': 'PUNTUACIÓN',
      'home': 'Inicio',
      'play_again': 'Jugar de nuevo',
      
      // Settings Screen
      'language': 'Idioma',
      'sound': 'Sonido',
      'sound_on': 'Activado',
      'sound_off': 'Desactivado',
      'about': 'Acerca de',
      'version': 'Versión',
    },
    'de': {
      // Home Screen
      'app_title': 'SIMON X',
      'test_memory': 'Teste dein Gedächtnis',
      'settings': 'Einstellungen',
      
      // Game Modes
      'classic': 'Klassisch',
      'classic_desc': '4 Farben • Traditioneller Modus',
      'advanced1': 'Fortgeschritten I',
      'advanced1_desc': '6 Farben • Sechsecke',
      'advanced2': 'Fortgeschritten II',
      'advanced2_desc': '8 Farben • Schnell',
      'advanced3': 'Experte',
      'advanced3_desc': '10 Farben • Ultra schnell',
      
      // Game Screen
      'watch': 'SCHAU',
      'your_turn': 'DU BIST DRAN!',
      
      // Game Over Screen
      'game_over': 'SPIEL VORBEI',
      'score': 'PUNKTE',
      'home': 'Startseite',
      'play_again': 'Nochmal spielen',
      
      // Settings Screen
      'language': 'Sprache',
      'sound': 'Ton',
      'sound_on': 'An',
      'sound_off': 'Aus',
      'about': 'Über',
      'version': 'Version',
    },
  };

  String get appTitle => _localizedValues[locale.languageCode]!['app_title']!;
  String get testMemory => _localizedValues[locale.languageCode]!['test_memory']!;
  String get settings => _localizedValues[locale.languageCode]!['settings']!;
  
  String get classic => _localizedValues[locale.languageCode]!['classic']!;
  String get classicDesc => _localizedValues[locale.languageCode]!['classic_desc']!;
  String get advanced1 => _localizedValues[locale.languageCode]!['advanced1']!;
  String get advanced1Desc => _localizedValues[locale.languageCode]!['advanced1_desc']!;
  String get advanced2 => _localizedValues[locale.languageCode]!['advanced2']!;
  String get advanced2Desc => _localizedValues[locale.languageCode]!['advanced2_desc']!;
  String get advanced3 => _localizedValues[locale.languageCode]!['advanced3']!;
  String get advanced3Desc => _localizedValues[locale.languageCode]!['advanced3_desc']!;
  
  String get watch => _localizedValues[locale.languageCode]!['watch']!;
  String get yourTurn => _localizedValues[locale.languageCode]!['your_turn']!;
  
  String get gameOver => _localizedValues[locale.languageCode]!['game_over']!;
  String get score => _localizedValues[locale.languageCode]!['score']!;
  String get home => _localizedValues[locale.languageCode]!['home']!;
  String get playAgain => _localizedValues[locale.languageCode]!['play_again']!;
  
  String get language => _localizedValues[locale.languageCode]!['language']!;
  String get sound => _localizedValues[locale.languageCode]!['sound']!;
  String get soundOn => _localizedValues[locale.languageCode]!['sound_on']!;
  String get soundOff => _localizedValues[locale.languageCode]!['sound_off']!;
  String get about => _localizedValues[locale.languageCode]!['about']!;
  String get version => _localizedValues[locale.languageCode]!['version']!;

  // Méthode pour récupérer une traduction par clé
  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'fr', 'es', 'de'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
