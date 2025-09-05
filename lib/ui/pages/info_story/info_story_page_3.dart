import 'package:flutter/material.dart';
import 'package:history_application/resources/strings.dart';

class InfoStoryPage3 extends StatelessWidget {
  const InfoStoryPage3({super.key, this.code = 1});

  final int code;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
            image: DecorationImage(
          image: code == 1
              ? AssetImage('assets/images/mock_history_b/his_b_1_3.png')
              : code==2?AssetImage('assets/images/mock_history_b/his_b_2_3.jpg'):
          code==3?AssetImage('assets/images/mock_history_b/his_b_3_3.png'):
          AssetImage('assets/images/mock_history_b/his_b_4_3.jpg'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.5), // затемнение только фона
            BlendMode.darken,
          ),
        )),
        child: Padding(
          padding: EdgeInsets.only(left: 20.0, top: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 300),
              Text(
                code == 1
                    ? AppStrings.infoStoryPage3_1_1
                    : code == 2
                        ? AppStrings.infoStoryPage3_1_2
                        : code == 3
                            ? AppStrings.infoStoryPage3_1_3
                            : AppStrings.infoStoryPage3_1_4,
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Gilroy',
                ),
              ),
              SizedBox(height: 20),
              Text(
                code == 1
                    ? AppStrings.infoStoryPage3_2_1
                    : code == 2
                        ? AppStrings.infoStoryPage3_2_2
                        : code == 3
                            ? AppStrings.infoStoryPage3_2_3
                            : AppStrings.infoStoryPage3_2_4,
                style: TextStyle(
                    fontSize: 16, fontFamily: 'Gilroy', color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
