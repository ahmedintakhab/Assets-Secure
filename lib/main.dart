import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initSecureStorage();
  runApp(const MyApp());
}

Future<void> _initSecureStorage() async {
  const storage = FlutterSecureStorage();
  const key = 'encKey';
  if (await storage.read(key: key) == null) {
    // Valid 32-byte Base64 key for AES-256
    await storage.write(
      key: key,
      value: 'XrtezkAY1SwOhRZ4QzsLc+gRpGdU6t583Exl2A3Jm6A=',
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PDF Viewer',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}