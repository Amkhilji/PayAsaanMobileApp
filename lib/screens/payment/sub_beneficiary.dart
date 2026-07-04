import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import '../../constants/constants.dart';
import '../../widgets/customAppbar.dart';

import '../../widgets/commonWidgets.dart';

class SubBeneficiary extends StatefulWidget {
  const SubBeneficiary({super.key});

  @override
  State<SubBeneficiary> createState() => _SubBeneficiaryState();
}

class _SubBeneficiaryState extends State<SubBeneficiary> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbar(
        leading: IconButton(
          icon: Icon(Ionicons.arrow_back),
          onPressed: (() => Get.back()),
        ),
        title: IconButton(
          icon: Icon(Ionicons.search),
          onPressed: () {},
        ),
        trailing: roundDP(image: "assets/images/portrait.jfif"),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        height: double.infinity,
        width: double.infinity,
        child: Column(children: [
          Align(
              alignment: Alignment.centerLeft,
              child: labelText(label: "PRAL- Challans")),
          SizedBox(
            height: size.height * 0.02,
          ),
          Expanded(
              child: ListView.builder(
            itemCount: 5,
            itemBuilder: ((context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 5),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                          offset: Offset(0, 3),
                          blurRadius: 10,
                          spreadRadius: 0.01,
                          color: Colors.black12)
                    ]),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  style: ListTileStyle.list,
                  leading: CircleAvatar(
                    radius: size.height * 0.05,
                    backgroundColor: Colors.indigo[900],
                    child: Text(
                      "P O",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                  title: Text(
                    "Passport Fee",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo[900],
                        fontSize: size.height * 0.02),
                  ),
                  subtitle: Text("Passport Office"),
                ),
              );
            }),
          ))
        ]),
      ),
    );
  }
}
