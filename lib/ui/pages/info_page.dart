import 'dart:async';
import 'package:flutter/material.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/ui/pages/info_story/info_story_page_1.dart';
import 'package:history_application/ui/pages/info_story/info_story_page_2.dart';
import 'package:history_application/ui/pages/info_story/info_story_page_3.dart';
import 'package:history_application/ui/pages/info_story/info_story_page_4.dart';
import 'package:history_application/ui/widgets/custom_button.dart';
import 'package:history_application/ui/widgets/custom_button_hollow.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class InfoPage extends StatefulWidget {
  final VoidCallback? onPressGood;
  final int code;

  const InfoPage({super.key, this.onPressGood, this.code = 1});

  @override
  ExcursionsPageState createState() => ExcursionsPageState();
}

class ExcursionsPageState extends State<InfoPage> {
  final PageController _controller = PageController();
  late Timer _timer;
  int _currentPage = 0; // Переменная для отслеживания текущей страницы

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) {
      if (_controller.page == 3) {
        _controller.jumpToPage(0);
      } else {
        _controller.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _restartTimer() {
    _timer.cancel(); // Очищаем текущий таймер
    _startTimer(); // Запускаем новый
  }

  @override
  void initState() {
    super.initState();

    // Устанавливаем слушатель для изменения текущей страницы
    _controller.addListener(() {
      setState(() {
        _currentPage = _controller.page?.round() ?? 0;
      });
    });

    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
          onVerticalDragUpdate: (details) {
            if (details.primaryDelta! < 0) {
              Navigator.pop(context);
            }
          },
          onPanDown: (_) {
            _timer.cancel();
          },
          onPanEnd: (_) {
            _startTimer();
          },
          child: Stack(
            children: [
              const SizedBox(height: 10),
              PageView(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                  _restartTimer();
                },
                children: [
                  InfoStoryPage1(code: widget.code),
                  InfoStoryPage2(code: widget.code),
                  InfoStoryPage3(code: widget.code),
                  InfoStoryPage4(code: widget.code),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.84,
                    left: 20,
                    right: 20),
                child: _currentPage != 3
                    ? CustomButtonHollow(
                        onPressed: () {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 500),
                            curve: Curves.easeInOut,
                          );
                        },
                        text: "Далее",
                        borderColor: AppColor.mainColor,
                      )
                    : CustomButtonHollow(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        text: "Хорошо", borderColor: AppColor.mainColor,
                      ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 70.0, left: 100),
                child: SmoothPageIndicator(
                  controller: _controller,
                  count: 4,
                  effect: const WormEffect(
                    activeDotColor: Colors.blue,
                    dotColor: Colors.grey,
                    dotHeight: 4,
                    dotWidth: 30,
                    spacing: 15,
                  ),
                ),
              ),
            ],
          )),
    );
  }
}
