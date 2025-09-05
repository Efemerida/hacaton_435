import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:history_application/domain/repositories/user_repository.dart';

class UserUseCase{

  static String? _token;
  late UserRepository userRepository;

  UserUseCase({required this.userRepository});

  static String? get token => _token;


  Future<void> loginUser() async {
  return _getDeviceId().then((id)=> userRepository.loginUser(id.toString(), "password").then((token) => _token = token));
  }


  Future<String?> _getDeviceId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor;
    }
    return null;
  }
  
  
  
}