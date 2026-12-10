import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';

import '../screens/newsfeed_screen.dart';

import '../screens/notification_screen.dart';

import '../screens/profile_screen.dart';

import '../widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override

  State<HomeScreen> createState() => _HomeScreenState();

}

class _HomeScreenState extends State<HomeScreen> {

  int _selectedIndex = 0;

  final PageController _pageController = PageController();

  void _onTappedBar(int index) {

    FocusScope.of(context).unfocus();

    _pageController.jumpToPage(index);

  }

  @override

  void dispose() {

    _pageController.dispose();

    super.dispose();

  }

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        shadowColor: FB_TEXT_COLOR_WHITE,

        elevation: 2,

        title: CustomFont(

          text: 'Tambayan',

          fontSize: ScreenUtil().setSp(25),

          color: const Color.fromARGB(255, 3, 236, 225),

          fontFamily: 'Klavika',

        ),

      ),

      body: PageView(

        controller: _pageController,

        onPageChanged: (page) {

          setState(() {

            _selectedIndex = page;

          });

        },

        children: const [

          NewsFeedScreen(),

          NotificationScreen(),

          ProfileScreen(),

        ],

      ),

      bottomNavigationBar: BottomNavigationBar(

        type: BottomNavigationBarType.fixed,

        currentIndex: _selectedIndex,

        onTap: _onTappedBar,

        showSelectedLabels: true,

        showUnselectedLabels: true,

        selectedItemColor:

            const Color.fromARGB(255, 12, 215, 241),

        unselectedItemColor: Colors.grey,

        items: const [

          BottomNavigationBarItem(

            icon: Icon(Icons.home_outlined),

            activeIcon: Icon(Icons.home),

            label: 'Home',

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.notifications_outlined),

            activeIcon: Icon(Icons.notifications),

            label: 'Notifications',

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.person_outline),

            activeIcon: Icon(Icons.person),

            label: 'Profile',

          ),

        ],

      ),

    );

  }

}
 