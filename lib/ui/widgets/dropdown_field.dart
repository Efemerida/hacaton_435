import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';

class DropdownField extends StatefulWidget {
  final List<String> items;
  final String hintText;
  final void Function(String?)? onChanged;

  const DropdownField({
    super.key,
    required this.items,
    this.hintText = "Выберите элемент*",
    this.onChanged,
  });

  @override
  State<DropdownField> createState() => _DropdownFieldState();
}

class _DropdownFieldState extends State<DropdownField> {
  String? _selectedValue;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColor.mainColorSec0_3,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonFormField<String>(
        value: _selectedValue,
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: Styles.bodytext416w.copyWith(color: Colors.white),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
        icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
        dropdownColor: AppColor.mainColorSec0_3,
        style: Styles.bodytext416w.copyWith(color: Colors.white), // выбранный элемент
        items: widget.items
            .map((e) => DropdownMenuItem(
          value: e,
          child: Text(e,         style: Styles.bodytext416w.copyWith(color: Colors.white), // выбранный элемент
          ),
        ))
            .toList(),
        onChanged: (value) {
          setState(() {
            _selectedValue = value;
          });
          if (widget.onChanged != null) widget.onChanged!(value);
        },
      ),
    );
  }
}
