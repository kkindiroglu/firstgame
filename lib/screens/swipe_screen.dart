import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../main.dart';

class SwipeScreen extends StatefulWidget {
  final MyAppState appState;
  const SwipeScreen({super.key, required this.appState});

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen> {
  List<Map<String, dynamic>> photos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPhotos();
  }

  Future<void> _loadPhotos() async {
    final jsonString = await rootBundle.loadString('assets/data/photos.json');
    final data = json.decode(jsonString);
    final allPhotos = List<Map<String, dynamic>>.from(data['photos']);

    // Daha önce beğenilmiş ya da beğenilmemiş resimleri listeden çıkar
    final remaining = allPhotos.where((photo) {
      final id = photo['id'];
      return !widget.appState.likedPhotoIds.contains(id) &&
          !widget.appState.dislikedPhotoIds.contains(id);
    }).toList();

    setState(() {
      photos = remaining;
      isLoading = false;
    });
  }

  void _handleSwipe(String id, bool liked) {
    if (liked) {
      widget.appState.likePhoto(id);
    } else {
      widget.appState.dislikePhoto(id);
    }
    setState(() {
      photos.removeWhere((p) => p['id'] == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;

    return Scaffold(
      appBar: AppBar(title: Text(appState.t('appTitle'))),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : photos.isEmpty
              ? Center(child: Text(appState.t('noMorePhotos')))
              : Padding(
                  padding: const EdgeInsets.all(20),
                  child: Dismissible(
                    key: ValueKey(photos.first['id']),
                    direction: DismissDirection.horizontal,
                    onDismissed: (direction) {
                      final id = photos.first['id'];
                      final liked = direction == DismissDirection.startToEnd;
                      _handleSwipe(id, liked);
                    },
                    background: _swipeBackground(
                      color: Colors.green,
                      icon: Icons.favorite,
                      alignment: Alignment.centerLeft,
                    ),
                    secondaryBackground: _swipeBackground(
                      color: Colors.red,
                      icon: Icons.close,
                      alignment: Alignment.centerRight,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        photos.first['url'],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) =>
                            const Center(child: Icon(Icons.broken_image, size: 64)),
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const Center(child: CircularProgressIndicator());
                        },
                      ),
                    ),
                  ),
                ),
    );
  }

  Widget _swipeBackground({required Color color, required IconData icon, required Alignment alignment}) {
    return Container(
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Icon(icon, color: Colors.white, size: 48),
    );
  }
}