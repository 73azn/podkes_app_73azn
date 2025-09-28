import 'dart:async';

import 'package:flutter/material.dart';
import 'package:podkes_app_73azn/screens/home_screen.dart';
import 'package:podkes_app_73azn/screens/shimmer_home.dart';

class HomeLayer extends StatefulWidget {
  const HomeLayer({super.key});

  @override
  State<HomeLayer> createState() => _HomeLayerState();
}

class _HomeLayerState extends State<HomeLayer> {
  bool _isLoading = true;
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 1, milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading ? ShimmerHome() : HomeScreen();
  }
}
