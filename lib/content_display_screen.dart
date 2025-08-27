import 'package:flutter/material.dart';
import 'package:pdf_view2/utils/asset_decrypter.dart';
import 'package:video_player/video_player.dart';
import 'dart:io';

class ContentDisplayScreen extends StatefulWidget {
  final String encVideoPath;
  final String title;

  const ContentDisplayScreen({
    super.key,
    required this.encVideoPath,
    required this.title,
  });

  @override
  State<ContentDisplayScreen> createState() => _ContentDisplayScreenState();
}

class _ContentDisplayScreenState extends State<ContentDisplayScreen> {
  VideoPlayerController? _controller;  // Made nullable to fix LateInitializationError
  bool _isInitialized = false;
  File? _tempVideoFile;

  @override
  void initState() {
    super.initState();
    _decryptAndInitialize();
  }

  Future<void> _decryptAndInitialize() async {
    try {
      final fileName = '${widget.title.toLowerCase().replaceAll(' ', '_')}.mp4';
      _tempVideoFile = await decryptToTempFile(widget.encVideoPath, fileName);
      _controller = VideoPlayerController.file(_tempVideoFile!)
        ..initialize().then((_) {
          setState(() {
            _isInitialized = true;
          });
          _controller!.play();
        });
    } catch (e) {
      print('Video decryption error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading video: $e')),
      );
    }
  }

  @override
  void dispose() {
    _controller?.dispose();  // Safe dispose
    _tempVideoFile?.delete();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('Encrypted Path: ${widget.encVideoPath}');
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: _isInitialized
            ? AspectRatio(
          aspectRatio: _controller!.value.aspectRatio,
          child: VideoPlayer(_controller!),
        )
            : const CircularProgressIndicator(),
      ),
      floatingActionButton: _isInitialized
          ? FloatingActionButton(
        onPressed: () {
          setState(() {
            if (_controller!.value.isPlaying) {
              _controller!.pause();
            } else {
              _controller!.play();
            }
          });
        },
        child: Icon(
          _controller!.value.isPlaying ? Icons.pause : Icons.play_arrow,
        ),
      )
          : null,
    );
  }
}