import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

import '../constants/constants.dart';

class PhoneField extends StatefulWidget {
  TextEditingController? controller;
  String? hintText;
  bool isPassword;
  List<TextInputFormatter> inputFormatters = const [];
  bool getCode=false;
  TextInputType? inputType;
  String? prefix;

  FormFieldValidator? validator;
  PhoneField(
      {@required this.controller,
      required this.hintText,
        required this.getCode,
      this.inputType,
       required this.inputFormatters,
      this.prefix,
      required this.isPassword,
      required this.validator});

  @override
  State<PhoneField> createState() => _PhoneFieldState();
}

class _PhoneFieldState extends State<PhoneField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters: widget.inputFormatters,
      controller: widget.controller,
      obscureText: widget.isPassword,
      validator: widget.validator,
      keyboardType: TextInputType.phone,
      // maxLength: 10,
      enabled: widget.getCode,

      decoration: InputDecoration(
          prefix: SizedBox(
              width: size.width * 0.1,
              child: Row(children: [
                Text(widget.prefix!),
                SizedBox(
                  width: size.width * 0.01,
                ),
                Container(
                  width: 1,
                  color: Colors.black,
                  height: size.height * 0.025,
                )
              ])),
          contentPadding: EdgeInsets.symmetric(
              horizontal: size.height * 0.025, vertical: size.height * 0.025),
          hintText: widget.hintText,
          labelText: widget.hintText,
          border: widget.getCode?OutlineInputBorder(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
            borderSide:
                BorderSide(width: 2, color: Theme.of(context).primaryColor),
          ):OutlineInputBorder(
            borderRadius:  BorderRadius.circular(
                10),
            borderSide:
            BorderSide(width: 2, color: Theme.of(context).primaryColor),
          ),
          focusedBorder: widget.getCode?OutlineInputBorder(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
            borderSide:
            BorderSide(width: 2, color: Theme.of(context).primaryColor),
          ):OutlineInputBorder(
            borderRadius:  BorderRadius.circular(
                10),
            borderSide:
            BorderSide(width: 2, color: Theme.of(context).primaryColor),
          ),),
    );
  }
}
