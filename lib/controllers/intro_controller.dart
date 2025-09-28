import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

class IntroController {
  static PageController page = PageController();
  static List<String> descriptions = ["des1".tr(), "des2".tr(), "des3".tr()];
  static int pageIndex = 0;
}
