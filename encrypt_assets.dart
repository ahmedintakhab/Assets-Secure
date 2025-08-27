import 'dart:io';
import 'package:encrypt/encrypt.dart';

void main() {
  // Valid 32-byte Base64 key for AES-256
  final keyString = 'XrtezkAY1SwOhRZ4QzsLc+gRpGdU6t583Exl2A3Jm6A=';
  final key = Key.fromBase64(keyString);
  final encrypter = Encrypter(AES(key));

  final directories = [
    {'input': 'assets/pdfs/', 'output': 'assets/encrypted/pdfs/', 'extension': '.enc'},
    {'input': 'assets/images/', 'output': 'assets/encrypted/images/', 'extension': '.enc'},
    {'input': 'assets/videos/', 'output': 'assets/encrypted/videos/', 'extension': '.enc'},
  ];

  for (final dir in directories) {
    final inputDir = Directory(dir['input']!);
    final outputDir = Directory(dir['output']!);
    if (!inputDir.existsSync()) {
      print('Input directory not found: ${dir['input']}');
      continue;
    }
    if (!outputDir.existsSync()) {
      outputDir.createSync(recursive: true);
    }

    final files = inputDir.listSync();
    for (final file in files) {
      if (file is File) {
        final fileName = file.path.split('/').last;
        final outputPath = '${dir['output']}$fileName${dir['extension']}';
        final fileBytes = file.readAsBytesSync();
        final iv = IV.fromSecureRandom(16);  // Random 16-byte IV
        final encryptedBytes = encrypter.encryptBytes(fileBytes, iv: iv);
        // Prepend IV to encrypted data
        File(outputPath).writeAsBytesSync([...iv.bytes, ...encryptedBytes.bytes]);
        print('Encrypted: $outputPath (IV prepended)');
      }
    }
  }
  print('All assets encrypted.');
}