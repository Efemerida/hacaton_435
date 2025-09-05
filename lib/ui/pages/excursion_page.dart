import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_svg/svg.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/excursion.dart';
import 'package:history_application/domain/entities/session.dart';
import 'package:history_application/domain/entities/state_session.dart';
import 'package:history_application/domain/usecase/user_use_case.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/resources/time_excursions.dart';
import 'package:history_application/ui/controllers/session_controller.dart';
import 'package:history_application/ui/pages/excursions_page.dart';
import 'package:history_application/ui/pages/profile_page.dart';
import 'package:history_application/ui/pages/qr_code_scanner_page.dart';
import 'package:history_application/ui/pages/registration_ex_page.dart';
import 'package:history_application/ui/provider/bottom_nav_bar_provider.dart';
import 'package:history_application/ui/provider/global_state_provider.dart';
import 'package:history_application/ui/provider/scanner_provider.dart';
import 'package:history_application/ui/widgets/app_bar_back.dart';
import 'package:history_application/ui/widgets/audio_info_widget.dart';
import 'package:history_application/ui/widgets/bottom_nav_bar.dart';
import 'package:history_application/ui/widgets/code_dialog_widget.dart';
import 'package:history_application/ui/widgets/custom_button.dart';
import 'package:history_application/ui/widgets/description_widget.dart';
import 'package:history_application/ui/widgets/map_widget.dart';
import 'package:history_application/ui/widgets/stage_widget.dart';
import 'package:history_application/ui/widgets/stages_widget.dart';
import 'package:latlong2/latlong.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

class ExcursionPage extends StatefulWidget {
  const ExcursionPage(
      {super.key, required this.excursion, this.isQuest = true});

  final Excursion excursion;
  final bool isQuest;

  @override
  State<ExcursionPage> createState() => _ExcursionPageState();
}

class _ExcursionPageState extends State<ExcursionPage> {
  late SessionController sessionController;
  bool _isQuestStarted = false;

  @override
  void initState() {
    super.initState();
    sessionController = serviceLocator<SessionController>();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight + 20),
          child: Container(
            padding: const EdgeInsets.only(top: 10),
            child: AppBarBack(
              title: widget.excursion.title,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _infoBadge(Icons.access_time, "1.5 часа"),
                    const SizedBox(width: 10),
                    !widget.isQuest ? SizedBox.shrink() : _infoBadge(
                        Icons.location_on, "2 точки"),
                    !widget.isQuest ? SizedBox.shrink() : const SizedBox(
                        width: 10),
                    !widget.isQuest ? SizedBox.shrink() : _infoBadge(
                        Icons.signal_cellular_alt, "Легкий"),
                  ],
                ),
                const SizedBox(height: 12),

                // 🔹 Описание экскурсии
                DescriptionWidget(text: widget.excursion.description),
                const SizedBox(height: 12),
                !widget.isQuest ? MapWidget() : SizedBox.shrink(),
                !widget.isQuest ? SizedBox.shrink() : const SizedBox(
                    height: 12),
                !widget.isQuest ? SizedBox.shrink() : Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("🎁 Награда:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFF9800))),
                      SizedBox(height: 4),
                      Text("Билеты в цирк для всей семьи",
                          style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // 🔹 Контрольные точки
                !widget.isQuest ? SizedBox.shrink() : Text(
                    "Контрольные точки:", style: Styles.headline617),
                !widget.isQuest ? SizedBox.shrink() : const SizedBox(
                    height: 15),
                !widget.isQuest ? SizedBox.shrink() : _buildCheckpoint(
                  number: 1,
                  title: "Цирк",
                  subtitle: "Манеж под куполом",
                  qrCode: "QR_CIRCUS",
                ),
                !widget.isQuest ? SizedBox.shrink() : const SizedBox(
                    height: 15),
                !widget.isQuest ? SizedBox.shrink() : _buildCheckpoint(
                  number: 2,
                  title: "Памятник братьям",
                  subtitle: "Основатели русского цирка",
                  qrCode: "QR_MONUMENT",
                ),
                !widget.isQuest ? SizedBox.shrink() : const SizedBox(
                    height: 12),
                widget.isQuest ? SizedBox.shrink() : CustomButton(
                  text: "Зарегестрироваться",
                  color: Colors.blue.shade200,
                  onPressed: () {
                    setState(() {
                      Navigator.push(context, MaterialPageRoute(builder: (context) =>
                          RegistrationExPage(excursion: widget.excursion)));
                    });
                  },
                ),
                !widget.isQuest ? SizedBox.shrink() : _isQuestStarted
                    ? CustomButton(
                  text: "Завершить квест",
                  color: AppColor.secondaryColor,
                  icon: Icon(Icons.stop),
                  onPressed: () {
                    setState(() {
                      _isQuestStarted = !_isQuestStarted;
                    });
                  },
                )
                    : CustomButton(
                  text: "Начать квест",
                  color: AppColor.mainColorLight,
                  icon: Icon(Icons.play_arrow),
                  onPressed: () {
                    setState(() {
                      _isQuestStarted = !_isQuestStarted;
                    });
                  },
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNavBar(
          selectedIndex: 0,
          onItemTapped: (index) {
      if(index==1){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProfilePage()));
      }
      },
        ),
      ),
    );
  }

  Widget _infoBadge(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey.shade600),
          const SizedBox(width: 4),
          Text(text,
              style: const TextStyle(fontSize: 12, color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _buildCheckpoint({
    required int number,
    required String title,
    required String subtitle,
    required String qrCode,
  }) {
    bool _isMapOpen = false; // состояние для этой карты

    return StatefulBuilder(
      builder: (context, setState) {
        return AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColor.mainColorLight,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(number.toString(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: Styles.headline620),
                          Text(subtitle, style: Styles.bodytext416),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                CustomButton(
                  text: "Сканировать",
                  icon: Icon(Icons.qr_code),
                  color: Colors.blue.shade100,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            QrCodeScannerPage(excursion: widget.excursion),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                // Кнопка показать карту
                CustomButton(
                  text: _isMapOpen ? "Скрыть карту" : "Показать карту",
                  icon: Icon(Icons.map),
                  color: Colors.grey.shade300,
                  onPressed: () {
                    setState(() {
                      _isMapOpen = !_isMapOpen;
                    });
                  },
                ),
                const SizedBox(height: 12),
                // Показ карты, только если _isMapOpen = true
                if (_isMapOpen)
                  SizedBox(
                    height: 200, // высота карты
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: FlutterMap(
                        options: MapOptions(
                          initialCenter: LatLng(51.5331, 46.0342),
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            userAgentPackageName:
                            'com.example.flutter_map_example',
                          ),
                          MarkerLayer(
                            markers: [
                              Marker(
                                point: LatLng(51.5331, 46.0342),
                                width: 40,
                                height: 40,
                                child: const Icon(Icons.location_pin,
                                    color: Colors.red, size: 40),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
