import 'dart:async';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_awesome_alert_box/flutter_awesome_alert_box.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:ionicons/ionicons.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../constants/constants.dart';
import '../controller/registrationContt.dart';
import '../model/countriesMode.dart';
import 'login.dart';
import '../services/api_service.dart';
import '../widgets/button.dart';
import '../widgets/customDropDown.dart';
import '../widgets/passwordField.dart';
import '../widgets/phoneField.dart';
import '../widgets/textField.dart';
import 'package:provider/provider.dart';

import '../widgets/commonWidgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  var _selectedValue;
  var countryCode;
  var getCode = false;
  var verifyCode = false;
  var showVerificationField = false;
  bool isLoading = false;
  String? number;

  final firstNameCont = TextEditingController();
  final lastNameCont = TextEditingController();
  final addressCont = TextEditingController();
  final phoneCOnt = TextEditingController();
  final codeCont = TextEditingController();
  final passCont = TextEditingController();
  final confirmPassCont = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Countries? _country;

  var maskFormatter = MaskTextInputFormatter(
      mask: '###-#######', filter: {"#": RegExp(r'[0-9]')});

  var codeFormatter = MaskTextInputFormatter(
      mask: '####-####-####-####', filter: {"#": RegExp(r'[0-9]')});
  bool validateStructure(String value) {
    String pattern =
        r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{10,}$';
    RegExp regExp = new RegExp(pattern);
    return regExp.hasMatch(value);
  }

  @override
  void didChangeDependencies() {
    getAccessToken();
  }

  getAccessToken() async {
    setState(() {
      isLoading = true;
    });
    await Provider.of<RegistrationCont>(context, listen: false)
        .getAccessToken();
    await Provider.of<RegistrationCont>(context, listen: false).getCountries();

    setState(() {
      isLoading = false;
    });
    print("api token::  ${Api().accessToken}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? const Center(
              // child: CircularProgressIndicator(),
              )
          : Consumer<RegistrationCont>(builder: (context, provider, _) {
              return SingleChildScrollView(
                child: Container(
                  width: double.infinity,
                  child: Form(
                    key: _formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: size.height * 0.05,
                          ),
                          Image(
                            image: const AssetImage("assets/images/pral-p.png"),
                            height: size.height * 0.1,
                          ),
                          SizedBox(
                            height: size.height * 0.02,
                          ),
                          labelText(label: "Register"),
                          mediumSizeText(label: "Welcome"),
                          CustomTextField(
                              icon: Icons.person_outlined,
                              controller: firstNameCont,
                              hintText: "First Name",
                              inputFormatters: [],
                              isPassword: false,
                              validator: (value) {
                                if (value.toString().isEmpty || value == null) {
                                  return "Enter First Name";
                                }
                              }),
                          CustomTextField(
                              icon: Icons.person_outlined,
                              controller: lastNameCont,
                              hintText: "Last Name",
                              inputFormatters: [],
                              isPassword: false,
                              validator: (value) {
                                if (value.toString().isEmpty || value == null) {
                                  return "Enter Last Name";
                                }
                              }),
                          CustomTextField(
                              maxLines: 3,
                              controller: addressCont,
                              hintText: "Address",
                              inputFormatters: [],
                              isPassword: false,
                              validator: (value) {
                                if (value.toString().isEmpty || value == null) {
                                  return "Enter Address";
                                }
                              }),

                          Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: size.height * 0.02,
                                horizontal: size.height * 0.03),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButtonFormField2<Countries>(
                                autofocus: true,

                                decoration: InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: size.height * 0.025,
                                        vertical: size.height * 0.025),
                                    hintText: "Select Country",
                                    labelText: "Country",
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                          width: 2,
                                          color:
                                              Theme.of(context).primaryColor),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: BorderSide(
                                          width: 2,
                                          color:
                                              Theme.of(context).primaryColor),
                                    )),
                                isExpanded: true,
                                // buttonPadding: EdgeInsets.symmetric(
                                //     horizontal: size.height * 0.01, vertical: size.height * 0.01),
                                value: _country,
                                validator: (val) {
                                  if (val == null || val.toString().isEmpty) {
                                    return "Select Country";
                                  }
                                },
                                hint: const Text("Select Country"),
                                iconStyleData: const IconStyleData(
                                  icon: Icon(Icons.keyboard_arrow_down_rounded),
                                ),
                                items: provider.countryModel.countries!
                                    .map((item) => DropdownMenuItem<Countries>(
                                        value: item,
                                        child: Text(item.name.toString())))
                                    .toList(),
                                onChanged: _selectedValue == null ||
                                        _selectedValue.toString().isEmpty
                                    ? (value) {
                                        var code;
                                        setState(() {
                                          print(value!.name);
                                          countryCode = value.countryCode;
                                          _selectedValue = value.id.toString();
                                        });
                                        print(
                                            "selected Value" + _selectedValue);
                                        print("Code" + countryCode);
                                      }
                                    : null,
                              ),
                            ),
                          ),
                          // CustomDropDownField(
                          //   country: ['pakistan', 'india'],
                          //   hintText: "Select Country",
                          //   selectedValue: selectedValue,
                          // ),
                          _selectedValue != null
                              ? Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: size.height * 0.03,
                                      vertical: size.height * 0.01),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: PhoneField(
                                            getCode: !getCode,
                                            inputFormatters: [maskFormatter],
                                            inputType: TextInputType.phone,
                                            controller: phoneCOnt,
                                            prefix: countryCode,
                                            hintText: "phone number",
                                            isPassword: false,
                                            validator: (val) {
                                              if (val.toString().length < 10) {
                                                return "";
                                              }
                                            }),
                                      ),
                                      !getCode
                                          ? GestureDetector(
                                              onTap: () {
                                                if (phoneCOnt.text.length !=
                                                    11) {
                                                  Get.showSnackbar(
                                                      const GetSnackBar(
                                                    duration:
                                                        Duration(seconds: 4),
                                                    message:
                                                        "Enter valid Phone number",
                                                    backgroundColor:
                                                        Colors.redAccent,
                                                  ));
                                                } else {
                                                  number =
                                                      "$countryCode${phoneCOnt.text}";
                                                  print(number);
                                                  setState(() {
                                                    isLoading = true;
                                                    provider
                                                        .requestVerficiationCode(
                                                            number: number
                                                                .toString(),
                                                            type: "sms");
                                                    isLoading = false;

                                                    getCode = true;
                                                    showVerificationField =
                                                        true;
                                                  });
                                                }
                                                // if (_formKey.currentState!.validate()) {
                                                //   setState(() {
                                                //     getCode = true;
                                                //     showVerificationField = true;
                                                //   });
                                                // }
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical:
                                                        size.height * 0.025,
                                                    horizontal:
                                                        size.width * 0.02),
                                                decoration: BoxDecoration(
                                                    color: Colors.indigo[900],
                                                    borderRadius:
                                                        const BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(
                                                                    10),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    10))),
                                                child: Text(
                                                  "Get Code",
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize:
                                                          size.height * 0.02),
                                                ),
                                              ),
                                            )
                                          : const SizedBox(),
                                    ],
                                  ),
                                )
                              : const SizedBox(),
                          showVerificationField
                              ? Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: size.height * 0.01,
                                            horizontal: size.height * 0.03),
                                        child: TextFormField(
                                          inputFormatters: [codeFormatter],
                                          maxLines: 1,
                                          textInputAction: TextInputAction.go,
                                          autovalidateMode: AutovalidateMode
                                              .onUserInteraction,
                                          onFieldSubmitted: ((value) async {
                                            var code = codeCont.text;
                                            if (code.isNotEmpty) {
                                              // setState(() {
                                              //   isLoading = true;
                                              // });

                                              await provider.VerifyCode(
                                                  code: code, type: "sms");

                                              setState(() {
                                                verifyCode = provider.verified;
                                                showVerificationField =
                                                    !provider.verified;
                                                isLoading = false;
                                              });
                                            } else {
                                              Get.showSnackbar(
                                                const GetSnackBar(
                                                    animationDuration: Duration(
                                                        milliseconds: 800),
                                                    duration:
                                                        Duration(seconds: 4),
                                                    backgroundColor: Colors.red,
                                                    message:
                                                        "Enter Verification Code"),
                                              );
                                            }
                                          }),
                                          controller: codeCont,
                                          obscureText: false,
                                          //keyboardType: widget.inputType,
                                          decoration: InputDecoration(
                                              prefixIcon: const Icon(
                                                  Icons.verified_user_outlined),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal:
                                                          size.height * 0.025,
                                                      vertical:
                                                          size.height * 0.025),
                                              hintText: "Verification code",
                                              labelText: "Verify Code",
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                    width: 2,
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                borderSide: BorderSide(
                                                    width: 2,
                                                    color: Theme.of(context)
                                                        .primaryColor),
                                              )),
                                        ),
                                      ),
                                    ),
                                    // !verifyCode
                                    //     ? GestureDetector(
                                    //         onTap: () {
                                    //           if (codeCont.text.isNotEmpty) {
                                    //             setState(() {
                                    //               verifyCode = true;
                                    //             });
                                    //           }
                                    //         },
                                    //         child: Container(
                                    //           padding: EdgeInsets.symmetric(
                                    //               vertical: size.height * 0.025,
                                    //               horizontal: size.width * 0.02),
                                    //           decoration: BoxDecoration(
                                    //               color: Colors.indigo[900],
                                    //               borderRadius: const BorderRadius.only(
                                    //                   topRight: Radius.circular(10),
                                    //                   bottomRight: Radius.circular(10))),
                                    //           child: Text(
                                    //             "Verify Code",
                                    //             style: TextStyle(
                                    //                 color: Colors.white,
                                    //                 fontSize: size.height * 0.02),
                                    //           ),
                                    //         ),
                                    //       )
                                    //     : const SizedBox(),
                                  ],
                                )
                              : const SizedBox(),

                          // getCode
                          //     ? CustomTextField(
                          //         controller: codeCont,
                          //         icon: Icons.verified_user_outlined,
                          //         hintText: "Verify Code",
                          //         isPassword: false,
                          //         validator: (val) {
                          //           if (val == null || val.toString().isEmpty) {
                          //             return "Enter verification Code";
                          //           }
                          //         })
                          //     : const SizedBox(),
                          verifyCode
                              ? PasswordField(
                                  icon: Icons.lock,
                                  controller: passCont,
                                  hintText: "Enter Password",
                                  isPassword: true,
                                  validator: (val) {
                                    if (!validateStructure(passCont.text)) {
                                      Get.showSnackbar(
                                        const GetSnackBar(
                                            animationDuration:
                                                Duration(milliseconds: 800),
                                            duration: Duration(seconds: 4),
                                            backgroundColor: Colors.red,
                                            message:
                                                "Password should contain  minimum 1 Uppercase, 1 lowercase, 1 alphanumeric key, 1 numeric key and atleast 10 digits long"),
                                      );
                                      // show dialog/snackbar to get user attention.
                                      return "";
                                    }
                                  })
                              : const SizedBox(),

                          verifyCode
                              ? PasswordField(
                                  icon: Icons.lock,
                                  controller: confirmPassCont,
                                  hintText: "Confirm Password",
                                  isPassword: true,
                                  validator: (val) {
                                    if (val.toString() != passCont.text) {
                                      Get.showSnackbar(
                                        const GetSnackBar(
                                            animationDuration:
                                                Duration(milliseconds: 800),
                                            duration: Duration(seconds: 4),
                                            backgroundColor: Colors.red,
                                            message: "Password did not match!"),
                                      );
                                      return "";
                                    }
                                  })
                              : const SizedBox(),

                          verifyCode
                              ? CustomButton(
                                  onPressed: () async {
                                    if (_formKey.currentState!.validate()) {
                                      var fname = firstNameCont.text;
                                      var lName = lastNameCont.text;
                                      var address = addressCont.text;
                                      var phone = number;
                                      var password = passCont.text;
                                      var confirmPassword =
                                          confirmPassCont.text;

                                      // setState(() {
                                      //   isLoading = true;
                                      // });
                                      await provider.RegisterUser(
                                          firstName: fname,
                                          lastName: lName,
                                          address: address,
                                          provinceId: _selectedValue,
                                          phone: phone,
                                          password: password,
                                          confirmPassword: confirmPassword);
                                      // setState(() {
                                      //   isLoading = false;
                                      // });

                                      if (provider.registered) {
                                        Get.off(LoginScreen());
                                      } else {
                                        print("hello");
                                        setState(() {
                                          getCode = false;
                                          verifyCode = false;
                                          codeCont.text = "";
                                          passCont.text = "";
                                          confirmPassCont.text = "";
                                        });
                                      }
                                    }
                                  },
                                  label: "Confirm",
                                  textColor: Colors.white,
                                  buttonColor: Colors.indigo[900],
                                )
                              : const SizedBox(),
                        ]),
                  ),
                ),
              );
            }),
    );
  }
}
