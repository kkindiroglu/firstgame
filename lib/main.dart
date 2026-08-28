import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import 'screens/menu_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();
}

// Uygulamanın "hafızası": dil, ses durumu, beğenilen/beğenilmeyen resimler burada tutulur
class MyAppState extends State<MyApp> {
  String language = 'tr'; // 'tr' ya da 'en'
  bool soundOn = true;

  Set<String> likedPhotoIds = {};
  Set<String> dislikedPhotoIds = {};

  Map<String, dynamic>? strings;

  @override
  void initState() {
    super.initState();
    _loadStrings();
  }

  Future<void> _loadStrings() async {
    final jsonString = await rootBundle.loadString('assets/data/strings.json');
    setState(() {
      strings = json.decode(jsonString);
    });
  }

  // O anki dile göre metni döndüren yardımcı fonksiyon
  String t(String key) {
    if (strings == null) return '';
    return strings![language][key] ?? key;
  }

  void toggleSound() {
    soundOn = !soundOn;
  }

  void changeLanguage(String newLang) {
    language = newLang;
  }

  void likePhoto(String id) => likedPhotoIds.add(id);
  void dislikePhoto(String id) => dislikedPhotoIds.add(id);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Kaan's App",
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: strings == null
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : MenuScreen(appState: this),
    );
  }
}