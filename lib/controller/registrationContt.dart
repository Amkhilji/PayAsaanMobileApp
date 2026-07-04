import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import '../model/accessTokenModel.dart';
import '../model/countriesMode.dart';
import '../model/loginModel.dart';
import '../model/registrationModel.dart';
import '../model/verificationCodeModel.dart';
import '../model/verifyCodeModel.dart';
import '../screens/login.dart';
import '../services/base_service.dart';
import 'package:http/http.dart' as http;

class RegistrationCont extends BaseApi with ChangeNotifier {
  AccessTokenModel _accessTokenModel = AccessTokenModel();
  AccessTokenModel get accessTokenModel => _accessTokenModel;

  CountryModel _countriesModel = CountryModel();
  CountryModel get countryModel => _countriesModel;

  VerficationCodeModel _verficationCodeModel = VerficationCodeModel();
  VerficationCodeModel get verificationModel => _verficationCodeModel;

  VerifyCodeModel _verifyCodeModel = VerifyCodeModel();
  VerifyCodeModel get verifyCodeModel => VerifyCodeModel();

  RegistrationModel _registrationModel = RegistrationModel();
  RegistrationModel get registrationModel => RegistrationModel();

  LoginModel _loginModel = LoginModel();
  LoginModel get loginModel => _loginModel;

  String accessToken = "";
  bool verified = false;
  Future getAccessToken() async {
    try {
      Uri url = Uri.parse("https://${api.baseUrl}/pral/Account/AccessToken");
      print(url);
      var response = await http.get(url);
      print(response.statusCode);
      if (response.statusCode == 202) {
        print(response.body);
        _accessTokenModel =
            AccessTokenModel.fromJson(json.decode(response.body));
        accessToken = _accessTokenModel.data!;
        api.accessToken = accessToken;
      }
    } catch (e) {
      throw e;
    }
  }

  Future getCountries() async {
    EasyLoading.show(status: "Please Wait");
    try {
      Uri url = Uri.parse("https://${api.baseUrl}/pral/Account/Countries");
      print(url);
      var response = await http.get(url, headers: {
        'Authorization': 'Bearer $accessToken',
      });
      print(response.statusCode);
      if (response.statusCode == 202) {
        print(response.body);

        String jsonData = '{"Countries": ${response.body}}';

        print(jsonData);
        _countriesModel = CountryModel.fromJson(json.decode(jsonData));
        // List<CountryModel?>? countries = countryModelFromJson();
        EasyLoading.dismiss();
        notifyListeners();
      }
    } catch (e) {
      EasyLoading.showError("Something went wrong");
      Get.off(LoginScreen());
      notifyListeners();
      throw e;
    }
  }

