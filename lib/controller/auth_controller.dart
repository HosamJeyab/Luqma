import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  //email and password sign up
  Future<User?> signUp(String email, String password) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      return userCredential.user;
    } catch (e) {
      print(e);
      return null;
    }
  }

  //google sign in
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize();

      final account = await googleSignIn.authenticate();

      if (account == null) return null;

      final auth = account.authentication;

      final credential = GoogleAuthProvider.credential(idToken: auth.idToken);

      return await _auth.signInWithCredential(credential);
    } catch (e) {
      print("خطأ: $e");
      return null;
    }
  }
}
