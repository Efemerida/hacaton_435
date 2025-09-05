import 'package:flutter/material.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/widgets/custom_button.dart';

class CodeDialogWidget extends StatelessWidget{
  const CodeDialogWidget({
    super.key,
    required this.headerText,
    required this.bodyText,
    required this.buttonText,
    required this.onPressed,
    this.subBodyText,
    this.high = 140,
  });

  final String headerText;
  final String bodyText;
  final String buttonText;
  final String? subBodyText;
  final double high;
  final VoidCallback onPressed;




  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      alignment: Alignment.center,
      title: Align(
        alignment: Alignment.center,
        child: Text(headerText, style: Styles.headline624, textAlign: TextAlign.center)),
      content: SizedBox(
        height: high,
        child: Column(
        children: [
          Align(
              alignment: Alignment.center,
              child: Text(bodyText, style: Styles.bodytext416, textAlign: TextAlign.center)),
          const SizedBox(height: 20),
          subBodyText==null?
          const SizedBox():
          Align(
              alignment: Alignment.center,
              child: Text(subBodyText!, style: Styles.bodytext416, textAlign: TextAlign.center)),
          subBodyText==null?const SizedBox():const SizedBox(height: 20),
          CustomButton(onPressed:onPressed,
              text: buttonText, color: Colors.blue)
        ],
      ),
    ));
  }
}