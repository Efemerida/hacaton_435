import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/ui/widgets/description_widget.dart';

void main() {
  testWidgets('DescriptionWidget displays correctly and expands/collapses', (WidgetTester tester) async {
    const testText = 'This is a test description';

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: DescriptionWidget(text: testText),
        ),
      ),
    );

    // Проверяем заголовок
    expect(find.text(AppStrings.description), findsOneWidget);

    // Проверяем наличие иконки стрелки вниз
    expect(find.byIcon(Icons.keyboard_arrow_down), findsOneWidget);

    // Проверяем, что текст не отображается в видимой области, когда виджет свернут
    final textFinder = find.text(testText);
    expect(textFinder, findsOneWidget); // Текст существует в дереве виджетов, но может быть скрыт

    // Проверяем, что текст находится вне видимой области
    final textWidget = tester.widget<Text>(textFinder);
    expect(tester.getSize(find.text(testText)).height, 0);

    // Нажимаем на кнопку для разворачивания виджета
    await tester.tap(find.byIcon(Icons.keyboard_arrow_down));
    await tester.pumpAndSettle();

    // Проверяем наличие иконки стрелки вверх
    expect(find.byIcon(Icons.keyboard_arrow_up), findsOneWidget);

    // Проверяем, что текст отображается, когда виджет развёрнут
    expect(textFinder, findsOneWidget);
    expect(tester.getSize(textFinder).height, greaterThan(0));

    // Нажимаем на кнопку для сворачивания виджета
    await tester.tap(find.byIcon(Icons.keyboard_arrow_up));
    await tester.pumpAndSettle();

    // Проверяем наличие иконки стрелки вниз
    expect(find.byIcon(Icons.keyboard_arrow_down), findsOneWidget);

    // Проверяем, что текст снова находится вне видимой области, когда виджет свернут
    expect(tester.getSize(find.text(testText)).height, 0);
  });
}
