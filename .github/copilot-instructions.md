# Simon X - Documentation des Fonctionnalités

## Description du Projet
Simon X est un jeu de mémoire inspiré du classique Simon, développé avec Flutter. Le joueur doit mémoriser et reproduire des séquences de couleurs qui s'allongent progressivement.

## Architecture du Projet

```
lib/
├── main.dart                      # Point d'entrée, configuration de l'app
├── l10n/
│   └── app_localizations.dart     # Système de traduction multilingue
├── models/
│   └── game_mode.dart             # Définition des modes de jeu
├── screens/
│   ├── home_screen.dart           # Écran d'accueil avec sélection du mode
│   ├── game_screen.dart           # Écran de jeu principal
│   ├── game_over_screen.dart      # Écran de fin de partie
│   └── settings_screen.dart       # Écran des paramètres
├── services/
│   ├── audio_service.dart         # Gestion des sons et effets audio
│   ├── ad_service.dart            # Gestion des publicités Google Ads
│   └── locale_service.dart        # Gestion des langues et préférences
└── widgets/
    ├── game_button.dart           # Bouton de jeu interactif animé
    └── mode_card.dart             # Carte de sélection du mode de jeu
```

## Fonctionnalités Principales

### 1. Modes de Jeu

| Mode | Couleurs | Vitesse | Description |
|------|----------|---------|-------------|
| Classique | 4 | Normal | Mode traditionnel avec disposition en carré |
| Avancé I | 6 | x0.9 | Disposition hexagonale |
| Avancé II | 8 | x0.75 | Disposition circulaire rapide |
| Expert | 10 | x0.6 | Disposition circulaire ultra rapide |

### 2. Mécaniques de Jeu
- **Séquence aléatoire** : Une nouvelle couleur est ajoutée à chaque tour
- **Affichage de la séquence** : Les couleurs s'illuminent avec son et animation
- **Saisie joueur** : Le joueur reproduit la séquence dans l'ordre
- **Timeout** : 5 secondes maximum pour chaque entrée
- **Feedback** : 
  - Retour haptique (vibration) à chaque interaction
  - Sons uniques pour chaque couleur (10 tons différents)
  - Son de succès à la fin de chaque séquence réussie
  - Son d'échec et animation rouge en cas d'erreur

### 3. Audio
- **10 sons de couleurs** : `tone_0.wav` à `tone_9.wav`
- **Son de succès** : `success.wav`
- **Son d'échec** : `fail.wav`
- **Activation/Désactivation** : Via l'écran des paramètres
- **Persistance** : Le choix est sauvegardé dans SharedPreferences

### 4. Internationalisation (i18n)
- **Langues supportées** :
  - 🇬🇧 Anglais (English)
  - 🇫🇷 Français
  - 🇪🇸 Espagnol (Español)
  - 🇩🇪 Allemand (Deutsch)
- **Détection automatique** : La langue du device est détectée au premier lancement
- **Sélection manuelle** : Via l'écran des paramètres
- **Persistance** : Le choix de langue est sauvegardé

### 5. Publicités (Google Mobile Ads)
- **Bannière** : Affichée en bas de l'écran d'accueil
- **Interstitielle** : Affichée après chaque partie (game over)

### 6. Interface Utilisateur
- **Thème** : Mode sombre avec dégradé violet/noir
- **Animations** :
  - Fade-in des écrans
  - Scale des boutons au tap
  - Glow des boutons actifs
  - Animation élastique du score
- **Design responsive** : S'adapte à toutes les tailles d'écran
- **Orientation** : Portrait uniquement

### 7. Navigation
- **Home Screen** → **Game Screen** (sélection du mode)
- **Home Screen** → **Settings Screen** (icône ⚙️)
- **Game Screen** → **Game Over Screen** (fin de partie)
- **Game Over Screen** → **Home Screen** ou **Game Screen** (rejouer)

## Configuration Technique

### Dépendances Principales
```yaml
dependencies:
  flutter_localizations:
    sdk: flutter
  intl: any
  google_mobile_ads: ^7.0.0
  audioplayers: ^6.5.1
  shared_preferences: ^2.2.2
```

### Assets
```yaml
flutter:
  assets:
    - assets/sounds/
    - assets/icons/
```

## Services

### AudioService
```dart
AudioService.instance.init()              // Initialiser le service
AudioService.instance.playColorSound(i)   // Jouer le son de la couleur i
AudioService.instance.playSuccess()       // Jouer le son de succès
AudioService.instance.playFail()          // Jouer le son d'échec
AudioService.instance.setSoundEnabled(b)  // Activer/désactiver le son
```

### LocaleService
```dart
LocaleService.instance.init()             // Initialiser avec détection auto
LocaleService.instance.currentLocale      // Locale actuelle
LocaleService.instance.setLocale(locale)  // Changer la langue
LocaleService.supportedLocales            // Liste des locales supportées
```

### AdService
```dart
AdService.instance.init()                 // Initialiser les pubs
AdService.instance.createBannerAd()       // Créer une bannière
AdService.instance.showInterstitialAd()   // Afficher une interstitielle
```

## Textes Traduits

| Clé | EN | FR | ES | DE |
|-----|----|----|----|----|
| app_title | SIMON X | SIMON X | SIMON X | SIMON X |
| test_memory | Test your memory | Testez votre mémoire | Pon a prueba tu memoria | Teste dein Gedächtnis |
| classic | Classic | Classique | Clásico | Klassisch |
| advanced1 | Advanced I | Avancé I | Avanzado I | Fortgeschritten I |
| advanced2 | Advanced II | Avancé II | Avanzado II | Fortgeschritten II |
| advanced3 | Expert | Expert | Experto | Experte |
| watch | WATCH | REGARDE | MIRA | SCHAU |
| your_turn | YOUR TURN! | À TOI ! | ¡TU TURNO! | DU BIST DRAN! |
| game_over | GAME OVER | PARTIE TERMINÉE | FIN DEL JUEGO | SPIEL VORBEI |
| score | SCORE | SCORE | PUNTUACIÓN | PUNKTE |
| home | Home | Accueil | Inicio | Startseite |
| play_again | Play Again | Rejouer | Jugar de nuevo | Nochmal spielen |
| settings | Settings | Paramètres | Ajustes | Einstellungen |
| language | Language | Langue | Idioma | Sprache |
| sound | Sound | Son | Sonido | Ton |

## Build & Run

```bash
# Installer les dépendances
flutter pub get

# Lancer l'app en mode debug
flutter run

# Build Android
flutter build apk --release

# Build iOS
flutter build ios --release
```
