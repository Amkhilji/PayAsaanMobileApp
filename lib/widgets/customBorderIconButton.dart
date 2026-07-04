import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../constants/constants.dart';

class CustomIconBorderButton extends StatelessWidget {
  String? label;
  final onPressed;
  Color? textColor;
  Color? buttonColor;
  IconData? icon;

  CustomIconBorderButton(
      {required this.onPressed,
      this.buttonColor,
      this.label,
      this.textColor,
      this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: MaterialButton(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
            side: BorderSide(color: textColor!)),
        height: size.height * 0.07,
        color: buttonColor,
        // minWidth: size.width * 0.2,
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(
              icon,
              color: textColor,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              label!,
              textAlign: TextAlign.justify,
              style: TextStyle(
                  fontSize: size.height * 0.02,
                  fontWeight: FontWeight.bold,
                  color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
