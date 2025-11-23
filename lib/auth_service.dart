import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> registerWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('Ошибка: Слабый пароль');
      } else if (e.code == 'email-already-in-use') {
        print('Ошибка: Email уже используется');
      } else {
        print("Ошибка регистрации: ${e.code} - ${e.message}");
      }
      return null;
    } catch (e) {
      print("Ошибка регистрации: $e");
      return null;
    }
  }

  Future<User?> signInWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print("Ошибка: Пользователь не найден");
      } else if (e.code == 'wrong-password') {
        print("Ошибка: Неверный пароль");
      } else if (e.code == 'invalid-email') {
        print("Ошибка: Неверный формат email");
      } else if (e.code == 'invalid-credential') {
        print("Ошибка: Неверные учетные данные");
      } else {
        print("Ошибка входа: ${e.code} - ${e.message}");
      }
      return null;
    } catch (e) {
      print("Ошибка входа: $e");
      return null;
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }
}
