import 'package:history_application/data/api/user_remote_data_source.dart';
import 'package:history_application/domain/repositories/user_repository.dart';


class UserRepositoryImpl implements UserRepository{

  late UserRemoteDataSource userRemoteDataSource;

  UserRepositoryImpl({required this.userRemoteDataSource});

  @override
  Future<String> loginUser(String email, String password) {
    return userRemoteDataSource.loginUser(email, password);
  }

}