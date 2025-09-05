import 'package:flutter/material.dart';
import 'package:history_application/ui/widgets/app_bar_back.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';

class QRCodePage extends StatelessWidget {
  final String qrData;

  QRCodePage({super.key, required this.qrData});

  final qrCode = QrCode(
    8,
    QrErrorCorrectLevel.H,
  )..addData('lorem ipsum dolor sit amet');


  @override
  Widget build(BuildContext context) {
    var qrImage = QrImage(qrCode);

    return Scaffold(
      backgroundColor: Colors.blue.shade200, // голубой фон страницы
      appBar:PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight + 20),
        child: Container(
          padding: const EdgeInsets.only(top: 10),
          child: AppBarBack(
            color: Colors.blue.shade200,
            title: 'Ваш QR-код',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ),

      body: Center(
        child: 
        Padding(padding: EdgeInsets.all(40), child: PrettyQrView(
          qrImage: qrImage,
          decoration: const PrettyQrDecoration(),
        ))
      ),
    );
  }
}
