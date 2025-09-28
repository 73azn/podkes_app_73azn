import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:podkes_app_73azn/controllers/intro_controller.dart';
import 'package:podkes_app_73azn/screens/home_screen.dart';
import 'package:podkes_app_73azn/screens/nav_screen.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 10,
            children: [
              SizedBox(height: 20),
              Image.asset("assets/images/intro.png"),
              Text(
                "title".tr(),
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              Container(
                width: 400,
                height: 120,
                padding: EdgeInsets.all(20),
                child: PageView.builder(
                  controller: IntroController.page,
                  itemCount: IntroController.descriptions.length,
                  itemBuilder: ((context, index) {
                    return Text(IntroController.descriptions[index]);
                  }),
                  onPageChanged: (value) {
                    IntroController.pageIndex = value;
                    setState(() {});
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: List.generate(IntroController.descriptions.length, (
                  index,
                ) {
                  return index == IntroController.pageIndex
                      ? Container(
                          width: 40,
                          height: 15,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Color(0xFF525298),
                            borderRadius: BorderRadius.all(Radius.circular(40)),
                          ),
                        )
                      : Container(
                          width: 40,
                          height: 15,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF4D4F58),
                          ),
                        );
                }),
              ),
              SizedBox(height: 15),

              InkWell(
                highlightColor: Colors.transparent,
                hoverColor: Color(0xFF525298),
                splashFactory: NoSplash.splashFactory,
                onTap: () {
                  IntroController.page.nextPage(
                    duration: Duration(seconds: 1),
                    curve: Curves.ease,
                  );
                  if (IntroController.pageIndex ==
                      IntroController.descriptions.length - 1) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => NavScreen()),
                    );
                  }
                  setState(() {});
                },
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                  ),
                  child: Icon(
                    IntroController.pageIndex ==
                            IntroController.descriptions.length - 1
                        ? Icons.check
                        : Icons.arrow_forward,
                    color: Color(0xFF525298),
                    size: 40,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
