
import 'package:doto_app/core/errors/auth_exception.dart';
import 'package:doto_app/repositories/user/user_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class UserRepositoryImpl implements UserRepository {

final FirebaseAuth _firebaseAuth;
final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

 GoogleSignIn get googleSignIn => _googleSignIn;

  UserRepositoryImpl({required FirebaseAuth firebaseAuth}) : _firebaseAuth = firebaseAuth;

  @override
  Future<User?> register(String email, String password) async{
   try {
     final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
     return userCredential.user;

   } on FirebaseAuthException catch (e) {
     switch (e.code) {
       case 'email-already-in-use':
          throw AuthException(message: 'Você já usou esse e-mail.');
          
       case 'invalid-email' :
          throw AuthException(message: 'O e-mail introduzido é invalido.');
          
       case 'weak-password':
          throw AuthException(message: 'A sua password é fraca, tente algo como: Minha@pass04');

       case 'network-request-failed':
          throw AuthException(message: 'Ops!... Tente verificar se tem conexão a rede');
         
       default:
         throw AuthException(message: 'Erro de autenticação: ${e.message}');
     }
   }
  }
  
  @override
  Future<User?> login(String email, String password) async{
   
try {
   final userCredentials = await _firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
  return userCredentials.user;

} on FirebaseAuthException catch (e) {
  switch (e.code) {
       case 'invalid-credential':
          throw AuthException(message: 'Senha ou e-mail incorrectos');
          
       case 'invalid-email' :
          throw AuthException(message: 'O e-mail introduzido é invalido.');

       case 'network-request-failed':
          throw AuthException(message: 'Ops!... Tente verificar se tem conexão a rede');
         
       default:
         throw AuthException(message: 'Erro ao fazer login: ${e.message}');
     }
}


  }
  
  @override
  Future<void> recuperarSenha(String email) async {
    try {
   await _firebaseAuth.sendPasswordResetEmail(email: email); 

    } on FirebaseAuthException catch (e) {
      switch(e.code){
        case 'invalid-email':
          throw AuthException(message: 'Verifique se o seu e-mail está correto.');

        case 'user-not-found':
        throw AuthException(message: 'Não há usuário com esse e-mail.');

        case 'network-request-failed':
        throw AuthException(message: 'Ops!... Tente verificar se tem conexão a rede');

        default:
          throw AuthException(message: 'Erro interno. Tente mais tarde');
      }
    } catch (e) {
      throw AuthException(message: 'Erro interno.');
    }
  }
  
    // Future<void> initializeGoogleSignIn() async{
    //   try {
    //     await _googleSignIn.initialize();
    //   } catch (e) {
    //     throw AuthException(message: 'Erro ao inicial o Google SignIn.');
    //   }
    // }

  @override
  Future<User?> googleLogin() async{

   final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
    if(googleUser == null){
      return null;
    }

   //final GoogleSignInAuthentication userAuth = await googleUser.authentication;
   final GoogleSignInClientAuthorization? authorization = await googleUser.authorizationClient.authorizationForScopes(['email','profile']);
   final String? accessToken = authorization?.accessToken;
   final String? idToken = googleUser.authentication.idToken;

   if(idToken == null){
    throw AuthException(message: 'Não conseguimos validar a tua autorização.');
   }

   final AuthCredential credential = GoogleAuthProvider.credential(idToken: idToken, accessToken: accessToken);
   final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);

   return userCredential.user;
  }
  
  @override
  Future<void> logout() async{
    await _googleSignIn.signOut();
    _firebaseAuth.signOut();
  }
  
  @override
  Future<void> changeDisplayName(String name) async{
    final user = _firebaseAuth.currentUser;
    await user?.updateDisplayName(name);
    user?.reload();

  }
  
}