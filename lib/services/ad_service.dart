import 'dart:io';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdService {
  static final AdService instance = AdService._internal();
  AdService._internal();

  // IDs de production
  static const String _bannerAdUnitId = 'ca-app-pub-2013963599166283/6975318835';
  static const String _interstitialAdUnitId = 'ca-app-pub-2013963599166283/5472371760';

  // IDs de test (à utiliser pendant le développement)
  static String get bannerAdUnitIdTest {
    if (Platform.isAndroid) {
      return 'ca-app-pub-3940256099942544/6300978111';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3940256099942544/2934735716';
    }
    return '';
  }

  static String get interstitialAdUnitIdTest {
    if (Platform.isAndroid) {
      return 'ca-app-pub-3940256099942544/1033173712';
    } else if (Platform.isIOS) {
      return 'ca-app-pub-3940256099942544/4411468910';
    }
    return '';
  }

  // Utiliser les IDs de test en debug, production sinon
  String get bannerAdUnitId {
    // En production, utiliser _bannerAdUnitId
    // Pour les tests, utiliser bannerAdUnitIdTest
    return _bannerAdUnitId;
  }

  String get interstitialAdUnitId {
    // En production, utiliser _interstitialAdUnitId
    // Pour les tests, utiliser interstitialAdUnitIdTest
    return _interstitialAdUnitId;
  }

  InterstitialAd? _interstitialAd;
  bool _isInterstitialAdReady = false;

  Future<void> init() async {
    await _loadInterstitialAd();
  }

  BannerAd createBannerAd() {
    return BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          print('Banner ad loaded');
        },
        onAdFailedToLoad: (ad, error) {
          print('Banner ad failed to load: $error');
          ad.dispose();
        },
      ),
    );
  }

  Future<void> _loadInterstitialAd() async {
    await InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isInterstitialAdReady = true;
          print('Interstitial ad loaded');
        },
        onAdFailedToLoad: (error) {
          print('Interstitial ad failed to load: $error');
          _isInterstitialAdReady = false;
        },
      ),
    );
  }

  Future<void> showInterstitialAd({Function? onAdDismissed}) async {
    if (_isInterstitialAdReady && _interstitialAd != null) {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _isInterstitialAdReady = false;
          _loadInterstitialAd();
          onAdDismissed?.call();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _isInterstitialAdReady = false;
          _loadInterstitialAd();
          onAdDismissed?.call();
        },
      );
      await _interstitialAd!.show();
    } else {
      // Si la pub n'est pas prête, continuer sans
      onAdDismissed?.call();
      _loadInterstitialAd();
    }
  }

  void dispose() {
    _interstitialAd?.dispose();
  }
}
