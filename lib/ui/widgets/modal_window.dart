import 'package:flutter/material.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/widgets/custom_button.dart';

class CustomModal {
  static void showModal(
      {required BuildContext context,
      required String title,
      required String content,
      required VoidCallback onPressed,
      required String buttonText,
      required Color color}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: Container(
            padding: const EdgeInsets.all(0),
            width: MediaQuery.of(context).size.width * 0.9,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    title,
                    style: Styles.headline624,
                  ),
                ),
                const SizedBox(height: 4.0),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    content,
                    style: Styles.bodytext420
                  ),
                ),
                const SizedBox(height: 16.0),
                CustomButton(
                    text: buttonText, color: color, onPressed: onPressed)
              ],
            ),
          ),
        );
      },
    );
  }
}
// CustomModal.showModal(
//     context: context,
//     title: "Упс, ошибка...",
//     content:
//         "Код не активирован, и вы не можете перейти к экскурсии",
//     onPressed: () {
//       Navigator.of(context).pop();
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) =>
//               QrCodeScannerPage(excursion: excursion),
//         ),
//       );
//
//     },
//     buttonText: "Заново",
//     color: AppColor.mainColor);
