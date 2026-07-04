import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import '../model/beneficiaryModel.dart';
import '../services/base_service.dart';

class BeneficiaryController extends BaseApi with ChangeNotifier {
  BeneficiaryModel _beneficiaryModel = BeneficiaryModel();
  BeneficiaryModel get beneficiaryModel => _beneficiaryModel;

  getBeneficiaries() async {
    try {
      EasyLoading.show(status: "Please Wait");
      var response =
          await api.httpGet(endPath: "Beneficiaries", path: "pral/Beneficiary");
      print("Status code= ${response.statusCode}");
      print("Body= ${response.body}");

      if (response.statusCode == 202) {
        EasyLoading.dismiss();
        _beneficiaryModel =
            BeneficiaryModel.fromJson(json.decode(response.body));
        notifyListeners();
      }
    } catch (e) {
      EasyLoading.showError("Something went wrong");
      notifyListeners();

      throw e;
    }
  }
}
