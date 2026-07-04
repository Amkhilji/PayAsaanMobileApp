import 'package:flutter/material.dart';
import '../constants/constants.dart';

class PasswordField extends StatefulWidget {
  TextEditingController? controller;
  String? hintText;
  bool isPassword;
  IconData? icon;
  FormFieldValidator? validator;

  PasswordField(
      {@required this.controller,
      @required this.hintText,
      this.icon,
      required this.isPassword,
      required this.validator});

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: size.height * 0.01, horizontal: size.height * 0.03),
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.isPassword,
        validator: widget.validator,
        decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
                horizontal: size.height * 0.025, vertical: size.height * 0.025),
            prefixIcon: Icon(widget.icon),
            suffixIcon: IconButton(
              icon: !widget.isPassword
                  ? Icon(Icons.visibility_off_outlined)
                  : Icon(Icons.visibility_outlined),
              onPressed: () {
                print("Helooo");
                setState(() {
                  widget.isPassword = !widget.isPassword;
                });
              },
            ),
            hintText: widget.hintText,
            labelText: widget.hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  BorderSide(width: 2, color: Theme.of(context).primaryColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  BorderSide(width: 2, color: Theme.of(context).primaryColor),
            )),
      ),
    );
  }
}
