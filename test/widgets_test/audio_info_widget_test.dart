import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:history_application/ui/widgets/audio_info_widget.dart';

void main() {
  testWidgets('AudioTile displays correctly and responds to play button tap', (WidgetTester tester) async {
    bool played = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AudioTile(
            title: 'Sample Audio',
            duration: '3:45',
            onPlay: () {
              played = true;
            },
          ),
        ),
      ),
    );

    // Проверяем заголовок
    expect(find.text('Sample Audio'), findsOneWidget);

    // Проверяем продолжительность
    expect(find.text('3:45'), findsOneWidget);

    // Проверяем наличие иконки музыкальной ноты
    expect(find.byIcon(Icons.music_note), findsOneWidget);

    // Проверяем наличие SvgPicture
    expect(find.byType(SvgPicture), findsOneWidget);

    // Проверяем реакцию на нажатие кнопки воспроизведения
    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();
    expect(played, isTrue);
  });
}
