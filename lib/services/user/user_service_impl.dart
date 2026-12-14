import 'package:doto_app/repositories/user/user_repository.dart';
import 'package:doto_app/services/user/user_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserServiceImpl implements UserService {
  final UserRepository _userRepository;

  UserServiceImpl({required UserRepository userRepository}) : _userRepository = userRepository;

  @override
  Future<User?> register(String email, String password) => _userRepository.register(email, password);
  
  @override
  Future<User?> login(String email, String password) => _userRepository.login(email, password);
  
  @override
  Future<void> recuperarSenha(String email) => _userRepository.recuperarSenha(email);
  
  @override
  Future<User?> googleLogin() => _userRepository.googleLogin();
  
  @override
  Future<void> logout() => _userRepository.logout();
  
  @override
  Future<void> changeDisplayName(String name) => _userRepository.changeDisplayName(name);

}