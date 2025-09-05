import 'package:flutter/material.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/status_code_access.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/ui/controllers/access_code_controller.dart';
import 'package:history_application/ui/controllers/excursions_controller.dart';
import 'package:history_application/ui/pages/profile_page.dart';

import 'package:history_application/ui/provider/scanner_provider.dart';
import 'package:history_application/ui/widgets/bottom_nav_bar.dart';
import 'package:history_application/ui/widgets/excursions_list_widget.dart';
import 'package:history_application/ui/widgets/code_dialog_widget.dart';
import 'package:history_application/ui/widgets/tour_card.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

class ExcursionsPage extends StatefulWidget {

  final List<TourCardWidget> tours = [];
  static bool hasOpenedContainer = false;
  static bool isCheck = false;

  ExcursionsPage({super.key});

  @override
  State<ExcursionsPage> createState() => _ExcursionsPageState();
}

class _ExcursionsPageState extends State<ExcursionsPage> {
  late ServicesController servicesController;
  late AccessCodeController accessCodeController;
  late Widget currentWidget;

  _ExcursionsPageState() {
    servicesController = serviceLocator<ServicesController>();
    accessCodeController = serviceLocator<AccessCodeController>();
  }


  @override
  void initState() {
    super.initState();

    // Ожидание первого построения виджета
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!ExcursionsPage.hasOpenedContainer) {
        // Открыть контейнер сразу при первом запуске
        setState(() {
          ExcursionsPage.hasOpenedContainer = true;
        });
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ScannerProvider>(context, listen: false).cancelScan();
    });
    return Scaffold(
      body:ExcursionsListWidget(),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 0,
        onItemTapped: (index){
          if(index == 1){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProfilePage()));
          }
          serviceLocator<Logger>().i(index);
        },
      ),
    );
  }
}


  class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  backgroundColor: Colors.black.withValues(alpha: 0.5), // Полупрозрачный фон
  body: const Center(
  child: CircularProgressIndicator(),
  ),
  );
  }
  }


