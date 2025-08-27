import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pdf_view2/utils/asset_decrypter.dart';

class ImagesScreen extends StatelessWidget {
  const ImagesScreen({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Product 1',
      'price': 19.99,
      'encPath': 'assets/encrypted/images/v8.png.enc',
    },
    {
      'name': 'Product 2',
      'price': 29.99,
      'encPath': 'assets/encrypted/images/parlor.jpg.enc',
    },
    {
      'name': 'Product 3',
      'price': 39.99,
      'encPath': 'assets/encrypted/images/vegetable.jpeg.enc',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Products',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  FutureBuilder<Uint8List>(
                    future: decryptAsset(product['encPath']),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return Image.memory(
                          snapshot.data! as Uint8List,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        );
                      } else if (snapshot.hasError) {
                        return const Icon(Icons.broken_image, size: 100, color: Colors.grey);
                      }
                      return const CircularProgressIndicator();
                    },
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product['name'],
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '\$${product['price'].toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 16, color: Colors.green),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}