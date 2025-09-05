import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/widgets/stage_widget.dart';

class StagesWidget extends StatefulWidget {
  const StagesWidget({super.key, required this.stages});

  final List<StageWidget> stages;

  @override
  State<StagesWidget> createState() => _StagesWidgetState();
}

class _StagesWidgetState extends State<StagesWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            color: AppColor.secondaryTextColor,
            borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            Container(
              alignment: Alignment.topLeft,
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(AppStrings.stages, style: Styles.headline620),
            ),
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 4 / 2,
              ),
              itemCount: widget.stages.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return StageWidget(
                  hidden: widget.stages[index].hidden,
                  onPressed: widget.stages[index].onPressed,
                  text: widget.stages[index].text,
                  state: widget.stages[index].state,
                );
              },
            ),
          ],
        ));
  }
}
