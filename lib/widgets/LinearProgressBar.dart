import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import '../constants/constants.dart';

class LinerProgressBar extends StatefulWidget {
  int? progress = 0;
  LinerProgressBar({@required this.progress});

  @override
  State<LinerProgressBar> createState() => _LinerProgressBarState();
}

class _LinerProgressBarState extends State<LinerProgressBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          vertical: size.height * 0.02, horizontal: size.width * 0.02),
      // height: size.height * 0.1,
      width: double.infinity,
      margin: EdgeInsets.symmetric(
          horizontal: size.width * 0.02, vertical: size.height * 0.01),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(color: Colors.grey, offset: Offset(0, 2), blurRadius: 5),
          ]),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Payment process is ${widget.progress} % completed.",
            style: TextStyle(
                fontWeight: FontWeight.w700, fontSize: size.height * 0.02),
          ),
          SizedBox(
            height: size.height * 0.02,
          ),
          Stack(
            children: [
              Container(
                height: size.height * 0.03,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              Container(
                alignment: Alignment.center,
                height: size.height * 0.03,
                width: widget.progress == 0
                    ? size.width * 0.09
                    : size.width * widget.progress! / 100,
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  " ${widget.progress}% ",
                  style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      fontSize: size.height * 0.02),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
