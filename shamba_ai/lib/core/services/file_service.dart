import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

final fileServiceProvider = Provider<FileService>((_) => FileService());

class FileService {
  Future<File?> pickAndCacheFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result == null || result.files.single.path == null) return null;
    final picked = File(result.files.single.path!);
    final cacheDir = await getTemporaryDirectory();
    final saved = File(p.join(cacheDir.path, result.files.single.name));
    return picked.copy(saved.path);
  }
}
