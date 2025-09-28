import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:podkes_app_73azn/controllers/nav_bar_controller.dart';
import 'package:podkes_app_73azn/screens/load_screen.dart';

class NavScreen extends StatefulWidget {
  const NavScreen({super.key});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavBarController.cur == 0
          ? Drawer(
              child: SafeArea(
                child: Column(
                  children: [
                    Row(
                      children: [
                        TextButton(
                          onPressed: () {
                            context.locale.languageCode == 'ar'
                                ? showDialog(
                                    context: context,
                                    builder: (context) =>
                                        AlertDialog(title: Text("lang".tr())),
                                  )
                                : {
                                    context.setLocale(Locale('ar', 'SA')),

                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LoadScreen(),
                                      ),
                                    ),
                                  };
                            setState(() {});
                          },
                          child: Text("عربي"),
                        ),
                        TextButton(
                          onPressed: () {
                            context.locale.languageCode == 'en'
                                ? showDialog(
                                    context: context,
                                    builder: (context) =>
                                        AlertDialog(title: Text("lang".tr())),
                                  )
                                : {
                                    context.setLocale(Locale('en', 'US')),

                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LoadScreen(),
                                      ),
                                    ),
                                  };
                            setState(() {});
                          },
                          child: Text("ENGLISH"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          : null,
      appBar: NavBarController.cur == 0
          ? AppBar(
              title: Text("title".tr()),
              centerTitle: true,
              actions: [Icon(Icons.notifications)],
            )
          : null,
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          backgroundColor: Color(0xFF252836),
          currentIndex: NavBarController.cur,
          onTap: (value) {
            NavBarController.cur = value;
            setState(() {});
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "discover".tr(),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.subscriptions),
              label: "library".tr(),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "profile".tr(),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: NavBarController.screens[NavBarController.cur],
      ),
    );
  }
}
