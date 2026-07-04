import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../constants/constants.dart';

class CustomIconButtom extends StatelessWidget {
  String? label;
  final onPressed;
  Color? textColor;
  Color? buttonColor;
  IconData? icon;

  CustomIconButtom(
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        height: size.height * 0.07,
        color: buttonColor,
        // minWidth: size.width * 0.3,
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              label!,
              textAlign: TextAlign.justify,
              style: TextStyle(
                  fontSize: size.height * 0.02,
                  fontWeight: FontWeight.bold,
                  color: textColor),
            ),
            SizedBox(
              width: 10,
            ),
            Icon(
              icon,
              color: textColor,
            ),
          ],
        ),
      ),
    );
  }
}
