import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

class MyFunctions {

  static Future<void> selectGalleyImage(
      BuildContext context, ValueNotifier<String?> imageController) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final String filePath = pickedFile.path;
      imageController.value = filePath;
    }
  }

  static Future<void> selectGalleyVideo(
      BuildContext context, ValueNotifier<String?> videoController) async {
    final picker = ImagePicker();
    final XFile? pickedFile = await picker.pickVideo(source: ImageSource.gallery);

    if (pickedFile != null) {
      final String filePath = pickedFile.path;
      videoController.value = filePath;
    }
  }
}
