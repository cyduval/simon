import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleService extends ChangeNotifier {
  static final LocaleService instance = LocaleService._internal();
  LocaleService._internal();

  static const String _localeKey = 'locale';
  
  static const List<Locale> supportedLocales = [
    Locale('en'), // Anglais
    Locale('fr'), // Français
    Locale('es'), // Espagnol
    Locale('de'), // Allemand
  ];

  static const Map<String, String> localeNames = {
    'en': 'English',
    'fr': 'Français',
    'es': 'Español',
    'de': 'Deutsch',
  };

  static const Map<String, String> localeFlags = {
    'en': '🇬🇧',
    'fr': '🇫🇷',
    'es': '🇪🇸',
    'de': '🇩🇪',
  };

  Locale _currentLocale = const Locale('en');
  
  Locale get currentLocale => _currentLocale;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLocale = prefs.getString(_localeKey);
    
    if (savedLocale != null) {
      _currentLocale = Locale(savedLocale);
    } else {
      // Détecter la langue du device
      _currentLocale = _getDeviceLocale();
    }
  }

  Locale _getDeviceLocale() {
    // Récupérer la locale du device
    final deviceLocale = PlatformDispatcher.instance.locale;
    final deviceLanguageCode = deviceLocale.languageCode;
    
    // Vérifier si la langue du device est supportée
    for (final locale in supportedLocales) {
      if (locale.languageCode == deviceLanguageCode) {
        return locale;
      }
    }
    
    // Sinon, retourner l'anglais par défaut
    return const Locale('en');
  }

  Future<void> setLocale(Locale locale) async {
    if (!supportedLocales.contains(locale)) return;
    
    _currentLocale = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, locale.languageCode);
    notifyListeners();
  }

  String getLocaleName(Locale locale) {
    return localeNames[locale.languageCode] ?? locale.languageCode;
  }

  String getLocaleFlag(Locale locale) {
    return localeFlags[locale.languageCode] ?? '';
  }
}
