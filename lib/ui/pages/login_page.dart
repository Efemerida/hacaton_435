import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/pages/registration_ex_page.dart';
import 'package:history_application/ui/pages/registration_page.dart';
import 'package:history_application/ui/widgets/custom_button.dart';
import 'package:history_application/ui/widgets/app_bar_back.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight + 20),
        child: Container(
          padding: const EdgeInsets.only(top: 10),
          child: AppBarBack(
            title: "Вход",
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              "Войдите в свой аккаунт",
              style: Styles.headline621,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // 🔹 Email
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColor.mainColorSec0_3,
                hintText: "Email*",
                hintStyle: Styles.bodytext416w,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Пароль
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColor.mainColorSec0_3,
                hintText: "Пароль*",
                hintStyle: Styles.bodytext416w,
                suffixIcon: IconButton(
                  icon: Icon(_obscurePassword
                      ? Icons.visibility
                      : Icons.visibility_off),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
            const SizedBox(height: 24),

            // 🔹 Кнопка входа
            CustomButton(
              text: "Войти",
              color: AppColor.mainColorLight,
              icon: null,
              onPressed: () {
                // логика входа
              },
            ),
            const SizedBox(height: 8),

            Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => RegistrationPage()));                  },
                child: Text(
                  "Нет аккаунта? Зарегистрироваться!",
                  textAlign: TextAlign.center,
                  style: Styles.bodytext416.copyWith(
                      color: Colors.grey,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // 🔹 Разделитель
            Row(
              children: [
                Expanded(child: Divider(color: Colors.grey.shade400)),
                const SizedBox(width: 8),
                Text("ИЛИ", style: Styles.bodytext416),
                const SizedBox(width: 8),
                Expanded(child: Divider(color: Colors.grey.shade400)),
              ],
            ),
            const SizedBox(height: 16),

            // 🔹 Соц. кнопки
            CustomButton(
              text: "Войти через ВКонтакте",
              color: const Color(0xFF4680C2),
              icon: SvgPicture.asset(
                'assets/icons/mock_icon_auth/vk_logo.svg',
                width: 24,
                height: 24,
              ),
              onPressed: () {},
            ),
            const SizedBox(height: 16),

            CustomButton(
              text: "Войти через Max",
              color: const Color(0xFF0084FF),
              icon: SvgPicture.asset(
                'assets/icons/mock_icon_auth/max_logo.svg',
                width: 24,
                height: 24,
              ),
              onPressed: () {},
            ),
            const SizedBox(height: 16),

            CustomButton(
              text: "Войти через Госуслуги",
              color: const Color(0xFF1C6DD0),
              icon: SvgPicture.asset(
                'assets/icons/mock_icon_auth/gosuslugi_logo.svg',
                width: 24,
                height: 24,
              ),
              onPressed: () {},
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
