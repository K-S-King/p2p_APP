// 📁 File: utils/dexp2p_links.dart

import 'package:file_picker/file_picker.dart';

String generateDexP2PLink(List<PlatformFile> files) {
  // 🧠 Create a mock link using file names
  final fileNames = files.map((f) => Uri.encodeComponent(f.name)).join(',');
  return 'https://dexp2p.link/share?files=$fileNames';
}
