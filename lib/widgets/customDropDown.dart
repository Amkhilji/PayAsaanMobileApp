import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';

class CustomDropDownField extends StatefulWidget {
  List<String>? country;
  String? hintText;
  var selectedValue;
  CustomDropDownField(
      {required this.country,
      required this.hintText,
      required this.selectedValue});

  @override
  State<CustomDropDownField> createState() => _CustomDropDownFieldState();
}

class _CustomDropDownFieldState extends State<CustomDropDownField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: size.height * 0.02, horizontal: size.height * 0.04),
      child: DropdownButtonHideUnderline(
        child: DropdownButtonFormField2<String>(
          decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                  horizontal: size.height * 0.025,
                  vertical: size.height * 0.025),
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
          isExpanded: true,
          // buttonPadding: EdgeInsets.symmetric(
          //     horizontal: size.height * 0.01, vertical: size.height * 0.01),
          value: widget.selectedValue,
          hint: const Text("Select Country"),
          iconStyleData: const IconStyleData(
            icon: Icon(Icons.keyboard_arrow_down_rounded),
          ),
          items: widget.country!
              .map((item) => DropdownMenuItem<String>(
                  value: item, child: Text(item.toString())))
              .toList(),
          onChanged: (value) {
            setState(() {
              widget.selectedValue = value as String;
            });
          },
        ),
      ),
    );
  }
}
