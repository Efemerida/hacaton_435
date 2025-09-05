import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:history_application/ui/widgets/app_bar_back.dart';

void main() {
  testWidgets('AppBarBack displays the title and click is worked', (WidgetTester tester) async {
    const testTitle = 'Test Title';
    bool isClicked = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBarBack(title: testTitle,
              onPressed: () => isClicked = true
          ),
        ),
      ),
    );

    expect(find.text(testTitle), findsOneWidget);
    expect(find.byType(IconButton), findsOneWidget);
    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();
    expect(isClicked, true);
  });
}
