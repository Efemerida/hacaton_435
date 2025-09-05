import 'package:flutter/material.dart';
import 'package:history_application/resources/strings.dart';

class InfoStoryPage1 extends StatelessWidget {
  const InfoStoryPage1({super.key, this.code = 1});

  final int code;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
              image: DecorationImage(
            image: code == 1
                ? AssetImage('assets/images/mock_history_b/his_b_1_1.png')
                : code==2?AssetImage('assets/images/mock_history_b/his_b_2_1.jpg'):
            code==3?AssetImage('assets/images/mock_history_b/his_b_3_1.jpg'):
            AssetImage('assets/images/mock_history_b/his_b_4_1.jpg'),
            fit: BoxFit.cover, // заполняет весь экран
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.5), // затемнение только фона
              BlendMode.darken,
            ),
          )),
          child: Padding(
            padding: EdgeInsets.only(top: 420.0, left: 10, right: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  code == 1
                      ? AppStrings.infoStoryPage1_1_1
                      : code == 2
                          ? AppStrings.infoStoryPage1_1_2
                          : code == 3
                              ? AppStrings.infoStoryPage1_1_3
                              : AppStrings.infoStoryPage1_1_4,
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Gilroy'),
                ),
                SizedBox(height: 20),
                Text(
                  code == 1
                      ? AppStrings.infoStoryPage1_2_1
                      : code == 2
                          ? AppStrings.infoStoryPage1_2_2
                          : code == 3
                              ? AppStrings.infoStoryPage1_2_3
                              : AppStrings.infoStoryPage1_2_4,
                  style: TextStyle(
                      fontSize: 16, color: Colors.white, fontFamily: 'Gilroy'),
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
