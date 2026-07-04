import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import '../../constants/constants.dart';
import '../../controller/beneficiaryController.dart';
import 'sub_beneficiary.dart';
import '../../widgets/commonWidgets.dart';
import '../../widgets/customAppbar.dart';
import 'package:provider/provider.dart';

class BeneficiaryScreen extends StatefulWidget {
  const BeneficiaryScreen({super.key});

  @override
  State<BeneficiaryScreen> createState() => _BeneficiaryScreenState();
}

class _BeneficiaryScreenState extends State<BeneficiaryScreen> {
  bool _isLoading = false;

  getBeneficiaries() async {
    setState(() {
      _isLoading = true;
    });
    await Provider.of<BeneficiaryController>(context, listen: false)
        .getBeneficiaries();

    setState(() {
      _isLoading = false;
    });
  }

  @override
  didChangeDependencies() {
    getBeneficiaries();
    super.didChangeDependencies();
  }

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
      body: _isLoading
          ? Center(
              // child: CircularProgressIndicator(),
              )
          : Consumer<BeneficiaryController>(builder: (context, provider, _) {
              return Container(
                padding: EdgeInsets.all(10),
                height: double.infinity,
                width: double.infinity,
                child: Column(children: [
                  Align(
                      alignment: Alignment.centerLeft,
                      child: labelText(label: "PRAL- Beneficiaries")),
                  SizedBox(
                    height: size.height * 0.02,
                  ),
                  Expanded(
                      child: ListView.builder(
                    itemCount: provider.beneficiaryModel.data!.length,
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
                          onTap: (() {
                            print("hello");
                            Get.to(SubBeneficiary());
                          }),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          style: ListTileStyle.list,
                          leading: roundNetworkDP(
                              image:
                                  "http://ahis.vdc.services:8446${provider.beneficiaryModel.data![index].imageUrl}"),
                          title: Text(
                            provider.beneficiaryModel.data![index].fullName!,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo[900],
                                fontSize: size.height * 0.02),
                          ),
                          subtitle: Text(provider
                              .beneficiaryModel.data![index].shortName!),
                        ),
                      );
                    }),
                  ))
                ]),
              );
            }),
    );
  }
}
