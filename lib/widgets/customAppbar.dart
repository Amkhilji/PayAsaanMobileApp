import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import '../constants/constants.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  Widget? leading;
  Widget? title;
  Widget? trailing;
  CustomAppbar({this.title, this.leading, this.trailing});

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
        preferredSize: Size.fromHeight(150),
        child: Container(
          alignment: Alignment.bottomCenter,
          height: size.height * 0.1,
          decoration: const BoxDecoration(
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: size.height * 0.04,
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Expanded(
                  child: Row(
                    children: [
                      SizedBox(
                          width: size.width * 0.1,
                          child: leading ?? SizedBox()),
                      title!
                    ],
                  ),
                ),
                trailing ?? SizedBox()
              ]),
            ],
          ),
        ));
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(size.height * 0.15);
}
