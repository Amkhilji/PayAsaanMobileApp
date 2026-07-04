import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/constants.dart';

class CustomTextField extends StatefulWidget {
  TextEditingController? controller;
  String? hintText;
  bool isPassword;
  List<TextInputFormatter> inputFormatters = const [];

  TextInputType? inputType;
  IconData? icon;
  FormFieldValidator? validator;
  int maxLines;

  CustomTextField(
      {@required this.controller,
      required this.hintText,
      this.inputType,
      this.icon,
      this.maxLines = 1,
      required this.inputFormatters,
      required this.isPassword,
      required this.validator});

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: size.height * 0.01, horizontal: size.height * 0.03),
      child: TextFormField(
        maxLines: widget.maxLines,
        // autovalidateMode: AutovalidateMode.onUserInteraction,
        inputFormatters: widget.inputFormatters,
        controller: widget.controller,
        obscureText: widget.isPassword,
        validator: widget.validator,
        keyboardType: widget.inputType,
        decoration: InputDecoration(
            prefixIcon: Icon(widget.icon),
            contentPadding: EdgeInsets.symmetric(
                horizontal: size.height * 0.025, vertical: size.height * 0.025),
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
