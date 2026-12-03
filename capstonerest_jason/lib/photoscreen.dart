import 'dart:io';

import 'package:capstonerest_jason/appdrawer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class CreatePhotoScreen extends StatefulWidget {
  const CreatePhotoScreen({super.key});

  @override
  State<CreatePhotoScreen> createState() => _CreatePhotoScreenState();
}

class _CreatePhotoScreenState extends State<CreatePhotoScreen> {
  final ImagePicker _picker = ImagePicker();

  XFile? _photo;

  // Open camera and capture a picture
  Future<void> _takePhoto() async {
    final XFile? captured = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );

    if (captured != null && mounted) {
      setState(() {
        _photo = captured;
      });
    }
  }

  Widget displayPickedImage(XFile pickedFile) {
    if (kIsWeb) {
      // On web, pickedFile.path is a blob URL
      return Image.network(pickedFile.path);
    } else {
      // On mobile/desktop, use Image.file
      return Image.file(File(pickedFile.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Photos')),

      // Navigation drawer
      drawer: const AppDrawer(),

      // Display captured picture
      body: Center(
        child: _photo == null
            ? const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.photo_camera, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No image captured yet.',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text('Tap the camera button to take a picture.'),
                ],
              )
            : Padding(
                padding: const EdgeInsets.all(16),
                child: displayPickedImage(_photo!),
              ),
      ),

      // Camera button
      floatingActionButton: FloatingActionButton(
        onPressed: _takePhoto,
        tooltip: 'Take a Picture',
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
