import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:history_application/ui/widgets/tour_card.dart';

void main() {
  testWidgets('TourCardWidget displays correct information', (WidgetTester tester) async {
    bool wasPressed = false;

    // Создайте тестовые данные
    final testWidget = TourCardWidget(
      tourCardPicture: Image.asset('assets/images/Icon-App-76x76@2x.png'),
      date: '2024-07-20',
      header: 'Test Header',
      description: 'Test description that is long enough to overflow the text container.',
      onPressed: () {
        wasPressed = true;
      },
    );

    // Постройте виджет
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: testWidget,
        ),
      ),
    );

    // Проверка наличия изображения
    expect(find.byType(Image), findsOneWidget);

    // Проверка наличия текста даты
    expect(find.text('2024-07-20'), findsOneWidget);

    // Проверка наличия текста заголовка
    expect(find.text('Test Header'), findsOneWidget);

    // Проверка наличия текста описания
    expect(find.textContaining('Test description'), findsOneWidget);

    // Проверка наличия иконки
    expect(find.byType(SvgPicture), findsOneWidget);
    expect(find.byType(IconButton), findsOneWidget);
  });
}
