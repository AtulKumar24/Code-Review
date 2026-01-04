import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'dart:ui';

class CustomItems {
  void showCustomSnackBar(
    BuildContext context, {
    required String message,
    required bool isError,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: Colors.white,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  fontFamily: 'Afacad', // Using your app's font
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: isError ? Colors.redAccent : const Color(0xFF22bc66),
        behavior: SnackBarBehavior.floating,
        // Makes it float above the bottom
        margin: const EdgeInsets.all(16),
        // Adds space around the bar
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
        elevation: 4,
      ),
    );
  }

  Future<File?> pickProfileImage() async {
    final picker = ImagePicker();
    try {
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1024,
      );

      if (image == null) return null;
      return File(image.path);
    } catch (e) {
      debugPrint("Error picking image: $e");
      return null;
    }
  }

  Future<File> convertJPEG(File photo) async {
    final bytes = await photo.readAsBytes();
    final img.Image? decodedImage = img.decodeImage(bytes);

    if (decodedImage == null) throw Exception("Could not decode image");

    final jpegBytes = img.encodeJpg(decodedImage, quality: 85);
    final String newPath = photo.path.replaceAll(RegExp(r'\.(png|webp|heic|jpeg|jpg|PNG|JPG)$'), '.jpg');

    final File newFile = File(newPath);
    await newFile.writeAsBytes(jpegBytes);

    return newFile;
  }

  Future<void> cacheImage(String photo)async{
    CachedNetworkImage(
      imageUrl: 'http://15.134.220.19/$photo',
      fit: BoxFit.cover,
      placeholder: (_,_) => const CircularProgressIndicator(),
      errorWidget: (_,_,_) => const Icon(Icons.error),
    );
  }
}