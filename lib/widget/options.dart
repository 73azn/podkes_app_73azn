import 'package:flutter/material.dart';

/*
this widget for the options on profile page 
 */

class Options extends StatefulWidget {
  final Icon icon;
  final String option;
  const Options(this.icon, this.option, {super.key});

  @override
  // ignore: no_logic_in_create_state
  State<Options> createState() => _OptionsState(icon, option);
}

class _OptionsState extends State<Options> {
  Icon icon;
  String option;
  _OptionsState(this.icon, this.option);
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 50, height: 50, child: icon),
        Text(option),
      ],
    );
  }
}
