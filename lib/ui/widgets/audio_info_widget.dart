import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';

class AudioTile extends StatelessWidget {
  final String title;
  final String duration;
  final VoidCallback onPlay;

  const AudioTile({
    required this.title,
    required this.duration,
    required this.onPlay,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
          color: AppColor.secondaryTextColor,
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
            title: Text(
              title,
              style: Styles.headline620,
              //overflow: TextOverflow,
            ),
            // subtitle: Row(
            //   children: [
            //     const Icon(Icons.music_note, color: AppColor.secondaryColor),
            //     const SizedBox(width: 5.0),
            //     Container(
            //       width: 190,
            //     child: Text(
            //       duration,
            //       overflow: TextOverflow.ellipsis,
            //       style: Styles.bodytext417,
            //     )),
            //   ],
            // ),
            // trailing: IconButton(
            //   icon: SvgPicture.asset('assets/icons/play_audio.svg'),
            //   onPressed: onPlay,
            // ),
          )),
    );
  }
}
