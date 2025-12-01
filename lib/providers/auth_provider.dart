import 'package:flutter/material.dart';
import '../services/firebase_auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final nameController = TextEditingController();

  bool loading = false;

  void setLoading(bool value) {
    loading = value;
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    setLoading(true);
    final success = await FirebaseAuthService.login(
      emailController.text.trim(),
      passController.text.trim(),
    );
    setLoading(false);

    if (success) {
      Navigator.pushReplacementNamed(context, "/homeCliente");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ Credenciales incorrectas")),
      );
    }
  }

  Future<void> register(BuildContext context) async {
    setLoading(true);
    final success = await FirebaseAuthService.register(
      emailController.text.trim(),
      passController.text.trim(),
      nameController.text.trim(),
    );
    setLoading(false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✔ Usuario creado con éxito")),
      );
      Navigator.pushReplacementNamed(context, "/homeCliente");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ Error al registrar")),
      );
    }
  }
}
