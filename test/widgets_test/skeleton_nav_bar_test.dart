import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:history_application/ui/widgets/skeleton_nav_bar.dart';
import 'package:history_application/resources/colors.dart';

void main() {
  testWidgets('SkeletonNavBar displays correctly', (WidgetTester tester) async {
    // Отрисовываем виджет
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        bottomNavigationBar: SkeletonNavBar(),
      ),
    ));

    // Проверяем наличие двух контейнеров
    expect(find.byType(Container), findsNWidgets(2));

    // Проверяем свойства контейнеров
    final containers = tester.widgetList<Container>(find.byType(Container));
    for (var container in containers) {
      final renderBox = tester.renderObject<RenderBox>(find.byWidget(container));
      expect(renderBox.size.height, 40);
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(6));
      expect(decoration.gradient, AppColor.skeletonGradientLiner);
    }
  });
}
