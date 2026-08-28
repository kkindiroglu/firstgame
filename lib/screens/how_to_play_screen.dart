import 'package:flutter/material.dart';
import '../main.dart';

class HowToPlayScreen extends StatelessWidget {
  final MyAppState appState;
  const HowToPlayScreen({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(appState.t('howToPlayTitle'))),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          appState.t('howToPlayText'),
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}