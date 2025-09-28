import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:podkes_app_73azn/controllers/app_controller.dart';
import 'package:podkes_app_73azn/widget/options.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _pickImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        AppController.profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("profile".tr()), centerTitle: true),
      body: SafeArea(
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    color: Color(0xff252836),
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      fit: BoxFit.fill,
                      image: AppController.profileImage == null
                          ? AssetImage("assets/images/profile.png")
                          : FileImage(AppController.profileImage!),
                    ),
                  ),
                ),
              ],
            ),
            Theme(
              data: ThemeData(
                highlightColor: Colors.white,
                splashColor: Colors.black12,
              ),
              child: TextButton(
                onPressed: () {
                  _pickImageFromGallery();
                },
                child: Text(
                  "change profile".tr(),
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            Container(
              width: double.infinity,
              height: 200,
              child: ListView(
                children: ListTile.divideTiles(
                  context: context,
                  tiles: [
                    Options(Icon(Icons.forward), "change theme".tr()),
                    Options(Icon(Icons.share), "privacy".tr()),
                    Options(Icon(Icons.info), "about".tr()),
                    InkWell(
                      onTap: () {},
                      child: Options(Icon(Icons.logout), "logout".tr()),
                    ),
                  ],
                ).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
