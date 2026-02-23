import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';

class FirebaseStorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();

  /// Upload an image file to Firebase Storage
  TaskEither<Exception, String> uploadImage({
    required File imageFile,
    required String userId,
    String? folder,
  }) {
    return TaskEither.tryCatch(() async {
      print('FirebaseStorageService: Starting upload...');
      print('Image file path: ${imageFile.path}');
      print('User ID: $userId');
      print('Folder: $folder');
      
      final fileName = '${_uuid.v4()}.jpg';
      final path = folder != null ? '$folder/$userId/$fileName' : '$userId/$fileName';
      
      print('Upload path: $path');
      
      final ref = _storage.ref().child(path);
      
      print('Creating upload task...');
      final uploadTask = ref.putFile(
        imageFile,
        SettableMetadata(
          contentType: 'image/jpeg',
          customMetadata: {
            'userId': userId,
            'uploadedAt': DateTime.now().toIso8601String(),
          },
        ),
      );

      print('Waiting for upload to complete...');
      final snapshot = await uploadTask;
      print('Upload completed. Getting download URL...');
      
      final downloadUrl = await snapshot.ref.getDownloadURL();
      print('Download URL: $downloadUrl');
      
      return downloadUrl;
    }, (error, stackTrace) {
      print('FirebaseStorageService error: $error');
      print('Stack trace: $stackTrace');
      return Exception(error.toString());
    });
  }

  /// Upload multiple images to Firebase Storage
  TaskEither<Exception, List<String>> uploadMultipleImages({
    required List<File> imageFiles,
    required String userId,
    String? folder,
  }) {
    return TaskEither.tryCatch(() async {
      final List<String> downloadUrls = [];
      
      for (final imageFile in imageFiles) {
        final result = await uploadImage(
          imageFile: imageFile,
          userId: userId,
          folder: folder,
        ).run();
        
        result.fold(
          (error) => throw error,
          (url) => downloadUrls.add(url),
        );
      }
      
      return downloadUrls;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Delete an image from Firebase Storage
  TaskEither<Exception, void> deleteImage(String imageUrl) {
    return TaskEither.tryCatch(() async {
      final ref = _storage.refFromURL(imageUrl);
      await ref.delete();
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get image metadata
  TaskEither<Exception, FullMetadata> getImageMetadata(String imageUrl) {
    return TaskEither.tryCatch(() async {
      final ref = _storage.refFromURL(imageUrl);
      return await ref.getMetadata();
    }, (error, stackTrace) => Exception(error.toString()));
  }
}