  Future requestVerficiationCode({required number, required type}) async {
    Map<String, String> queryParameters = {
      'Ostring': number,
      'type': type,
    };
    try {
      Uri url =
          Uri.parse("https://${api.baseUrl}/pral/Account/VerificationCode")
              .replace(queryParameters: queryParameters);
      print(url);
      var response = await http.post(url, headers: {
        'Authorization': 'Bearer $accessToken',
      });
      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 202) {
        print(response.body);
        _verficationCodeModel =
            VerficationCodeModel.fromJson(json.decode(response.body));
        notifyListeners();
      }
    } catch (e) {
      throw e;
    }
  }

  var message = "";
  Future VerifyCode({required code, required type}) async {
    Map<String, String> queryParameters = {
      'code': code,
      'type': type,
    };
    try {
      Uri url = Uri.parse("https://${api.baseUrl}/pral/Account/VerifyCode")
          .replace(queryParameters: queryParameters);
      print(url);
      EasyLoading.show(status: 'Verifying Code');
      var response = await http.post(url, headers: {
        'Authorization': 'Bearer $accessToken',
      });
      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 202) {
        EasyLoading.showSuccess('Verification Successful');
        print(response.body);
        _verifyCodeModel = VerifyCodeModel.fromJson(json.decode(response.body));
        verified = _verifyCodeModel.isSuccess!;
        print("Verified =$verified");
        // Get.showSnackbar(
        //   const GetSnackBar(
        //       snackPosition: SnackPosition.TOP,
        //       snackStyle: SnackStyle.FLOATING,
        //       animationDuration: Duration(milliseconds: 800),
        //       duration: Duration(seconds: 3),
        //       backgroundColor: Colors.green,
        //       message: "Verification Successfull"),
        // );
      }
      if (response.statusCode == 400) {
        print(response.body);
        _verifyCodeModel = VerifyCodeModel.fromJson(json.decode(response.body));
        verified = _verifyCodeModel.isSuccess!;
        message = _verifyCodeModel.message!;
        print("Verified =$verified");
        EasyLoading.showError(message);
        // Get.showSnackbar(
        //   GetSnackBar(
        //       snackPosition: SnackPosition.TOP,
        //       snackStyle: SnackStyle.FLOATING,
        //       animationDuration: Duration(milliseconds: 800),
        //       duration: Duration(seconds: 3),
        //       backgroundColor: Colors.red,
        //       message: message),
        // );
        notifyListeners();
      }
    } catch (e) {
      EasyLoading.showError("Something Went Wrong");
      notifyListeners();
      throw e;
    }
  }

  var registerMessage = '';
  bool registered = false;
  Future RegisterUser(
      {required firstName,
      required lastName,
      required address,
      required provinceId,
      email,
      required phone,
      required password,
      required confirmPassword}) async {
    final queryParameters = jsonEncode({
      'firstName': firstName,
      'lastName': lastName,
      'address': address,
      'isConsumer': true.toString(),
      'registerAndLogin': false.toString(),
      'provinceId': provinceId.toString(),
      'email': email ?? "",
      'phone': phone,
      'isEmailVerified': true.toString(),
      'isPhoneVerified': true.toString(),
      'password': password,
      'confirmPassword': confirmPassword
    });
    try {
      EasyLoading.show(status: "Please Wait");
      Uri url = Uri.https("${api.baseUrl}", "/pral/Account/Registration");
      print(url);
      var response = await http.post(url, body: queryParameters, headers: {
        'Authorization': 'Bearer $accessToken',
        'content-type': 'application/json',
      });
      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 202) {
        print(response.body);
        _registrationModel =
            RegistrationModel.fromJson(json.decode(response.body));
        registered = true;
        // registerMessage = _registrationModel.message!;
        EasyLoading.showSuccess("Registration Successful");
        // Get.showSnackbar(const GetSnackBar(
        //     snackStyle: SnackStyle.FLOATING,
        //     snackPosition: SnackPosition.TOP,
        //     animationDuration: Duration(milliseconds: 800),
        //     duration: Duration(seconds: 3),
        //     backgroundColor: Colors.green,
        //     message: "Registration Successful"));
        notifyListeners();
      } else if (response.statusCode == 400) {
        print("Response: ${response.body}");
        // _registrationModel =
        //     RegistrationModel.fromJson(json.decode(response.body));
        registered = false;
        // registerMessage = _registrationModel.message!;
        EasyLoading.showError("${response.body!}");
        // Get.showSnackbar(GetSnackBar(
        //     snackPosition: SnackPosition.TOP,
        //     snackStyle: SnackStyle.FLOATING,
        //     animationDuration: Duration(milliseconds: 800),
        //     duration: Duration(seconds: 3),
        //     backgroundColor: Colors.red,
        //     message: "${response.body!}"));
        notifyListeners();
      }
    } catch (e) {
      EasyLoading.showError("Something Went Wrong");
      notifyListeners();
      throw e;
    }
  }

  bool login = false;
  Login({required username, required password}) async {
    final queryParameters = jsonEncode({
      'username': username,
      'password': password,
    });
    try {
      EasyLoading.show(status: "Loging in");
      Uri url = Uri.https("${api.baseUrl}", "/pral/Account/login");
      print(url);
      var response = await http.post(url, body: queryParameters, headers: {
        'Authorization': 'Bearer $accessToken',
        'content-type': 'application/json',
      });
      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 202) {
        EasyLoading.showSuccess("Successfuly Logged In");
        print(response.body);
        _loginModel = LoginModel.fromJson(json.decode(response.body));
        login = true;
        api.token = _loginModel.data;
        // Get.showSnackbar(const GetSnackBar(
        //     snackPosition: SnackPosition.TOP,
        //     snackStyle: SnackStyle.FLOATING,
        //     animationDuration: Duration(milliseconds: 800),
        //     duration: Duration(seconds: 3),
        //     backgroundColor: Colors.green,
        //     message: "login Successful"));
        notifyListeners();
      } else if (response.statusCode == 401) {
        print("Response: ${response.body}");
        EasyLoading.showError("Invalid username or password");
        // Get.showSnackbar(const GetSnackBar(
        //     snackPosition: SnackPosition.TOP,
        //     snackStyle: SnackStyle.FLOATING,
        //     animationDuration: Duration(milliseconds: 800),
        //     duration: Duration(seconds: 3),
        //     backgroundColor: Colors.red,
        //     message: "Invalid username or password"));
        notifyListeners();
      }
    } catch (e) {
      EasyLoading.showError("Something went wrong");
      notifyListeners();
      throw e;
    }
  }
}
