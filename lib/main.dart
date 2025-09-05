import 'package:flutter/material.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/usecase/session_use_case.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/pages/main_page.dart';
import 'package:history_application/ui/provider/bottom_nav_bar_provider.dart';
import 'package:history_application/ui/provider/expanded_provider.dart';
import 'package:history_application/ui/provider/global_state_provider.dart';
import 'package:history_application/ui/provider/home_page_provider.dart';
import 'package:history_application/ui/provider/scanner_provider.dart';
import 'package:provider/provider.dart';

void main() {
  setup();
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GlobalStateProvider(serviceLocator<SessionUseCase>())),
        ChangeNotifierProvider(create: (_) => HomePageProvider()),
        ChangeNotifierProvider(create: (_) => BottomNavBarProvider()),
        ChangeNotifierProvider(create: (_) => ScannerProvider()),
        ChangeNotifierProvider(create: (_) => ExpandedProvider())
      ],
      child:const MyApp()
  )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
        title: AppStrings.appTitle,
        theme: ThemeData(
            colorScheme:const ColorScheme(
              primary: Colors.white,
              secondary: Colors.white,
              surface: Colors.white,
              error: Colors.white,
              onPrimary: Colors.black,
              onSecondary: Colors.black,
              onSurface: Colors.black,
              onError: Colors.black,
              brightness: Brightness.light,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
            ),
            bottomNavigationBarTheme:  BottomNavigationBarThemeData(
              backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
              selectedLabelStyle: Styles.headline612,
              unselectedLabelStyle: Styles.bodyline512,
            ),
            useMaterial3: true),
        home: const MyHomePage(title: AppStrings.appTitle)
        //const MyHomePage(title: AppStrings.appTitle)
    );
  }
}
