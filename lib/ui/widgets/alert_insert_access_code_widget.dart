import 'package:flutter/material.dart';

class AlertInsertAccessCodeWidget extends StatefulWidget{
  const AlertInsertAccessCodeWidget({super.key});

  @override
  State<AlertInsertAccessCodeWidget> createState() => _AlertInsertAccessCodeWidgetState();
}

class _AlertInsertAccessCodeWidgetState extends State<AlertInsertAccessCodeWidget> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      alignment: Alignment.center,
      content: Column(
        children: [
          const Text('Введите код'),
          TextField(
            cursorColor: Colors.black,
            decoration: InputDecoration(
              errorStyle: const TextStyle(color: Colors.red),
            //  errorText: validate ? "Неверный код" : null,
              labelText: 'Код',
              filled: true, // Заполненное поле ввода
              fillColor: Colors.grey[200], // Фон поля ввода
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: BorderSide.none, // Убираем границу
              ),
            ),
            style: const TextStyle(color: Colors.black), // Цвет текста в поле ввода
          ),
          Row(
            children: [
              TextButton(
                child: const Text('Отмена', style: TextStyle(color: Colors.black)),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                child: const Text('Принять', style: TextStyle(color: Colors.black)),
                onPressed: () async {

                  // Показываем индикатор загрузки
                  showDialog(
                    context: context,
                    barrierDismissible: false, // Запрет на закрытие по тапу вне окна
                    builder: (BuildContext context) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                  );

                  // bool result = await accessCodeController.checkAccessCode(code);
                  // if (result == false) {
                  //   setState(() {
                  //     validate = true;
                  //     Navigator.of(context).pop();
                  //
                  //   });
                  // } else {
                  //   Navigator.of(context).pop();
                  //   _isCheckAccess();
                  // }
                },
              ),
            ],
          )


        ],
      ),
    );
  }
}