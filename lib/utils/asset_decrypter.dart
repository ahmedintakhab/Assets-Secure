import 'dart:io';
import 'dart:typed_data';
import 'package:encrypt/encrypt.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

Future<Uint8List> decryptAsset(String assetPath) async {
  const storage = FlutterSecureStorage();
  final keyString = await storage.read(key: 'encKey') ?? '';
  if (keyString.isEmpty) throw Exception('Encryption key not found');
  final key = Key.fromBase64(keyString);
  final encrypter = Encrypter(AES(key));

  final encryptedBytes = await rootBundle.load(assetPath);
  final encryptedData = encryptedBytes.buffer.asUint8List();
  if (encryptedData.length < 16) throw Exception('Invalid encrypted file');
  final iv = IV(encryptedData.sublist(0, 16));  // Correct
  final ciphertext = Encrypted(encryptedData.sublist(16));
  final decryptedBytes = encrypter.decryptBytes(ciphertext, iv: iv);
  return Uint8List.fromList(decryptedBytes);
}

Future<File> decryptToTempFile(String assetPath, String fileName) async {
  final decryptedBytes = await decryptAsset(assetPath);
  final tempDir = await getTemporaryDirectory();
  final tempFile = File('${tempDir.path}/$fileName');
  await tempFile.writeAsBytes(decryptedBytes);
  return tempFile;
}