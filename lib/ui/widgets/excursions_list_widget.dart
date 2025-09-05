import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:history_application/data/exception/no_connection_exception.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/excursion.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/controllers/access_code_controller.dart';
import 'package:history_application/ui/controllers/excursions_controller.dart';
import 'package:history_application/ui/pages/excursion_page.dart';
import 'package:history_application/ui/pages/excursions_page.dart';
import 'package:history_application/ui/pages/info_page.dart';
import 'package:history_application/ui/pages/registration_page.dart';
import 'package:history_application/ui/provider/home_page_provider.dart';
import 'package:history_application/ui/provider/scanner_provider.dart';
import 'package:history_application/ui/widgets/check_mark_indicator.dart';
import 'package:history_application/ui/widgets/history_widjet.dart';
import 'package:history_application/ui/widgets/tour_card.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

class ExcursionsListWidget extends StatefulWidget {
  final List<TourCardWidget> tours = [];
  static bool hasOpenedContainer = false;

  ExcursionsListWidget({super.key});

  @override
  State<ExcursionsListWidget> createState() => _ExcursionsListWidgetState();
}

class _ExcursionsListWidgetState extends State<ExcursionsListWidget> {
  late ServicesController servicesController;
  late AccessCodeController accessCodeController;

  List<Excursion> _allExcursions = [];
  List<Excursion> _filteredExcursions = [];
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  _ExcursionsListWidgetState() {
    servicesController = serviceLocator<ServicesController>();
    accessCodeController = serviceLocator<AccessCodeController>();
  }

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final data = await servicesController.getAllExcursion();
      data.sort((a, b) => a.sortId.compareTo(b.sortId));
      if (mounted) {
        setState(() {
          _allExcursions = data;
          _filteredExcursions = data; // изначально показываем все
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredExcursions = _allExcursions.where((exc) {
        return exc.title.toLowerCase().contains(query) ||
            exc.description.toLowerCase().contains(query);
      }).toList();
    });
  }

  var listHistory = [
    OpenContainer(
      transitionType: ContainerTransitionType.fade,
      openBuilder: (context, openContainer) => const InfoPage(code: 1),
      closedBuilder: (context, openContainer) {
        if (ExcursionsPage.hasOpenedContainer) {
          ExcursionsPage.hasOpenedContainer = false;

        }
        return HistoryWidget(
          imageProvider:
              Image.asset('assets/images/mock_history/history_1.jpg').image,
          text: 'Ресторан\n"Хванч"',
        );
      },
      closedElevation: 0,
    ),
    OpenContainer(
      transitionType: ContainerTransitionType.fade,
      openBuilder: (context, openContainer) => const InfoPage(code: 2),
      closedBuilder: (context, openContainer) {
        if (ExcursionsPage.hasOpenedContainer) {
          ExcursionsPage.hasOpenedContainer = false;
        }
        return HistoryWidget(
          imageProvider:
              Image.asset('assets/images/mock_history/history_2.jpg').image,
          text: 'Саратовский\nмост',
          isUpTex: true,
        );
      },
      closedElevation: 0,
    ),
    OpenContainer(
      transitionType: ContainerTransitionType.fade,
      openBuilder: (context, openContainer) => const InfoPage(code: 3),
      closedBuilder: (context, openContainer) {
        if (ExcursionsPage.hasOpenedContainer) {
          ExcursionsPage.hasOpenedContainer = false;
        }
        return HistoryWidget(
          imageProvider:
              Image.asset('assets/images/mock_history/history_3.png').image,
          text: 'Фонтан\nодуванчик',
        );
      },
      closedElevation: 0,
    ),
    OpenContainer(
      transitionType: ContainerTransitionType.fade,
      openBuilder: (context, openContainer) => const InfoPage(code: 4),
      closedBuilder: (context, openContainer) {
        if (ExcursionsPage.hasOpenedContainer) {
          ExcursionsPage.hasOpenedContainer = false;
        }
        return HistoryWidget(
          imageProvider:
              Image.asset('assets/images/mock_history/history_4.png').image,
          text: 'Набережная\nкосманавтов',
          isUpTex: true,
        );
      },
      closedElevation: 0,
    ),
  ];

  bool isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    final isSearching = _searchController.text.isNotEmpty;

    return CheckMarkIndicator(
      onRefresh: _loadData,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              /// 🔹 Кнопка входа/регистрации или приветствие
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (!isLoggedIn)
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade200,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) => RegistrationPage()
                        ));
                      },
                      child: Text("Зарегистрироваться / Войти",
                          style: TextStyle(
                              fontSize: 16, color: Colors.white)),
                    )
                  else
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.blue.shade100,
                          child: const Icon(Icons.person, color: Colors.white),
                        ),
                        const SizedBox(width: 10),
                        Text("Привет, Иван!", style: Styles.headline617),
                      ],
                    ),
                ],
              ),
              SizedBox(
                height: 20,
              ),

              /// 🔎 Поле поиска
              TextField(
                controller: _searchController,
                style: Styles.bodytext416.copyWith(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Поиск...",
                  hintStyle: Styles.bodytext416.copyWith(color: Colors.white),
                  prefixIcon: const Icon(Icons.search, color: Colors.white),
                  filled: true,
                  fillColor: Colors.blue.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// История всегда сверху
              SizedBox(
                height: 120,
                child: ListView.builder(
                  itemCount: listHistory.length,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => listHistory[index],
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 Если ищем — показываем один список без категорий
              if (isSearching)
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: _filteredExcursions.isNotEmpty
                      ? GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: _filteredExcursions.length,
                          itemBuilder: (context, index) {
                            final excursion = _filteredExcursions[index];
                            return TourCardWidget(
                              tourCardPicture: excursion.image,
                              date:
                                  "${excursion.date.day}.${excursion.date.month}.${excursion.date.year}",
                              header: excursion.title,
                              description: excursion.description,
                              rating: 4.5,
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ExcursionPage(excursion: excursion),
                                  ),
                                );
                              },
                            );
                          },
                        )
                      : Text(AppStrings.emptyExcursion,
                          style: Styles.bodytext416),
                ),

              /// 🔹 Если не ищем — показываем категории
              if (!isSearching)
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Экскурсии
                      _buildCategory("Квесты", _filteredExcursions),

                      const SizedBox(height: 20),

                      /// Форумы
                      _buildCategory("Форумы", _filteredExcursions),

                      const SizedBox(height: 20),

                      /// Фестивали
                      _buildCategory("Фестивали", _filteredExcursions),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Вспомогательная функция для категории
  Widget _buildCategory(String title, List<Excursion> excursions) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: Styles.headline621.copyWith(color: Colors.white)),
            const Icon(Icons.arrow_right_alt_outlined, size: 30, color: Colors.white,),
          ],
        ),
        const SizedBox(height: 10),
        GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.75,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: excursions.length,
          itemBuilder: (context, index) {
            final excursion = excursions[index];
            return TourCardWidget(
              tourCardPicture: excursion.image,
              date:
                  "${excursion.date.day}.${excursion.date.month}.${excursion.date.year}",
              header: excursion.title,
              description: excursion.description,
              rating: 4.5,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ExcursionPage(
                        isQuest: title=='Квесты'?true:false,
                        excursion: excursion),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
