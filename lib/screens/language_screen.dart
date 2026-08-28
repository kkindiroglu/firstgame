import 'package:flutter/material.dart';
import '../main.dart';

class LanguageScreen extends StatefulWidget {
  final MyAppState appState;
  const LanguageScreen({super.key, required this.appState});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;
    return Scaffold(
      appBar: AppBar(title: Text(appState.t('chooseLanguage'))),
      body: Column(
        children: [
          ListTile(
            title: const Text('Türkçe'),
            trailing: appState.language == 'tr' ? const Icon(Icons.check) : null,
            onTap: () => setState(() => appState.changeLanguage('tr')),
          ),
          ListTile(
            title: const Text('English'),
            trailing: appState.language == 'en' ? const Icon(Icons.check) : null,
            onTap: () => setState(() => appState.changeLanguage('en')),
          ),
        ],
      ),
    );
  }
}