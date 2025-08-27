import 'package:flutter/material.dart';
import 'package:pdf_view2/utils/asset_decrypter.dart';
import 'videos.dart';
import 'images.dart';
import 'pdf_view_screen.dart';
import 'custom_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> openPdf() async {
    try {
      final file = await decryptToTempFile('assets/encrypted/pdfs/gdm.pdf.enc', 'gdm.pdf');
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PdfViewScreen(path: file.path),
        ),
      );
    } catch (e) {
      print('Decryption error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading PDF: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          children: [
            CustomContainer(
              backgroundColor: Colors.red,
              text: 'PDF',
              onTap: openPdf,
            ),
            CustomContainer(
              backgroundColor: Colors.green,
              text: 'Images',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ImagesScreen()),
                );
              },
            ),
            CustomContainer(
              backgroundColor: Colors.blue,
              text: 'Videos',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const VideosScreen()),
                );
              },
            ),
            CustomContainer(
              backgroundColor: Colors.orange,
              text: 'Quran',
              onTap: () {},
            ),
            CustomContainer(
              backgroundColor: Colors.purple,
              text: 'Islamic',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}