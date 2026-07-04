import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../constants/constants.dart';

class CustomBorderButton extends StatelessWidget {
  String? label;
  final onPressed;
  Color? textColor;
  Color? buttonColor;

  CustomBorderButton(
      {required this.onPressed, this.buttonColor, this.label, this.textColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: MaterialButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
            side: BorderSide(color: textColor!)),
        height: size.height * 0.06,
        color: buttonColor,
        minWidth: size.width * 0.3,
        onPressed: onPressed,
        child: Text(
          label!,
          textAlign: TextAlign.justify,
          style: TextStyle(
              fontSize: size.height * 0.02,
              fontWeight: FontWeight.bold,
              color: textColor),
        ),
      ),
    );
  }
}
