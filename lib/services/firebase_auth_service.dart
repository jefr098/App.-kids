import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  static FirebaseAuth auth = FirebaseAuth.instance;
  static FirebaseFirestore db = FirebaseFirestore.instance;

  static Future<bool> login(String email, String pass) async {
    try {
      await auth.signInWithEmailAndPassword(email: email, password: pass);
      return true;
    } catch (e) {
      print("Error login: $e");
      return false;
    }
  }

  static Future<bool> register(String email, String pass, String nombre) async {
    try {
      UserCredential user = await auth.createUserWithEmailAndPassword(
          email: email, password: pass);

      await db.collection("usuarios").doc(user.user!.uid).set({
        "nombre": nombre,
        "email": email,
        "rol": "cliente"
      });

      return true;
    } catch (e) {
      print("Error register: $e");
      return false;
    }
  }
}
