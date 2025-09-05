import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:history_application/resources/colors.dart';
import 'package:history_application/resources/strings.dart';
import 'package:history_application/resources/styles.dart';
import 'package:history_application/ui/pages/login_page.dart';
import 'package:history_application/ui/widgets/custom_button.dart';
import 'package:history_application/ui/widgets/app_bar_back.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController _fioController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _fioController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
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
            title: "Регистрация",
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
              "Создайте аккаунт",
              style: Styles.headline621,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // 🔹 ФИО
            TextField(
              controller: _fioController,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColor.mainColorSec0_3,
                hintText: "ФИО*",
                hintStyle: Styles.bodytext416w,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
            const SizedBox(height: 16),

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
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
            const SizedBox(height: 16),

            // 🔹 Телефон
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColor.mainColorSec0_3,
                hintText: "Номер телефона*",
                hintStyle: Styles.bodytext416w,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
                  icon: Icon(
                      _obscurePassword ? Icons.visibility : Icons.visibility_off),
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
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
            const SizedBox(height: 24),

            // 🔹 Кнопка регистрация
            CustomButton(
              text: "Зарегистрироваться",
              color: AppColor.mainColorLight,
              icon: null,
              onPressed: () {
                // логика регистрации
              },
            ),
            const SizedBox(height: 8),
            Align(
                alignment: Alignment.center,
                child: GestureDetector(
              onTap: () {
Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginPage()));              },
              child: Text(
                "Есть аккаунт? Войти!",
                textAlign: TextAlign.center,
                style: Styles.bodytext416.copyWith(
                  color: Colors.grey,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.grey
                ),
              ),
            )),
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
