import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';

Padding labelText({required label}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
    child: Text(
      label,
      textAlign: TextAlign.justify,
      style: TextStyle(
          fontSize: size.height * 0.03,
          fontWeight: FontWeight.w600,
          color: Colors.black),
    ),
  );
}

Padding mediumSizeText({required label}) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: size.height * 0.01),
    child: Text(
      label,
      textAlign: TextAlign.justify,
      style: TextStyle(
          fontSize: size.height * 0.023,
          fontWeight: FontWeight.w500,
          color: Colors.black),
    ),
  );
}

Container roundDP({required image, dpSize}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: size.width * 0.02),
    width: dpSize ?? size.height * 0.05,
    height: dpSize ?? size.height * 0.05,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(50),
    ),
    child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: Image(
          image: AssetImage(image),
          fit: BoxFit.cover,
        )),
  );
}

Container roundNetworkDP({required image, dpSize}) {
  return Container(
    margin: EdgeInsets.symmetric(horizontal: size.width * 0.02),
    width: dpSize ?? size.height * 0.05,
    height: dpSize ?? size.height * 0.05,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(50),
    ),
    child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: Image(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        )),
  );
}
