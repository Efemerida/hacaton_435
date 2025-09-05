abstract interface class UserRepository{

  Future<String> loginUser(String email, String password);

}