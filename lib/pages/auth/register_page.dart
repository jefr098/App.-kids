import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:kids/providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_input.dart';
import '../../constants/colors.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: Container(
        padding: const EdgeInsets.all(22),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  const Text("Crear Cuenta",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      )),
                  const SizedBox(height: 25),
                  CustomInput(
                      controller: auth.nameController,
                      hint: "Nombre completo",
                      icon: Icons.person),
                  const SizedBox(height: 15),
                  CustomInput(
                      hint: "Correo",
                      controller: auth.emailController,
                      icon: Icons.email),
                  const SizedBox(height: 15),
                  CustomInput(
                      hint: "Contraseña",
                      controller: auth.passController,
                      icon: Icons.lock,
                      password: true),
                  const SizedBox(height: 25),
                  CustomButton(text: "Registrar", onPressed: () => auth.register(context)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
