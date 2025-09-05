import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';

class SkeletonNavBar extends StatelessWidget {
  const SkeletonNavBar({super.key});


  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: _buildSkeletonItem(),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _buildSkeletonItem(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkeletonItem() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: AppColor.skeletonGradientLiner,
      ),
    );
  }
}
