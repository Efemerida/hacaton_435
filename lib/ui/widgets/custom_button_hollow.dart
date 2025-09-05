import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';

class CustomButtonHollow extends StatefulWidget {
  final VoidCallback onPressed;
  final String text;
  final Color borderColor; // Цвет границы
  final Color textColor;   // Цвет текста
  final Color fillColor;   // Цвет заливки
  final Widget? icon;

  const CustomButtonHollow({
    super.key,
    required this.onPressed,
    required this.text,
    required this.borderColor, // Передача цвета границы
    this.textColor = Colors.white, // По умолчанию черный текст
    this.fillColor = AppColor.mainColorLight0_8,
    this.icon,
  });

  @override
  State<CustomButtonHollow> createState() => CustomButtonHollowState();
}

class CustomButtonHollowState extends State<CustomButtonHollow> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(320, 60),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide.none, // Голубая граница
        ),
        backgroundColor: widget.fillColor, // Белый фон
        foregroundColor: widget.textColor, // Цвет текста
        elevation: 0, // Убираем тень для плоской кнопки
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (widget.icon != null) ...[
            widget.icon!,
            const SizedBox(width: 8),
          ],
          Text(
            widget.text,
            style: Styles.headline621w.copyWith(color: widget.textColor), // Стиль текста
          ),
        ],
      ),
    );
  }
}
