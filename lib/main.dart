import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'constants/constants.dart';
import 'controller/beneficiaryController.dart';
import 'controller/registrationContt.dart';
import 'screens/home.dart';
import 'screens/login.dart';
import 'services/api_service.dart';
import 'services/base_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  HttpOverrides.global = MyHttpOverrides();
  runApp(const MyApp());
  configLoading();
}

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.wave
    ..loadingStyle = EasyLoadingStyle.dark
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.white
    ..backgroundColor = Colors.indigo[900]
    ..indicatorColor = Colors.white
    ..textColor = Colors.white
    ..maskColor = Colors.white.withOpacity(0.5)
    ..userInteractions = true
    ..dismissOnTap = false;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<RegistrationCont>(
            create: (context) => RegistrationCont()),
        ChangeNotifierProvider<BeneficiaryController>(
            create: (context) => BeneficiaryController()),
      ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Pay Asaan',
        theme: ThemeData(
          textTheme: GoogleFonts.poppinsTextTheme(textTheme).copyWith(
              bodyLarge: GoogleFonts.poppins(textStyle: textTheme.bodyLarge)),
          primarySwatch: Colors.indigo,
        ),
        home: SplashScreen(),
        builder: EasyLoading.init(),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var token;
  getToken() async {
    BaseApi api = new BaseApi();

    await Provider.of<RegistrationCont>(context, listen: false)
        .getAccessToken();
    print("Token recieved : accessToken= ${api.api.accessToken}");
    SharedPreferences preferences = await SharedPreferences.getInstance();
    token = preferences.getString("token");
    api.api.token = token;

    print(api.api.token);
  }

  @override
  void initState() {
    getToken();
    // TODO: implement initState
    Timer(const Duration(seconds: 3), () {
      if (token != null || token.toString().isEmpty) {
        Get.off(HomePage());
      } else {
        Get.off(LoginScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      height: Get.size.height,
      width: double.infinity,
      color: Colors.indigo[900],
      child: Center(
          child: Image(
        image: const AssetImage("assets/images/pral.png"),
        height: size.height * 0.2,
      )),
    ));
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
