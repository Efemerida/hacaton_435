import 'package:flutter/material.dart';
import 'package:history_application/domain/entities/excursion.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/pages/excursions_page.dart';
import 'package:history_application/ui/pages/profile_page.dart';
import 'package:history_application/ui/widgets/bottom_nav_bar.dart';
import 'package:history_application/ui/widgets/date_picker_field.dart';
import 'package:history_application/ui/widgets/dropdown_field.dart';
import 'package:history_application/ui/widgets/custom_button.dart';

class RegistrationExPage extends StatelessWidget {
  const RegistrationExPage({super.key, required this.excursion});

  final Excursion excursion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child:Text("Мероприятие: ${excursion.title}", style: Styles.headlineSec617, textAlign: TextAlign.center,)),
              SizedBox(height: 20,),
              Container(
                height: 340,
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20,),
                    DatePickerField(),
                    SizedBox(height: 20,),
                    DropdownField(items: ['12:00', '20:00', '12:20' , '19:40', '9:50'], hintText: 'Выберите время*',),
                    SizedBox(height: 20,),
                    DropdownField(items: ['1', '2', '3' , '4', '5'], hintText: 'Выберите количество учасников*',),
                    SizedBox(height: 20,),
                    Text('Нажимая кнопку, вы даете согласие на обработку ваших персональных данных.', style: Styles.bodytext413s,),
                    SizedBox(height: 20,),
                    Text('Политика конфиденциальности', style: Styles.bodytext413sU,),
                    SizedBox(height: 20,),

                  ],
                ),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: AppColor.mainColorLight0_3
                ),
              ),
              SizedBox(height: 40,),

              CustomButton(
                text: "Зарегестрироваться",
                color: Colors.blue.shade200,
                onPressed: () {
                },
              ),
            ],
          )
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 0,
        onItemTapped: (index) {
          if(index==1){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProfilePage()));
          }
        },
      ),
    );
  }
}
