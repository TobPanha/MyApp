import 'package:flutter/material.dart';
import 'package:myapp/UI/Home/Home_page.dart';
import 'package:myapp/UI/Profile/profile_page.dart';
import 'package:myapp/UI/Search/search_page.dart';
import 'package:myapp/UI/Snake/snack.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class BottomMenu extends StatelessWidget {
  BottomMenu({super.key});

  @override
  Widget build(BuildContext context) {
    PersistentTabController _controller = PersistentTabController(
      initialIndex: 0,
    );
    return PersistentTabView(
      context,
      controller: _controller,
      screens: [Homepage(), SearchPage(), Snack(), ProfilePage()],
      items: [
        PersistentBottomNavBarItem(
          icon: Icon(Icons.home),
          title: "Home",
          activeColorPrimary: Colors.lightBlue,
          inactiveColorPrimary: Colors.white,
        ),
        PersistentBottomNavBarItem(
          icon: Icon(Icons.search),
          title: "Search",
          activeColorPrimary: Colors.lightBlue,
          inactiveColorPrimary: Colors.white,
        ),
        PersistentBottomNavBarItem(
          icon: Icon(Icons.fastfood_outlined),
          title: "Snack",
          activeColorPrimary: Colors.lightBlue,
          inactiveColorPrimary: Colors.white,
        ),
        PersistentBottomNavBarItem(
          icon: Icon(Icons.person_2_outlined),
          title: "Profile",
          activeColorPrimary: Colors.lightBlue,
          inactiveColorPrimary: Colors.white,
        ),
      ],
      navBarStyle: NavBarStyle.style3, 
      decoration: NavBarDecoration(
        colorBehindNavBar: Colors.white,
      ),
      backgroundColor: Color(0xFF121212),
      confineToSafeArea: true,
      resizeToAvoidBottomInset: true,
      handleAndroidBackButtonPress: true,
    );
  }
}
