import 'package:flutter/widgets.dart';
import 'package:podkes_app_73azn/screens/home_layer.dart';
import 'package:podkes_app_73azn/screens/home_screen.dart';
import 'package:podkes_app_73azn/screens/library_screen.dart';
import 'package:podkes_app_73azn/screens/profile_screen.dart';

abstract class NavBarController {
  static int cur = 0;
  static List<Widget> screens = [HomeLayer(), LibraryScreen(), ProfileScreen()];
}
