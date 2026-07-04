import 'package:bottom_bar/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:get/get.dart';
import 'package:ionicons/ionicons.dart';
import '../constants/constants.dart';
import 'home/dashboard.dart';
import 'login.dart';
import 'payment/beneficiary.dart';
import '../widgets/commonWidgets.dart';
import '../widgets/customAppbar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shrink_sidemenu/shrink_sidemenu.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<SideMenuState> _sideMenuKey = GlobalKey<SideMenuState>();
  final GlobalKey<SideMenuState> _endSideMenuKey = GlobalKey<SideMenuState>();
  final _advancedDrawerController = AdvancedDrawerController();

  toggleMenu([bool end = false]) {
    if (end) {
      final _state = _endSideMenuKey.currentState!;
      if (_state.isOpened) {
        _state.closeSideMenu();
      } else {
        _state.openSideMenu();
      }
    } else {
      final _state = _sideMenuKey.currentState!;
      if (_state.isOpened) {
        _state.closeSideMenu();
      } else {
        _state.openSideMenu();
      }
    }
  }

  Future<bool> _onBackPress() async {
    bool goBack = false;
    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          elevation: 10,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          actionsAlignment: MainAxisAlignment.center,
          content: SizedBox(
            height: size.height * 0.09,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image(
                  image: AssetImage("assets/images/pral-p.png"),
                  height: size.height * 0.05,
                ),
                const Text(
                  'Do you want to exit?',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          actions: [
            MaterialButton(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50)),
              textColor: Colors.white,
              color: Colors.indigo[900],
              onPressed: () {
                goBack = false;
                Navigator.pop(context);
              },
              child: const Text('No'),
            ),
            MaterialButton(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50)),
              textColor: Colors.white,
              color: Colors.indigo[900],
              onPressed: () {
                goBack = true;
                SystemNavigator.pop();
              },
              child: const Text('Yes'),
            ),
          ],
        );
      },
    );
    return goBack;
  }

  int _currentPage = 0;
  final _pageController = PageController();
  bool isOpened = false;
  @override
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPress,
      child: AdvancedDrawer(
        backdropColor: Colors.indigo[900],
        controller: _advancedDrawerController,
        animationCurve: Curves.easeInCubic,
        animationDuration: const Duration(milliseconds: 200),
        animateChildDecoration: true,
        rtlOpening: false,
        // openScale: 1.0,
        disabledGestures: true,
        childDecoration: const BoxDecoration(
          // NOTICE: Uncomment if you want to add shadow behind the page.
          // Keep in mind that it may cause animation jerks.
          // boxShadow: <BoxShadow>[
          //   BoxShadow(
          //     color: Colors.black12,
          //     blurRadius: 0.0,
          //   ),
          // ],
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        drawer: buildMenu(),
        child: IgnorePointer(
          ignoring: isOpened,
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: CustomAppbar(
                leading: IconButton(
                  icon: const Icon(Ionicons.ellipsis_vertical),
                  onPressed: () {
                    _advancedDrawerController.showDrawer();
                  },
                ),
                title: IconButton(
                  icon: const Icon(Ionicons.search),
                  onPressed: () {},
                ),
                trailing: roundDP(image: "assets/images/portrait.jfif")),
            body: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: _pageController,
              children: [
                const DashBoard(),
                Container(color: Colors.red),
                Container(color: Colors.greenAccent),
                Container(color: Colors.orange),
              ],
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
            ),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(20),
                    topLeft: Radius.circular(20)),
                color: Colors.indigo[900],
              ),
              height: size.height * 0.1,
              padding: const EdgeInsets.all(10),
              child: BottomBar(
                border: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                backgroundColor: Colors.indigo[900],
                showActiveBackgroundColor: true,
                selectedIndex: _currentPage,
                onTap: (int index) {
                  _pageController.jumpToPage(index);
                  setState(() => _currentPage = index);
                },
                items: const <BottomBarItem>[
                  BottomBarItem(
                      icon: Icon(Icons.dashboard_outlined),
                      title: Text('Home'),
                      activeColor: Colors.white,
                      inactiveColor: Colors.white),
                  BottomBarItem(
                      icon: Icon(Ionicons.pie_chart),
                      title: Text('Favorites'),
                      activeColor: Colors.white,
                      inactiveColor: Colors.white),
                  BottomBarItem(
                      icon: Icon(Icons.person),
                      title: Text('Account'),
                      activeColor: Colors.white,
                      inactiveColor: Colors.white),
                  BottomBarItem(
                      icon: Icon(Icons.settings),
                      title: Text('Settings'),
                      activeColor: Colors.white,
                      inactiveColor: Colors.white),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildMenu() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 50.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image(
                  image: const AssetImage("assets/images/pral.png"),
                  height: size.height * 0.1,
                ),
                const SizedBox(height: 16.0),
                Text(
                  "Hello, Asfand",
                  style: TextStyle(
                      color: Colors.white, fontSize: size.height * 0.03),
                ),
                const SizedBox(height: 20.0),
              ],
            ),
          ),
          ListTile(
            onTap: () {
              Get.to(const HomePage());
              _advancedDrawerController.hideDrawer();
            },
            leading: const Icon(Icons.dashboard_outlined,
                size: 20.0, color: Colors.white),
            title: const Text("Home"),
            textColor: Colors.white,
            dense: true,
          ),
          ListTile(
            onTap: () {
              Get.to(const BeneficiaryScreen());
              _advancedDrawerController.hideDrawer();
            },
            leading: const Icon(Icons.monetization_on,
                size: 20.0, color: Colors.white),
            title: const Text("Payment"),
            textColor: Colors.white,
            dense: true,

            // padding: EdgeInsets.zero,
          ),
          ListTile(
            onTap: () {},
            leading: const Icon(Icons.verified_user,
                size: 20.0, color: Colors.white),
            title: const Text("Profile"),
            textColor: Colors.white,
            dense: true,

            // padding: EdgeInsets.zero,
          ),
          ListTile(
            onTap: () {},
            leading:
                const Icon(Icons.settings, size: 20.0, color: Colors.white),
            title: const Text("Settings"),
            textColor: Colors.white,
            dense: true,

            // padding: EdgeInsets.zero,
          ),
          ListTile(
            onTap: () async {
              SharedPreferences preferences =
                  await SharedPreferences.getInstance();
              preferences.clear();
              Get.offAll(const LoginScreen());
            },
            leading: const Icon(Ionicons.log_out_outline,
                size: 20.0, color: Colors.white),
            title: const Text("Logout"),
            textColor: Colors.white,
            dense: true,

            // padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}
