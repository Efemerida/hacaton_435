import 'package:flutter/material.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';
import 'package:logger/logger.dart';

class StageWidget extends StatefulWidget {
  const StageWidget(
      {super.key,
      required this.onPressed,
      required this.text,
      required this.state,
      this.hidden = false});

  final VoidCallback onPressed;
  final String text;
  final int state;
  final bool hidden;

  @override
  State<StatefulWidget> createState() => _StageWidgetState();
}

class _StageWidgetState extends State<StageWidget> {
  @override
  Widget build(BuildContext context) {
    ButtonStyle buttonStyle;

    TextStyle textStyle;

    switch (widget.state) {
      case 1:
        buttonStyle = ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            backgroundColor: AppColor.mainColor,
            maximumSize: const Size(64, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ));
        textStyle = Styles.headline617w;
      case 2:
        buttonStyle = ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            backgroundColor: AppColor.secondaryColor,
            maximumSize: const Size(64, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ));
        textStyle = Styles.headline617w;
      default:
        buttonStyle = ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            backgroundColor: AppColor.secondaryTextColor,
            side: const BorderSide(
                color: AppColor.unselectedButtonColor, width: 2),
            maximumSize: const Size(64, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ));
        textStyle = Styles.headline617u;
    }
    return widget.hidden?const SizedBox():ElevatedButton(
        onPressed: widget.onPressed,
        style: buttonStyle,
        child: Align(
          alignment: Alignment.center,
          child: Text(widget.text, maxLines: 1, style: textStyle),
        ));
  }
}
