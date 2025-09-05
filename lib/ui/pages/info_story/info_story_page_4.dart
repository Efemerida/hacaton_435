import 'package:flutter/material.dart';
import 'package:history_application/resources/strings.dart';

class InfoStoryPage4 extends StatelessWidget {

  const InfoStoryPage4({super.key, this.code = 1});

  final int code;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
            image: DecorationImage(
              image:code == 1
                  ? AssetImage('assets/images/mock_history_b/his_b_1_4.png')
                  : code==2?AssetImage('assets/images/mock_history_b/his_b_2_4.jpg'):
              code==3?AssetImage('assets/images/mock_history_b/his_b_3_4.jpg'):
              AssetImage('assets/images/mock_history_b/his_b_4_4.jpg'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.5), // затемнение только фона
                BlendMode.darken,
              ),
            )),
        child: Padding(
          padding: EdgeInsets.only(left: 30.0, top: 350, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    code==1?AppStrings.infoStoryPage4_1_1:
                    code==2?AppStrings.infoStoryPage4_1_2:
                    code==3?AppStrings.infoStoryPage4_1_3:AppStrings.infoStoryPage4_1_4,                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Gilroy'
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    code==1?AppStrings.infoStoryPage4_2_1:
                    code==2?AppStrings.infoStoryPage4_2_2:
                    code==3?AppStrings.infoStoryPage4_2_3:AppStrings.infoStoryPage4_2_4,                     style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontFamily: 'Gilroy',
                  ),
                  ),
                  SizedBox(height: 70)
                ],

              ),
            ),
        ),
    );
  }
}
