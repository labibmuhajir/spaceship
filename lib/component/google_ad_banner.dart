import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:spaceship/notifier/google_banner_ad_notifier.dart';

class GoogleAdBanner extends StatelessWidget {
  const GoogleAdBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: googleBannerAdNotifier,
      builder: (context, child) {
        final adState = googleBannerAdNotifier.value;
        final ad = adState.ad;

        if (adState.isLoaded && ad != null) {
          return Container(
            alignment: Alignment.center,
            width: ad.size.width.toDouble(),
            height: ad.size.height.toDouble(),
            child: AdWidget(ad: ad),
          );
        }

        return const SizedBox(width: 320, height: 50);
      },
    );
  }
}