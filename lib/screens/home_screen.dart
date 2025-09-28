import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:podkes_app_73azn/widget/podcast.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        spacing: 15,
        children: [
          SearchBar(
            hintText: "search".tr(),
            trailing: <Widget>[Icon(Icons.search)],
          ),
          SingleChildScrollView(
            child: Row(
              spacing: 20,
              children: [
                FilterChip(label: Text("all").tr(), onSelected: (x) {}),
                FilterChip(label: Text("tech").tr(), onSelected: (x) {}),
                FilterChip(label: Text("comedy".tr()), onSelected: (x) {}),
                FilterChip(label: Text("life").tr(), onSelected: (x) {}),
              ],
            ),
          ),

          Row(
            children: [
              Text(
                "trending".tr(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
              ),
            ],
          ),
          Wrap(
            spacing: 18,
            runSpacing: 18,
            direction: Axis.horizontal,
            children: [
              Podcast(),
              Podcast(),
              Podcast(),
              Podcast(),
              Podcast(),
              Podcast(),
            ],
          ),
        ],
      ),
    );
  }
}
