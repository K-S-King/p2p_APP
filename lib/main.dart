import 'package:flutter/material.dart';
import 'utils/dexp2p_links.dart'; // ✅ Assumed to contain generateDexP2PLink()
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart'; // 🆕 For clipboard
import 'package:share_plus/share_plus.dart'; // 🆕 For native share dialog

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: MyHomePage()),
  );
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<PlatformFile> pickedFiles = []; // 📁 Holds selected files
  String? shareLink; // 🆕 (Line 17) Holds generated DexP2P link

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('DexP2P', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(221, 27, 23, 103),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Welcome to DexP2P!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                FilePickerResult? result = await FilePicker.platform.pickFiles(
                  allowMultiple: true,
                );
                if (result != null && result.files.isNotEmpty) {
                  setState(() {
                    pickedFiles = result.files;
                    shareLink = generateDexP2PLink(pickedFiles); // 🆕 (Line 36)
                  });
                }
              },
              child: const Text('Pick files'),
            ),

            if (pickedFiles.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text(
                'Files Ready for Dex Magic:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              ...pickedFiles.map(
                (file) => Text(file.name, style: const TextStyle(fontSize: 14)),
              ),
              const SizedBox(height: 20),
              if (shareLink != null) ...[
                Text(
                  '🔗 $shareLink',
                  style: const TextStyle(fontSize: 14),
                ), // 🆕 (Line 57)
                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(text: shareLink!),
                    ); // 🆕 (Line 58)
                  },
                  child: const Text('Copy to Clipboard'),
                ),

                const SizedBox(height: 10),

                ElevatedButton(
                  onPressed: () {
                    Share.share(
                      shareLink!, // 🆕 (Line 59)
                      subject: 'DexP2P File Share',
                    ); // 🆕 (Line 59)
                  },
                  child: const Text('Share Link'),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
