import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/ui/widgets/bottom_nav_bar.dart';

void main() {
  testWidgets('BottomNavBar displays correctly and responds to taps', (WidgetTester tester) async {
    int selectedIndex = 0;
    void onItemTapped(int index) {
      selectedIndex = index;
    }

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: BottomNavBar(
            selectedIndex: selectedIndex,
            onItemTapped: onItemTapped,
          ),
        ),
      ),
    );

    // Проверка наличия элементов навигации
    expect(find.text(AppStrings.main), findsOneWidget);
    expect(find.text(AppStrings.news), findsOneWidget);

    // Проверка наличия иконок
    final icons = tester.widgetList<SvgPicture>(find.byType(SvgPicture)).toList();
    expect(icons.length, 2);

    // Проверка, что первая иконка выделена
    expect(icons[0].colorFilter, equals(const ColorFilter.mode(AppColor.mainColor, BlendMode.srcIn)));

    // Проверка, что вторая иконка не выделена
    expect(icons[1].colorFilter, equals(const ColorFilter.mode(AppColor.unselectedButtonColor, BlendMode.srcIn)));

    // Нажимаем на второй элемент
    await tester.tap(find.text(AppStrings.news));
    await tester.pumpAndSettle();

    // Проверка вызова onItemTapped и обновления выделенного элемента
    expect(selectedIndex, 1);
});
}
