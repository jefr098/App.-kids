import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_input.dart';
import '../../constants/colors.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
              width: 420,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.celebration,
                    size: 60,
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "FiestaKids",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Inicia sesión para reservar tu fiesta 🎉",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: AppColors.dark),
                  ),
                  const SizedBox(height: 24),

                  // Correo
                  CustomInput(
                    controller: auth.emailController,
                    hint: "Correo electrónico",
                    icon: Icons.email_outlined,
                  ),
                  const SizedBox(height: 14),

                  // Contraseña
                  CustomInput(
                    controller: auth.passController,
                    hint: "Contraseña",
                    icon: Icons.lock_outline,
                    password: true,
                  ),
                  const SizedBox(height: 22),

                  // Botón login
                  auth.loading
                      ? const SizedBox(
                          height: 52,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : CustomButton(
                          text: "Ingresar",
                          onPressed: () => auth.login(context),
                        ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("¿No tienes cuenta? "),
                      TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, "/register"),
                        child: const Text(
                          "Crear cuenta",
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
