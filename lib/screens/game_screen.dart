import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../l10n/app_localizations.dart';
import '../models/game_mode.dart';
import '../services/audio_service.dart';
import '../services/ad_service.dart';
import '../widgets/game_button.dart';
import 'game_over_screen.dart';

class GameScreen extends StatefulWidget {
  final GameMode gameMode;

  const GameScreen({super.key, required this.gameMode});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  final List<int> _sequence = [];
  int _playerIndex = 0;
  int _score = 0;
  bool _isShowingSequence = false;
  bool _canPlayerInput = false;
  int _activeButton = -1;
  late AnimationController _scoreAnimController;
  late Animation<double> _scoreAnimation;
  Timer? _inputTimer;
  
  // Durée de base pour l'affichage des couleurs
  int get _baseDuration => (600 * widget.gameMode.speedMultiplier).toInt();
  int get _pauseDuration => (300 * widget.gameMode.speedMultiplier).toInt();
  
  // Timeout pour l'entrée du joueur (en secondes)
  static const int _inputTimeoutSeconds = 5;

  @override
  void initState() {
    super.initState();
    _scoreAnimController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scoreAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _scoreAnimController, curve: Curves.elasticOut),
    );
    
    // Démarrer le jeu après un court délai
    Future.delayed(const Duration(milliseconds: 800), _startNewRound);
  }

  @override
  void dispose() {
    _scoreAnimController.dispose();
    _inputTimer?.cancel();
    super.dispose();
  }

  void _startNewRound() {
    // Ajouter une nouvelle couleur aléatoire
    final random = Random();
    _sequence.add(random.nextInt(widget.gameMode.colorCount));
    _playerIndex = 0;
    _showSequence();
  }

  Future<void> _showSequence() async {
    setState(() {
      _isShowingSequence = true;
      _canPlayerInput = false;
    });

    await Future.delayed(Duration(milliseconds: _pauseDuration));

    for (int i = 0; i < _sequence.length; i++) {
      if (!mounted) return;
      
      final colorIndex = _sequence[i];
      
      // Activer le bouton
      setState(() {
        _activeButton = colorIndex;
      });
      
      // Jouer le son
      await AudioService.instance.playColorSound(colorIndex);
      
      // Vibration légère
      HapticFeedback.lightImpact();
      
      await Future.delayed(Duration(milliseconds: _baseDuration));
      
      if (!mounted) return;
      
      // Désactiver le bouton
      setState(() {
        _activeButton = -1;
      });
      
      await Future.delayed(Duration(milliseconds: _pauseDuration));
    }

    if (!mounted) return;
    
    setState(() {
      _isShowingSequence = false;
      _canPlayerInput = true;
    });
    
    _startInputTimer();
  }

  void _startInputTimer() {
    _inputTimer?.cancel();
    _inputTimer = Timer(const Duration(seconds: _inputTimeoutSeconds), () {
      if (_canPlayerInput) {
        _gameOver();
      }
    });
  }

  void _onButtonPressed(int index) {
    if (!_canPlayerInput || _isShowingSequence) return;
    
    _inputTimer?.cancel();
    
    // Animer le bouton
    setState(() {
      _activeButton = index;
    });
    
    // Jouer le son
    AudioService.instance.playColorSound(index);
    HapticFeedback.mediumImpact();
    
    // Désactiver après un court délai
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() {
          _activeButton = -1;
        });
      }
    });

    // Vérifier la réponse
    if (index == _sequence[_playerIndex]) {
      _playerIndex++;
      
      if (_playerIndex == _sequence.length) {
        // Séquence complète !
        _canPlayerInput = false;
        _score = _sequence.length;
        
        // Animation du score
        _scoreAnimController.forward().then((_) {
          _scoreAnimController.reverse();
        });
        
        // Passer au tour suivant (sans son de succès pour ne pas couvrir le dernier son)
        Future.delayed(const Duration(milliseconds: 1000), _startNewRound);
      } else {
        // Continuer la séquence
        _startInputTimer();
      }
    } else {
      // Erreur !
      _gameOver();
    }
  }

  void _gameOver() async {
    _canPlayerInput = false;
    _inputTimer?.cancel();
    
    await AudioService.instance.playFail();
    HapticFeedback.heavyImpact();
    
    // Animation d'erreur (flash rouge)
    for (int i = 0; i < 3; i++) {
      if (!mounted) return;
      setState(() {
        _activeButton = -2; // Code spécial pour erreur
      });
      await Future.delayed(const Duration(milliseconds: 150));
      if (!mounted) return;
      setState(() {
        _activeButton = -1;
      });
      await Future.delayed(const Duration(milliseconds: 150));
    }
    
    if (!mounted) return;
    
    // Afficher la publicité interstitielle puis l'écran de fin
    AdService.instance.showInterstitialAd(
      onAdDismissed: () {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  GameOverScreen(
                score: _score,
                gameMode: widget.gameMode,
              ),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return FadeTransition(opacity: animation, child: child);
              },
              transitionDuration: const Duration(milliseconds: 300),
            ),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.deepPurple.shade900,
              Colors.black,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header avec bouton retour et mode
              _buildHeader(),
              
              // Zone de jeu
              Expanded(
                child: Center(
                  child: _buildGameBoard(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    final l10n = AppLocalizations.of(context);
    
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
          Text(
            l10n.translate(widget.gameMode.nameKey),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildGameBoard() {
    final screenSize = MediaQuery.of(context).size;
    final boardSize = min(screenSize.width * 0.9, screenSize.height * 0.7);
    
    return SizedBox(
      width: boardSize,
      height: boardSize,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Boutons de jeu
          _buildButtons(boardSize),
          
          // Score au centre
          _buildScoreDisplay(),
        ],
      ),
    );
  }

  Widget _buildButtons(double boardSize) {
    final colorCount = widget.gameMode.colorCount;
    
    if (colorCount == 4) {
      return _buildClassicLayout(boardSize);
    } else {
      return _buildCircularLayout(boardSize, colorCount);
    }
  }

  Widget _buildClassicLayout(double boardSize) {
    final buttonSize = boardSize * 0.42;
    final gap = boardSize * 0.04;
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSingleButton(0, buttonSize, BorderRadius.only(topLeft: Radius.circular(buttonSize))),
            SizedBox(width: gap),
            _buildSingleButton(1, buttonSize, BorderRadius.only(topRight: Radius.circular(buttonSize))),
          ],
        ),
        SizedBox(height: gap),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSingleButton(2, buttonSize, BorderRadius.only(bottomLeft: Radius.circular(buttonSize))),
            SizedBox(width: gap),
            _buildSingleButton(3, buttonSize, BorderRadius.only(bottomRight: Radius.circular(buttonSize))),
          ],
        ),
      ],
    );
  }

  Widget _buildCircularLayout(double boardSize, int colorCount) {
    final radius = boardSize * 0.35;
    final buttonSize = boardSize / (colorCount > 6 ? 4.5 : 4);
    final center = boardSize / 2;
    
    return SizedBox(
      width: boardSize,
      height: boardSize,
      child: Stack(
        children: List.generate(colorCount, (index) {
          final angle = (2 * pi * index / colorCount) - pi / 2;
          final x = center + radius * cos(angle) - buttonSize / 2;
          final y = center + radius * sin(angle) - buttonSize / 2;
          
          return Positioned(
            left: x,
            top: y,
            child: _buildSingleButton(
              index,
              buttonSize,
              BorderRadius.circular(colorCount > 6 ? buttonSize / 3 : buttonSize / 2),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSingleButton(int index, double size, BorderRadius borderRadius) {
    final isActive = _activeButton == index;
    final isError = _activeButton == -2;
    
    Color buttonColor;
    if (isError) {
      buttonColor = Colors.red.shade900;
    } else if (isActive) {
      buttonColor = widget.gameMode.activeColors[index];
    } else {
      buttonColor = widget.gameMode.colors[index];
    }
    
    return GameButton(
      color: buttonColor,
      size: size,
      borderRadius: borderRadius,
      isActive: isActive,
      onPressed: () => _onButtonPressed(index),
      enabled: _canPlayerInput && !_isShowingSequence,
    );
  }

  Widget _buildScoreDisplay() {
    final l10n = AppLocalizations.of(context);
    
    return ScaleTransition(
      scale: _scoreAnimation,
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.black.withOpacity(0.8),
          border: Border.all(
            color: Colors.white.withOpacity(0.3),
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.purpleAccent.withOpacity(0.3),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$_score',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                _isShowingSequence ? l10n.watch : (_canPlayerInput ? l10n.yourTurn : ''),
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 10,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
