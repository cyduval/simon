# Simon X 🎮

Un jeu de mémoire inspiré du classique **Simon**, développé avec **Flutter** pour Android.

## 📱 Description

Simon X est un jeu de mémoire moderne et élégant où le joueur doit reproduire des séquences de couleurs de plus en plus longues. Le jeu propose 4 modes de difficulté différents pour tous les niveaux.

## 🎯 Modes de jeu

1. **Mode Classique** - 4 couleurs traditionnelles (vert, rouge, jaune, bleu)
2. **Mode Avancé I** - 6 couleurs avec disposition hexagonale
3. **Mode Avancé II** - 8 couleurs avec vitesse augmentée
4. **Mode Expert** - 10 couleurs ultra rapide

## 🛠️ Prérequis

- **Flutter SDK** 3.10.7 ou supérieur
- **Dart SDK** 3.0 ou supérieur
- **Android Studio** ou **VS Code** avec les extensions Flutter
- **Android SDK** avec minSdk 21+

## 📥 Installation

### 1. Cloner le projet

```bash
git clone <url-du-repo>
cd simon_x
```

### 2. Installer les dépendances

```bash
flutter pub get
```

### 3. Vérifier l'installation

```bash
flutter doctor
```

## 🚀 Lancer le projet

### En mode debug

```bash
# Lister les appareils disponibles
flutter devices

# Lancer sur un appareil connecté
flutter run

# Lancer sur un émulateur Android spécifique
flutter run -d <device_id>
```

### En mode release (pour tests de performance)

```bash
flutter run --release
```

### Hot Reload

Pendant le développement, utilisez :
- `r` pour hot reload
- `R` pour hot restart
- `q` pour quitter

## 🏗️ Compiler pour production

### Générer un APK

```bash
# APK debug
flutter build apk --debug

# APK release
flutter build apk --release
```

L'APK se trouve dans : `build/app/outputs/flutter-apk/app-release.apk`

### Générer un App Bundle (pour Google Play)

```bash
flutter build appbundle --release
```

L'AAB se trouve dans : `build/app/outputs/bundle/release/app-release.aab`

## 🧪 Tests

### Lancer tous les tests

```bash
flutter test
```

### Lancer un test spécifique

```bash
flutter test test/widget_test.dart
```

### Tests avec couverture

```bash
flutter test --coverage
```

## 📁 Structure du projet

```
simon_x/
├── lib/
│   ├── main.dart              # Point d'entrée de l'application
│   ├── models/
│   │   └── game_mode.dart     # Modèle des modes de jeu
│   ├── screens/
│   │   ├── home_screen.dart   # Écran d'accueil
│   │   ├── game_screen.dart   # Écran de jeu
│   │   └── game_over_screen.dart # Écran de fin
│   ├── services/
│   │   ├── audio_service.dart # Gestion des sons
│   │   └── ad_service.dart    # Gestion des publicités AdMob
│   └── widgets/
│       ├── game_button.dart   # Bouton de jeu animé
│       └── mode_card.dart     # Carte de sélection de mode
├── assets/
│   └── sounds/                # Fichiers audio (à ajouter)
├── android/                   # Configuration Android
├── pubspec.yaml               # Dépendances du projet
└── README.md
```

## 🔊 Configuration Audio

Pour activer les sons, ajoutez les fichiers audio suivants dans `assets/sounds/` :

- `tone_0.mp3` à `tone_9.mp3` - Sons pour chaque couleur
- `success.mp3` - Son de réussite
- `fail.mp3` - Son d'échec

Puis décommentez les lignes correspondantes dans `lib/services/audio_service.dart`.

## 📢 Configuration AdMob

Les IDs AdMob sont configurés dans :
- `android/app/src/main/AndroidManifest.xml` - App ID
- `lib/services/ad_service.dart` - Unit IDs

**IDs de production :**
- App ID : `ca-app-pub-2013963599166283~2040592909`
- Banner : `ca-app-pub-2013963599166283/6975318835`
- Interstitial : `ca-app-pub-2013963599166283/5472371760`

⚠️ **Important** : Pour les tests, utilisez les IDs de test Google pour éviter les violations des règles AdMob.

## 🎨 Personnalisation

### Modifier les couleurs

Éditez les couleurs dans `lib/models/game_mode.dart` :

```dart
colors: const [
  Color(0xFF2E7D32), // Vert
  Color(0xFFC62828), // Rouge
  // ...
],
```

### Modifier la vitesse

Ajustez le `speedMultiplier` dans chaque mode de jeu.

## 📋 Checklist pour Google Play

- [ ] Générer une keystore de signature
- [ ] Configurer le signing dans `android/app/build.gradle.kts`
- [ ] Créer l'icône de l'application (toutes résolutions)
- [ ] Créer le splashscreen
- [ ] Prendre les screenshots pour le store
- [ ] Rédiger la description de l'application
- [ ] Définir la politique de confidentialité
- [ ] Tester sur plusieurs appareils

## 🐛 Résolution de problèmes

### Erreur de compilation AdMob

Assurez-vous que le `minSdk` est au moins 21 dans `android/app/build.gradle.kts`.

### L'application crash au démarrage

Vérifiez que l'App ID AdMob est correctement configuré dans le manifest.

### Les publicités ne s'affichent pas

- Vérifiez votre connexion internet
- Utilisez les IDs de test en développement
- Les pubs peuvent mettre quelques minutes à apparaître la première fois

## 📄 Licence

Ce projet est privé et destiné à publication sur Google Play Store.

## 👤 Auteur

Simon X - © 2024
