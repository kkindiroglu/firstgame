import 'package:flutter/material.dart';
import '../main.dart';
import 'swipe_screen.dart';
import 'how_to_play_screen.dart';
import 'language_screen.dart';

class MenuScreen extends StatefulWidget {
  final MyAppState appState;
  const MenuScreen({super.key, required this.appState});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1e1e2e), Color(0xFF3a1c71)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Janjanlı (renkli, gradyanlı) başlık yazısı
              ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [
                    Colors.pinkAccent,
                    Colors.orangeAccent,
                    Colors.yellowAccent,
                    Colors.lightGreenAccent,
                    Colors.lightBlueAccent,
                  ],
                ).createShader(bounds),
                child: const Text(
                  "Kaan's App",
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const Spacer(),
              _MenuButton(
                text: appState.t('start'),
                icon: Icons.play_arrow,
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SwipeScreen(appState: appState)),
                  );
                  setState(() {});
                },
              ),
              _MenuButton(
                text: appState.soundOn ? appState.t('soundOn') : appState.t('soundOff'),
                icon: appState.soundOn ? Icons.volume_up : Icons.volume_off,
                onTap: () {
                  setState(() {
                    appState.toggleSound();
                  });
                },
              ),
              _MenuButton(
                text: appState.t('howToPlay'),
                icon: Icons.help_outline,
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => HowToPlayScreen(appState: appState)),
                  );
                  setState(() {});
                },
              ),
              _MenuButton(
                text: appState.t('language'),
                icon: Icons.language,
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LanguageScreen(appState: appState)),
                  );
                  setState(() {});
                },
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onTap;

  const _MenuButton({required this.text, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(text, style: const TextStyle(fontSize: 16)),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          backgroundColor: Colors.white,
          foregroundColor: Colors.deepPurple,
        ),
      ),
    );
  }
}