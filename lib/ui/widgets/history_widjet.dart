import 'package:flutter/material.dart';

class HistoryWidget extends StatelessWidget {
  const HistoryWidget({super.key,
    required this.imageProvider,
    required this.text,
    this.isUpTex = false});

  final ImageProvider imageProvider;
  final String text;
  final bool isUpTex;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(0),
        child: Container(
            width: 100,
            height: 100,
            padding: EdgeInsets.zero,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: imageProvider,
                fit: BoxFit.cover,
              ),
            ),

            child: Padding(padding: EdgeInsets.only(top: 20, left: 12), child:Text(
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                )))));
    }
}
