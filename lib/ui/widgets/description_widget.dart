import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/provider/expanded_provider.dart';
import 'package:provider/provider.dart';

class DescriptionWidget extends StatefulWidget {
  const DescriptionWidget({super.key, required this.text});

  final String text;

  @override
  DescriptionWidgetState createState() => DescriptionWidgetState();
}

class DescriptionWidgetState extends State<DescriptionWidget> {
  late double _calculatedHeight;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Рассчитать высоту текста после первого рендера
      _calculatedHeight = _calculateTextHeight(
        context,
        widget.text,
        Styles.bodytext417,
        MediaQuery.of(context).size.width - 32.0, // Учитываем padding
      );
      setState(() {});
    });
  }



  @override
  Widget build(BuildContext context) {
    bool isExpanded = Provider.of<ExpandedProvider>(context, listen: true).getDescription();


    return Container(
      decoration: BoxDecoration(
          color: AppColor.secondaryTextColor,
          borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.description,
                  style: Styles.headline620,
                ),
                IconButton(
                  icon: Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      size: 24,
                      color: AppColor.mainColor),
                  onPressed: () {
                      Provider.of<ExpandedProvider>(context, listen: false).explainDescription();

                  },
                ),
              ],
            ),
          ),
          AnimatedContainer(
            alignment: Alignment.topLeft,
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            constraints: BoxConstraints(maxHeight: isExpanded ?
            _calculatedHeight : 0), // Установите нужную высоту
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16.0, left: 16.0, right: 16.0),
                child: Text(
                  widget.text,
                  style: Styles.bodytext417,
                ),
            ),
          ),
        ],
      ),
    );
  }
  double _calculateTextHeight(BuildContext context, String text, TextStyle style, double maxWidth) {
    int count = text.length~/32;
    if(count==0 || text.length%32!=0) count++;
    return count*40;

  }


}
