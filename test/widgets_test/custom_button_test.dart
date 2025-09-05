import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:history_application/ui/widgets/custom_button.dart';

void main() {
  testWidgets('CustomButton displays correctly and responds to tap', (WidgetTester tester) async {
    bool pressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            onPressed: () {
              pressed = true;
            },
            text: 'Press me',
            color: Colors.blue,
            icon: const Icon(Icons.add),
          ),
        ),
      ),
    );

    // Проверяем текст кнопки
    expect(find.text('Press me'), findsOneWidget);

    // Проверяем наличие иконки
    expect(find.byIcon(Icons.add), findsOneWidget);

    // Проверяем свойства ElevatedButton
    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.style?.backgroundColor?.resolve({}), Colors.blue);
    expect(button.style?.minimumSize?.resolve({}), const Size(320, 60));

    // Проверяем наличие функции onPressed
    expect(button.onPressed, isNotNull);

    // Проверяем реакцию на нажатие
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(pressed, isTrue);
  });

  testWidgets('CustomButton displays correctly without icon', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            onPressed: () {},
            text: 'Press me',
            color: Colors.blue,
          ),
        ),
      ),
    );

    // Проверяем текст кнопки
    expect(find.text('Press me'), findsOneWidget);

    // Проверяем отсутствие иконки
    expect(find.byType(Icon), findsNothing);
  });
}
