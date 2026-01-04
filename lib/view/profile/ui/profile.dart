import 'dart:io';

import 'package:codereview/core/services/authsevice.dart';
import 'package:codereview/core/services/storage/usercache.dart';
import 'package:codereview/domain/entities/userentity.dart';
import 'package:codereview/widgets/custom.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final UserCache userCache = UserCache();
  late Future<UserEntity?> user;
  File? _selectedImage;


  @override
  void initState() {
    user = userCache.getUser();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<UserEntity?>(
        future: user,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final user = snapshot.data!;
          final String baseUrl = "http://15.134.220.19";

          return SafeArea(
            child: Center(
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage('$baseUrl${user.photo}'),
                  ),
                  TextButton(onPressed: () async{
                    final ImagePicker picker = ImagePicker();
                    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                    if (image != null) {
                      final picked  = await CustomItems().convertJPEG(File(image.path));
                      setState(() {
                        _selectedImage = File(image.path);
                      });
                      await AuthService().updatePhoto(
                          picked,
                      );
                    }
                  }, child: Text("Edit" , style: const TextStyle(fontSize: 16))),
                  const SizedBox(height: 40),
                  Text(user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text(user.email , style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          );
        }
      )
    );
  }
}
