import 'dart:math';
import 'package:flutter/material.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/excursion.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/controllers/code_controller.dart';
import 'package:history_application/ui/controllers/session_controller.dart';
import 'package:history_application/ui/provider/global_state_provider.dart';
import 'package:history_application/ui/provider/scanner_provider.dart';
import 'package:history_application/ui/widgets/app_bar_back.dart';
import 'package:logger/logger.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';


class QrCodeScannerPage extends StatefulWidget {
  const QrCodeScannerPage({super.key, required this.excursion, this.isTest = false});

  final Excursion excursion;
  final bool isTest;

  @override
  QrCodeScannerPageState createState() => QrCodeScannerPageState();
}

class QrCodeScannerPageState extends State<QrCodeScannerPage> {
  final MobileScannerController controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
  );

  late CodeController codeController;
  late SessionController sessionController;

  bool isDetected = false;
  bool isCompleted = false;

  String texts = "";
  String texts1 = "";

  @override
  void initState() {
    super.initState();
    codeController = serviceLocator<CodeController>();
    sessionController = serviceLocator<SessionController>();
  }

  @override
  Widget build(BuildContext context) {
    if(widget.isTest) {
      return Container(
        child: ElevatedButton(onPressed: (){isCorrect(context);}, child: Text("Жми")),
      );
    }
      final scanWindow = Rect.fromCenter(
        center:
        MediaQuery.sizeOf(context).center(Offset.fromDirection(pi / 2, -203)),
        width: 70,
        height: 70,
      );
      final scanWindow2 = Rect.fromCenter(
        center:
        MediaQuery.sizeOf(context).center(Offset.fromDirection(pi / 2, -200)),
        width: 310,
        height: 310,
      );
      controller.updateScanWindow(scanWindow2);
      return Scaffold(
        backgroundColor: AppColor.mainBackground,
        appBar: AppBarBack(
          title: AppStrings.backTittle,
          onPressed: (){
            Navigator.of(context).pop();
          },
        ),
        body: Stack(
          fit: StackFit.expand,
          children: [
            Container(
                padding: const EdgeInsets.only(left: 20, top: 16),
                child:
                Text(AppStrings.scanQrCodeHeader, style: Styles.headline624)),
            CustomPaint(
              painter: ScannerOverlay(
                scanWindow: scanWindow2,
                dashWidth: 30,
                dashSpace: 30,
              ),
            ),
            Center(
              child: Transform.translate(
                offset: const Offset(0, -165),
                child: SizedBox(
                  width: 300,
                  height: 300,
                  child: MobileScanner(
                    fit: BoxFit.fill,
                    onDetect: (barcode) {

                      if(!isCompleted && !isDetected){

                        setState(() {
                          texts = barcode.barcodes.first.displayValue.toString();


                          if (texts.isNotEmpty) {

                            if(texts==AppStrings.testQrCode){
                              isCompleted = true;
                              isCorrect(context, true);
                            }
                            else if (texts == (widget.excursion.id-1).toString()) {
                              isCompleted = true;
                              isCorrect(context);
                            }
                            else{
                              texts = "";
                              isDetected = true;
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Неверный qr-code"),
                                  duration: Duration(seconds: 1),
                                ),
                              ).closed.then((_){
                                Future.delayed(const Duration(seconds: 2), () {
                                  setState(() {
                                    isDetected = false;
                                  });
                                });});
                            }
                          }
                        });
                      }},
                  ),
                ),
              ),
            ),
            CustomPaint(
              painter: ScannerOverlay(
                  scanWindow: scanWindow,
                  dashWidth: 0,
                  dashSpace: 1,
                  lineLength: 20,
                  center: true),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(texts1),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                            padding: const EdgeInsets.only(bottom: 100),
                            child: Text(
                              AppStrings.scanQrCodeUpButton,
                              style: Styles.bodytext420,
                            )),
                        // CustomButton(
                        //     text: AppStrings.scanQrCodeButton,
                        //     color: AppColor.mainColor,
                        //     onPressed: () {

                        // if (texts.isNotEmpty) {
                        //   if (texts == (widget.excursion.id-1).toString()) {
                        //     isCorrect(context);
                        //   }
                        //   else{
                        //     texts = "";
                        //     ScaffoldMessenger.of(context).showSnackBar(
                        //       const SnackBar(
                        //         content: Text("Неверный qr-code"),
                        //         duration: Duration(seconds: 1),
                        //       ),
                        //     );                              }
                        // } else {
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     const SnackBar(
                        //       content: Text("Ничего не видно"),
                        //       duration: Duration(seconds: 1),
                        //     ),
                        //   );
                        // }
                        //}),
                      ],
                    ),
                    const SizedBox(height: 200),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }



  void isCorrect(BuildContext context, [bool isTest = false]){

    widget.excursion.setTestStatus(isTest);

    Provider.of<GlobalStateProvider>(context, listen: false)
        .setCurrentExcursion(widget.excursion);

    Provider.of<ScannerProvider>(context, listen: false).scan(isTest);
    Navigator.pop(context);
  }


  @override
  Future<void> dispose() async {
    super.dispose();
    await controller.dispose();
  }
}

class ScannerOverlay extends CustomPainter {
  ScannerOverlay(
      {required this.scanWindow,
      this.borderRadius = 12.0,
      this.dashWidth = 10,
      this.dashSpace = 10,
      this.lineLength = 30,
      this.center = false});

  final Rect scanWindow;
  final double borderRadius;
  final double dashWidth;
  final double dashSpace;
  final double cornerRadius = 5;
  final double lineLength;
  final bool center;

  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPath = Path()..addRect(Rect.largest);

