import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';

class AppBarBack extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final double height;
  late VoidCallback? onPressed;
  final bool isBackIcon;
  final Color color;

  AppBarBack({
    super.key,
    required this.title,
    this.height = kToolbarHeight,
    this.onPressed,
    this.isBackIcon = true,
    this.color = AppColor.mainBackground
  });

  @override
  Widget build(BuildContext context) {
    onPressed ??= () {
      Navigator.popUntil(context, ModalRoute.withName('/'));
    };

    return Container(
      height: 70,
      width: double.infinity, // ширина по экрану
      color: color,
      alignment: Alignment.bottomLeft,
      child: Row(
        children: [
          isBackIcon?IconButton(
            onPressed: onPressed,
            icon: SvgPicture.asset('assets/icons/arrow-left.svg'),
          ):SizedBox(width: 20,),
          Expanded(
            child: Text(
              title,
              style: Styles.bodyline521,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );

  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
