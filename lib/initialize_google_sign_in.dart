
import 'package:doto_app/core/errors/auth_exception.dart';
import 'package:google_sign_in/google_sign_in.dart';

class InitializeGoogleSignIn {
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  Future<void> initializeGoogleSignIn() async{
      try {
        await _googleSignIn.initialize();
      } catch (e) {
        throw AuthException(message: 'Erro ao inicial o Google SignIn.');
      }
    }
}