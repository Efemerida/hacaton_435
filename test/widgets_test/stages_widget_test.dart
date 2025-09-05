import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:history_application/ui/widgets/stages_widget.dart';
import 'package:history_application/ui/widgets/stage_widget.dart';

void main() {
  testWidgets('StagesWidget displays all stages', (WidgetTester tester) async {
    // Создаем список этапов
    final stages = List.generate(
      3,
          (index) => StageWidget(
        onPressed: () {},
        text: 'Stage $index',
        state: index,
      ),
    );

    // Отрисовываем виджет
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: StagesWidget(stages: stages),
      ),
    ));

    // Проверяем, что все этапы отображаются
    for (var i = 0; i < stages.length; i++) {
      expect(find.text('Stage $i'), findsOneWidget);
    }
  });

  testWidgets('StagesWidget calls onPressed callback when stage is tapped', (WidgetTester tester) async {
    bool wasPressed = false;

    // Создаем список этапов с обработчиком нажатия
    final stages = [
      StageWidget(
        onPressed: () {
          wasPressed = true;
        },
        text: 'Stage 0',
        state: 0,
      ),
    ];

    // Отрисовываем виджет
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: StagesWidget(stages: stages),
      ),
    ));

    // Нажимаем на первый этап
    await tester.tap(find.text('Stage 0'));
    await tester.pumpAndSettle();

    // Проверяем, что обработчик был вызван
    expect(wasPressed, true);
  });
}
