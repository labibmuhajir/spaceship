import 'package:flutter/material.dart';
import 'package:spaceship/component/google_ad_banner.dart';

class GameOver extends StatelessWidget {
  const GameOver({super.key, required this.onRestart, required this.score});

  static const id = 'game_over';

  final VoidCallback onRestart;
  final int score;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Material(
        color: Colors.black.withValues(alpha: 0.8),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GoogleAdBanner(),
              SizedBox(height: 16,),
              Text(
                'Score: $score',
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'Game',
                  fontWeight: FontWeight.bold,
                  fontSize: 60,
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              //Image.asset(Assets.gameOver),
              const SizedBox(
                height: 16,
              ),
              ElevatedButton(
                onPressed: onRestart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[200],
                ),
                child: const Text(
                  'Restart',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(
                height: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
