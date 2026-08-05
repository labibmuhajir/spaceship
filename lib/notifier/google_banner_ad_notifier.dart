import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:spaceship/util/ad_helper.dart';

class BannerAdState {
  final BannerAd? ad;
  final bool isLoaded;

  BannerAdState({this.ad, this.isLoaded = false});
}

class GoogleBannerAdNotifier extends ValueNotifier<BannerAdState> {
  GoogleBannerAdNotifier() : super(BannerAdState()) {
    // Otomatis load saat pertama kali diinisialisasi
    if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
      Future.microtask(() => loadBannerAd());
    }
  }

  void loadBannerAd() {
    if (value.isLoaded || value.ad != null) return;

    BannerAd(
      size: AdSize.banner,
      adUnitId: AdHelper.chartBannerAdUnitId,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          value = BannerAdState(ad: ad as BannerAd, isLoaded: true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          value = BannerAdState(ad: null, isLoaded: false);
          
          Future.delayed(const Duration(seconds: 10), () => loadBannerAd());
        },
      ),
    ).load();
  }

  void disposeAd() async {
    await value.ad?.dispose();
    value = BannerAdState(ad: null, isLoaded: false);
  }

  @override
  void dispose() {
    value.ad?.dispose();
    super.dispose();
  }
}

// Global instance (opsional, agar bisa diakses tanpa Provider)
final googleBannerAdNotifier = GoogleBannerAdNotifier();