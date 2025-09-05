import 'package:flutter/material.dart';
import 'package:history_application/resources/strings.dart';

class InfoStoryPage2 extends StatelessWidget {
  const InfoStoryPage2({super.key, this.code = 1});

  final int code;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height: MediaQuery
            .of(context)
            .size
            .height,
        decoration: BoxDecoration(
            image: DecorationImage(
              image: code == 1
                  ? AssetImage('assets/images/mock_history_b/his_b_1_2.jpg')
                  : code==2?AssetImage('assets/images/mock_history_b/his_b_2_2.jpg'):
              code==3?AssetImage('assets/images/mock_history_b/his_b_3_2.jpg'):
              AssetImage('assets/images/mock_history_b/his_b_4_2.jpg'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.5), // затемнение только фона
                BlendMode.darken,
              ),
            )),
        child: Padding(
          padding: EdgeInsets.only(top: 100.0, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                code == 1 ? AppStrings.infoStoryPage2_1_1 :
                code == 2 ? AppStrings.infoStoryPage2_1_2 :
                code == 3 ? AppStrings.infoStoryPage2_1_3 : AppStrings
                    .infoStoryPage2_1_4, style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Gilroy'
              ),
              ),
              SizedBox(height: 20),
              Text(
                code == 1 ? AppStrings.infoStoryPage2_2_1 :
                code == 2 ? AppStrings.infoStoryPage2_2_2 :
                code == 3 ? AppStrings.infoStoryPage2_2_3 : AppStrings
                    .infoStoryPage2_2_4,
                style: TextStyle(
                    fontSize: 16, color: Colors.white, fontFamily: 'Gilroy'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
