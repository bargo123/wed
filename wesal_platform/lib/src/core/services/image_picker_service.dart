import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:fpdart/fpdart.dart';


class ImagePickerService {
  final ImagePicker _picker = ImagePicker();

  /// Pick an image from gallery or camera
  TaskEither<Exception, File> pickImage({
    ImageSource source = ImageSource.gallery,
    bool cropImage = true,
  }) {
    return TaskEither.tryCatch(() async {
      final XFile? image = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1920,
        maxHeight: 1920,
      );

      if (image == null) {
        throw Exception('No image selected');
      }

      File imageFile = File(image.path);

      if (cropImage) {
        final croppedFile = await ImageCropper().cropImage(
          sourcePath: imageFile.path,
          aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
          uiSettings: [
            AndroidUiSettings(
              toolbarTitle: 'Crop Image',
              toolbarColor: const Color(0xFF6B46C1),
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.square,
              lockAspectRatio: false,
            ),
            IOSUiSettings(
              title: 'Crop Image',
              aspectRatioLockEnabled: false,
              resetAspectRatioEnabled: true,
            ),
          ],
        );

        if (croppedFile != null) {
          imageFile = File(croppedFile.path);
        }else{
          throw Exception('No image selected');
      }        
      }

      return imageFile;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Pick multiple images from gallery
  TaskEither<Exception, List<File>> pickMultipleImages({
    int maxImages = 5,
  }) {
    return TaskEither.tryCatch(() async {
      final List<XFile> images = await _picker.pickMultiImage(
        imageQuality: 80,
        maxWidth: 1920,
        maxHeight: 1920,
      );

      if (images.isEmpty) {
        throw Exception('No images selected');
      }

      if (images.length > maxImages) {
        throw Exception('Maximum $maxImages images allowed');
      }

      return images.map((image) => File(image.path)).toList();
    }, (error, stackTrace) => Exception(error.toString()));
  }
}
