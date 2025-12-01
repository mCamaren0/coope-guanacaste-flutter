import 'dart:io';
import 'dart:developer' as developer;

import 'package:firebase_storage/firebase_storage.dart';

class ImagenService {
  final FirebaseStorage storage = FirebaseStorage.instance;

  Future<String?> uploadImage({
    required File file,
    required String path,
  }) async {
    try {
      final ref = storage.ref().child(path);
      final uploadTask = await ref.putFile(file);
      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      developer.log('Error uploading image: $e');
      return null;
    }
  }
}
