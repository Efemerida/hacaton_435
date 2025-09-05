import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';

class DatePickerField extends StatefulWidget {
  const DatePickerField({super.key});

  @override
  State<DatePickerField> createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<DatePickerField> {
  final TextEditingController _controller = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColor.mainColorSec0_3,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _controller.text = "${picked.day}.${picked.month}.${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return  TextField(
      controller: _controller,
        onTap: () => _selectDate(context),
        readOnly: true,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColor.mainColorSec0_3,
        hintText: "Выберите дату*",
        suffixIcon: const Icon(Icons.calendar_month, color: Colors.white),
        hintStyle: Styles.bodytext416w,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

    ));
  }
}
