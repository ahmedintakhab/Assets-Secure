import 'package:flutter/material.dart';
import 'content_display_screen.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  final List<Map<String, String>> videos = const [
    {
      'title': 'Video 1',
      'encPath': 'assets/encrypted/videos/water.mp4.enc',
    },
    {
      'title': 'Video 2',
      'encPath': 'assets/encrypted/videos/sea.mp4.enc',
    },
    {
      'title': 'Video 3',
      'encPath': 'assets/encrypted/videos/grass.mp4.enc',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Videos',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            child: ListTile(
              title: Text(
                video['title']!,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.play_circle_outline, size: 30),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ContentDisplayScreen(
                      encVideoPath: video['encPath']!,
                      title: video['title']!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}