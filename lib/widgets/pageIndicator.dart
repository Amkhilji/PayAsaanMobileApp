import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import '../constants/constants.dart';

class PageIndicator extends StatelessWidget {
  int pageNum = 1;
  PageIndicator({required this.pageNum});

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: EdgeInsets.only(right: size.width * 0.05),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            alignment: Alignment.center,
            height: size.width * 0.06,
            width: size.width * 0.06,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: pageNum == 1
                  ? Theme.of(context).primaryColor
                  : Colors.black12,
            ),
            child: Text(
              "1",
              style: TextStyle(
                  color: pageNum == 1
                      ? Colors.white
                      : Theme.of(context).primaryColor,
                  fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Stack(
            children: [
              Container(
                height: 5,
                width: size.width * 0.15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.black12,
                ),
              ),
              Container(
                height: 5,
                width: pageNum == 1 ? size.width * 0.15 / 2 : size.width * 0.15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.indigo,
                ),
              ),
            ],
          ),
          SizedBox(
            width: 10,
          ),
          Container(
            alignment: Alignment.center,
            height: size.width * 0.06,
            width: size.width * 0.06,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: pageNum == 2
                  ? Theme.of(context).primaryColor
                  : Colors.black12,
            ),
            child: Text(
              "2",
              style: TextStyle(
                  color: pageNum == 2
                      ? Colors.white
                      : Theme.of(context).primaryColor,
                  fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Stack(
            children: [
              Container(
                height: 5,
                width: size.width * 0.15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.black12,
                ),
              ),
              Container(
                height: 5,
                width: pageNum == 2 ? size.width * 0.15 / 2 : size.width * 0.15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: pageNum == 2 || pageNum > 2
                      ? Theme.of(context).primaryColor
                      : Colors.black12,
                ),
              ),
            ],
          ),
          SizedBox(
            width: 10,
          ),
          Container(
            alignment: Alignment.center,
            height: size.width * 0.06,
            width: size.width * 0.06,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: pageNum == 3
                  ? Theme.of(context).primaryColor
                  : Colors.black12,
            ),
            child: Text(
              "3",
              style: TextStyle(
                  color: pageNum == 3
                      ? Colors.white
                      : Theme.of(context).primaryColor,
                  fontWeight: FontWeight.w600),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Stack(
            children: [
              Container(
                height: 5,
                width: size.width * 0.15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: Colors.black12,
                ),
              ),
              Container(
                height: 5,
                width: pageNum == 3 ? size.width * 0.15 / 2 : size.width * 0.15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: pageNum == 3 || pageNum > 3
                      ? Theme.of(context).primaryColor
                      : Colors.black12,
                ),
              ),
            ],
          ),
          SizedBox(
            width: 10,
          ),
          Container(
            alignment: Alignment.center,
            height: size.width * 0.06,
            width: size.width * 0.06,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: pageNum == 4
                  ? Theme.of(context).primaryColor
                  : Colors.black12,
            ),
            child: Text(
              "4",
              style: TextStyle(
                  color: pageNum == 4
                      ? Colors.white
                      : Theme.of(context).primaryColor,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