    final cutoutPath = Path()
      ..addRRect(
        RRect.fromRectAndCorners(
          scanWindow,
          topLeft: Radius.circular(borderRadius),
          topRight: Radius.circular(borderRadius),
          bottomLeft: Radius.circular(borderRadius),
          bottomRight: Radius.circular(borderRadius),
        ),
      );

    final backgroundPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0)
      ..style = PaintingStyle.fill
      ..blendMode = BlendMode.dstOut;

    final backgroundWithCutout = Path.combine(
      PathOperation.difference,
      backgroundPath,
      cutoutPath,
    );

    final borderPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0;

    _drawDashedBorder(canvas, borderPaint);
    _drawRoundedCorners(canvas, borderPaint);
    canvas.drawPath(backgroundWithCutout, backgroundPaint);
  }

  void _drawRoundedCorners(Canvas canvas, Paint paint) {
    // Top-left corner
    canvas.drawArc(
      Rect.fromCircle(
          center: scanWindow.topLeft + Offset(cornerRadius, cornerRadius),
          radius: cornerRadius),
      pi,
      pi / 2,
      false,
      paint,
    );
    canvas.drawLine(
      scanWindow.topLeft + Offset(cornerRadius, 0),
      scanWindow.topLeft + Offset(lineLength, 0),
      paint,
    );
    canvas.drawLine(
      scanWindow.topLeft + Offset(0, cornerRadius),
      scanWindow.topLeft + Offset(0, lineLength),
      paint,
    );

    // Top-right corner
    canvas.drawArc(
      Rect.fromCircle(
          center: scanWindow.topRight + Offset(-cornerRadius, cornerRadius),
          radius: cornerRadius),
      -pi / 2,
      pi / 2,
      false,
      paint,
    );
    canvas.drawLine(
      scanWindow.topRight + Offset(-cornerRadius, 0),
      scanWindow.topRight + Offset(-lineLength, 0),
      paint,
    );
    canvas.drawLine(
      scanWindow.topRight + Offset(0, cornerRadius),
      scanWindow.topRight + Offset(0, lineLength),
      paint,
    );

    // Bottom-left corner
    canvas.drawArc(
      Rect.fromCircle(
          center: scanWindow.bottomLeft + Offset(cornerRadius, -cornerRadius),
          radius: cornerRadius),
      pi / 2,
      pi / 2,
      false,
      paint,
    );
    canvas.drawLine(
      scanWindow.bottomLeft + Offset(cornerRadius, 0),
      scanWindow.bottomLeft + Offset(lineLength, 0),
      paint,
    );
    canvas.drawLine(
      scanWindow.bottomLeft + Offset(0, -cornerRadius),
      scanWindow.bottomLeft + Offset(0, -lineLength),
      paint,
    );

    // Bottom-right corner
    canvas.drawArc(
      Rect.fromCircle(
          center: scanWindow.bottomRight + Offset(-cornerRadius, -cornerRadius),
          radius: cornerRadius),
      0,
      pi / 2,
      false,
      paint,
    );
    canvas.drawLine(
      scanWindow.bottomRight + Offset(-cornerRadius, 0),
      scanWindow.bottomRight + Offset(-lineLength, 0),
      paint,
    );
    canvas.drawLine(
      scanWindow.bottomRight + Offset(0, -cornerRadius),
      scanWindow.bottomRight + Offset(0, -lineLength),
      paint,
    );
  }

  void _drawDashedBorder(Canvas canvas, Paint paint) {
    final double startX = scanWindow.left +
        (lineLength / 1.5) +
        dashWidth; // Adjusted for corner lines
    final double endX = scanWindow.right -
        (lineLength / 1.5) -
        dashWidth; // Adjusted for corner lines
    final double startY = scanWindow.top +
        (lineLength / 1.5) +
        dashWidth; // Adjusted for corner lines
    final double endY = scanWindow.bottom -
        (lineLength / 1.5) -
        dashWidth; // Adjusted for corner lines

    // Calculate dash count and spacing for top and bottom lines
    final double dashCountX = (endX - startX) / (dashWidth + dashSpace);
    final double dashCountY = (endY - startY) / (dashWidth + dashSpace);

    final double centerY = scanWindow.center.dy;

    // Draw top dashed line
    for (double x = startX; x < endX; x += (endX - startX) / dashCountX) {
      canvas.drawLine(
        Offset(x, scanWindow.top),
        Offset(x + dashWidth, scanWindow.top),
        paint,
      );
    }

    // Draw bottom dashed line
    for (double x = startX; x < endX; x += (endX - startX) / dashCountX) {
      canvas.drawLine(
        Offset(x, scanWindow.bottom),
        Offset(x + dashWidth, scanWindow.bottom),
        paint,
      );
    }

    // Draw left dashed line
    for (double y = startY; y < endY; y += (endY - startY) / dashCountY) {
      canvas.drawLine(
        Offset(scanWindow.left, y),
        Offset(scanWindow.left, y + dashWidth),
        paint,
      );
    }

    // Draw right dashed line
    for (double y = startY; y < endY; y += (endY - startY) / dashCountY) {
      canvas.drawLine(
        Offset(scanWindow.right, y),
        Offset(scanWindow.right, y + dashWidth),
        paint,
      );
    }

    if (center) {
      // Draw vertical line in the center
      canvas.drawLine(
        Offset(scanWindow.left, centerY),
        Offset(scanWindow.right, centerY),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(ScannerOverlay oldDelegate) {
    return scanWindow != oldDelegate.scanWindow ||
        borderRadius != oldDelegate.borderRadius ||
        dashWidth != oldDelegate.dashWidth ||
        dashSpace != oldDelegate.dashSpace;
  }
}
