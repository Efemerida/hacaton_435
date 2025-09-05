import 'package:flutter/material.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/usecase/user_use_case.dart';
import 'package:history_application/ui/provider/bottom_nav_bar_provider.dart';
import 'package:history_application/ui/provider/home_page_provider.dart';

import 'package:history_application/ui/widgets/bottom_nav_bar.dart';
import 'package:history_application/ui/widgets/skeleton_nav_bar.dart';
import 'package:provider/provider.dart';

import 'excursions_page.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;
  static String? token;
  static bool isStart = false;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


  @override
  void initState() {
    super.initState();

    serviceLocator<UserUseCase>().loginUser();

  }



  @override
  Widget build(BuildContext context) {
    bool showBottomNavBar = Provider.of<BottomNavBarProvider>(context, listen: false).show;
    double topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: topPadding),
        child: ExcursionsPage(),
      ),
        bottomNavigationBar: showBottomNavBar
            ? Builder(
          builder: (context){
            bool bar = Provider.of<HomePageProvider>(context, listen: true).show;
            return bar?BottomNavBar(selectedIndex: 0,
                onItemTapped: (int i){}):const SkeletonNavBar();
          },
        )
            : null);
  }
}
