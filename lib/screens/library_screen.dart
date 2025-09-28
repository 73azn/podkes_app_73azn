import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:podkes_app_73azn/controllers/app_controller.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("library".tr()), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          spacing: 100,
          children: [
            _listOfcontent("played recently".tr(), AppController.played),
            _listOfcontent("your playlist".tr(), AppController.played),
          ],
        ),
      ),
    );
  }

  Container _listOfcontent(String nameOfView, List<Widget> list) {
    return Container(
      padding: EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xFF252836),
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: Column(
        spacing: 10,
        children: [
          Row(
            children: [
              Text(nameOfView, style: TextStyle(color: Color(0xff80828E))),
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 200,
            child: SingleChildScrollView(
              child: Column(
                spacing: 20,
                children: list.isEmpty ? [Text("empty".tr())] : list,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
