import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../api/localauth.dart';
import '../constants/constants.dart';
import '../controller/registrationContt.dart';
import 'home.dart';
import 'register.dart';
import '../widgets/button.dart';
import '../widgets/commonWidgets.dart';
import '../widgets/customBorderButton.dart';
import '../widgets/passwordField.dart';
import '../widgets/textField.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var _isChecked = false;
  final _formKey = GlobalKey<FormState>();
  final _phoneCont = TextEditingController();
  final _passCont = TextEditingController();

  bool _isLoading = false;
  var phone = "";
  var maskFormatter = MaskTextInputFormatter(
      mask: '###-#######', filter: {"#": RegExp(r'[0-9]')});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      // ),
      body: Consumer<RegistrationCont>(builder: (context, provider, _) {
        return SingleChildScrollView(
            child: Container(
          width: size.width,
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: size.height * 0.05,
                ),
                Container(
                  child: Image(
                    image: AssetImage("assets/images/pral-p.png"),
                    height: size.height * 0.1,
                  ),
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),
                labelText(label: "Login"),
                mediumSizeText(label: "Welcome"),
                // CustomTextField(
                //   inputFormatters: [maskFormatter],
                //   controller: _phoneCont,
                //   hintText: "Phone Number",
                //   inputType: TextInputType.phone,
                //   isPassword: false,
                //   validator: (value) {
                //     if (value.toString().length < 12) {
                //       return "Enter Valid Phone Number";
                //     }
                //   },
                //   icon: Icons.phone_outlined,
                // ),
                Padding(
                  padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.01,
                      horizontal: size.height * 0.03),
                  child: IntlPhoneField(
                    controller: _phoneCont,
                    autovalidateMode: AutovalidateMode.disabled,
                    flagsButtonMargin: EdgeInsets.symmetric(horizontal: 10),
                    showDropdownIcon: false,
                    // inputFormatters: [maskFormatter],
                    decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: size.height * 0.025,
                            vertical: size.height * 0.025),
                        labelText: 'Phone Number',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              width: 2, color: Theme.of(context).primaryColor),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                              width: 2, color: Theme.of(context).primaryColor),
                        )),
                    initialCountryCode: 'PK',
                    onChanged: (phoneNumber) {
                      phone = phoneNumber.completeNumber;

                      print(phone);
                    },
                  ),
                ),
                PasswordField(
                  controller: _passCont,
                  hintText: "Password",
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.toString().isEmpty) {
                      return "Enter valid password";
                    }
                  },
                  icon: Icons.lock_outline,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.height * 0.04),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SizedBox(
                            width: 20,
                            child: Checkbox(
                                value: _isChecked,
                                onChanged: (value) {
                                  setState(() {
                                    _isChecked = value!;
                                  });
                                }),
                          ),
                          SizedBox(
                            width: size.height * 0.01,
                          ),
                          Text(
                            "Remember password",
                            style: TextStyle(
                                color: Colors.black38,
                                fontSize: size.height * 0.014),
                          )
                        ],
                      ),
                      TextButton(
                          onPressed: () {
                            // Get.to(ForgetPasswordScreen());
                          },
                          child: Text(
                            "Forget Password",
                            style: TextStyle(
                                color: Theme.of(context).primaryColor,
                                fontSize: size.height * 0.016),
                          ))
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: size.height * 0.04),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              // var phone = _phoneCont.text;
                              var first = phone.substring(0, 6);
                              print(first);
                              var second = phone.substring(6, 13);
                              print(second);

                              var username = first + "-" + second;
                              print(username);
                              var password = _passCont.text;
                              setState(() {
                                _isLoading = true;
                              });
                              await provider.Login(
                                  username: username, password: password);

                              setState(() {
                                _isLoading = false;
                              });
                              if (_isChecked && provider.login) {
                                print("Token : ${provider.loginModel.data}");
                                SharedPreferences preferences =
                                    await SharedPreferences.getInstance();
                                preferences.setString(
                                    "token", provider.loginModel.data!);
                              }

                              if (provider.login) {
                                Get.off(HomePage());
                                provider.login = false;
                              }
                            }
                          },
                          textColor: Colors.white,
                          buttonColor: Colors.indigo[800],
                          label: "Login",
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                          child: CustomBorderButton(
                        onPressed: () {
                          Get.to(RegisterScreen());
                        },
                        label: "Register",
                        textColor: Colors.indigo[800],
                        buttonColor: Colors.white,
                      ))
                    ],
                  ),
                ),
                SizedBox(
                  height: size.height * 0.02,
                ),
                Center(
                  child: Column(
                    children: [
                      const Text(
                        "By Signing in you are agreeing our",
                        style: TextStyle(color: Colors.black54),
                      ),
                      SizedBox(
                        height: size.height * 0.01,
                      ),
                      Text(
                        "Terms and privacy policy",
                        style: TextStyle(color: Colors.indigo[900]),
                      ),
                      SizedBox(
                        height: size.height * 0.02,
                      ),
                      Text(
                        "Login with touch id",
                        style: TextStyle(fontSize: size.height * 0.016),
                      ),
                      SizedBox(
                        height: size.height * 0.02,
                      ),
                      GestureDetector(
                        onTap: () async {
                          final isAuthenticated =
                              await LocalAuthApi.authenticate();

                          if (isAuthenticated) {
                            Get.to(HomePage());
                            print("Authenticated");
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.indigo[900],
                          ),
                          child: Image(
                            image: AssetImage("assets/images/finger.png"),
                            color: Colors.white,
                            height: size.height * 0.05,
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ));
      }),
    );
  }
}
