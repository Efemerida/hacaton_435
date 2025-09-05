import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/pages/excursions_page.dart';
import 'package:history_application/ui/pages/qr_code_page.dart';
import 'package:history_application/ui/widgets/app_bar_back.dart';
import 'package:history_application/ui/widgets/bottom_nav_bar.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight + 20),
        child: Container(
          padding: const EdgeInsets.only(top: 10),
          child: AppBarBack(
            isBackIcon: false,
            title: 'Профиль',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Профильная карточка
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  // Аватар
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(
                        'assets/images/avatar.png'), // поменяй на реальный путь
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Иван Иванов",
                            style: Styles.headline621.copyWith(color: Colors
                                .white)),
                        const SizedBox(height: 8),
                        Text("Счёт: 1500",
                            style: Styles.bodytext416w.copyWith(color: Colors
                                .white70)),
                        Text("Код: 123456",
                            style: Styles.bodytext416w.copyWith(color: Colors
                                .white70)),
                        Text("Баллы: 320",
                            style: Styles.bodytext416w.copyWith(color: Colors
                                .white70)),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Достижения
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Достижения",
                      style: Styles.headline621.copyWith(color: Colors.white)),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 80, // высота карточек/картинок
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _achievementCard('assets/images/mock_anch/a1.png'),
                        _achievementCard('assets/images/mock_anch/a2.png'),
                        _achievementCard('assets/images/mock_anch/a3.png'),
                        _achievementCard('assets/images/mock_anch/a4.png'),
                        // кнопка "Все достижения"
                        GestureDetector(
                          onTap: () {

                          },
                          child: Container(
                            width: 80,
                            margin: const EdgeInsets.only(left: 8),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade600,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                                Icons.arrow_forward, color: Colors.white,
                                size: 36),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 🔹 Мероприятия
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Мероприятия",
                          style: Styles.headline621.copyWith(color: Colors.white)),
                      Icon(Icons.arrow_right_alt_outlined, size: 50, color: Colors.white,)
                    ],
                  ),
                  
                  const SizedBox(height: 12),
                  _eventTile("Экскурсия по городу", "05.09.2025"),
                  _eventTile("Исторический квест", "12.09.2025"),
                  _eventTile("Вечер викторин", "20.09.2025"),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 🔹 QR код участника
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade200,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => QRCodePage(qrData: "DATA")));
                },
                child: Text(
                  "Показать QR код участника",
                  style: Styles.bodytext416w.copyWith(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: 1,
        onItemTapped: (index) {
          if (index == 0) {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) => ExcursionsPage()));
          }
        },
      ),
    );
  }

  // Внизу страницы/в файле добавляем метод
  Widget _achievementCard(String imagePath) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: AppColor.mainColorLight.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _achievementChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColor.mainColorLight.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
          text, style: Styles.bodytext416w.copyWith(color: Colors.white)),
    );
  }

  Widget _eventTile(String title, String date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          // точка
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(right: 8),
            decoration: const BoxDecoration(
              color: Colors.white, // цвет точки
              shape: BoxShape.circle,
            ),
          ),
          // текст события
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: Styles.bodytext416.copyWith(color: Colors.white)),
              Text(date,
                  style: Styles.bodytext416.copyWith(color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }

}