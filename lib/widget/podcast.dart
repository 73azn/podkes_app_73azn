import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:podkes_app_73azn/controllers/app_controller.dart';
import 'package:podkes_app_73azn/screens/player_screen.dart';
import 'package:podkes_app_73azn/widget/smallcast.dart';

/*
this widget for the main podcasts on the home page
 */

class Podcast extends StatelessWidget {
  const Podcast({super.key});

  @override
  Widget build(BuildContext context) {
    List<Color> colors = [
      Color(0xFFB548C6),
      Color(0xFF32A7E2),
      Color(0xFFEC663C),
      Color(0xFFFFBF47),
    ];
    Color getColor() => (colors[Random().nextInt(colors.length)]);
    String getPerson() =>
        ("assets/images/person${Random().nextInt(4) + 1}.png");
    String getAuth() => ("auth${Random().nextInt(4) + 1}").tr();
    String gettitle() => ("title${Random().nextInt(4) + 1}").tr();

    Color localColor = getColor();
    String localPerson = getPerson();
    String localAuth = getAuth();
    String localTitle = gettitle();
    return Container(
      width: 155,
      child: InkWell(
        onTap: () {
          AppController.played.add(
            SmallCast(
              ColorFiltered(
                colorFilter: const ColorFilter.matrix(<double>[
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: Image.asset(localPerson, width: 50, height: 50),
              ),
              localTitle,
              localColor,
            ),
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlayerScreen(
                ColorFiltered(
                  colorFilter: const ColorFilter.matrix(<double>[
                    0.2126,
                    0.7152,
                    0.0722,
                    0,
                    0,
                    0.2126,
                    0.7152,
                    0.0722,
                    0,
                    0,
                    0.2126,
                    0.7152,
                    0.0722,
                    0,
                    0,
                    0,
                    0,
                    0,
                    1,
                    0,
                  ]),
                  child: Image.asset(localPerson, width: 50, height: 50),
                ),
                localAuth,
                localTitle,
                localColor,
              ),
            ),
          );
        },
        child: Column(
          spacing: 5,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: 150,
              height: 140,

              decoration: BoxDecoration(
                color: localColor,
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: ColorFiltered(
                colorFilter: const ColorFilter.matrix(<double>[
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0.2126,
                  0.7152,
                  0.0722,
                  0,
                  0,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: Image.asset(localPerson),
              ),
            ),
            Text(localTitle, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(localAuth),
          ],
        ),
      ),
    );
  }
}
