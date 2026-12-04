import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ResultView extends StatelessWidget {
  const ResultView({super.key, required this.bytes, required this.fileName});

  final Uint8List bytes;
  final String fileName;

  Future<String> _saveToAppFolder() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes, flush: true);
    return file.path;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.memory(bytes, fit: BoxFit.contain),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            FilledButton.icon(
              icon: const Icon(Icons.save_alt),
              label: const Text('حفظ'),
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                final path = await _saveToAppFolder();
                messenger.showSnackBar(SnackBar(content: Text('تم الحفظ: $path')));
              },
            ),
            OutlinedButton.icon(
              icon: const Icon(Icons.share),
              label: const Text('مشاركة وحفظ في المعرض'),
              onPressed: () async {
                final path = await _saveToAppFolder();
                await Share.shareXFiles([XFile(path)]);
              },
            ),
          ],
        ),
      ],
    );
  }
}
