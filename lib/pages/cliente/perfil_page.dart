import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Si luego quieres hacerlo dinámico, aquí podrías leer de Firebase
    const String nombre = "Manuel Párraga";
    const String correo = "manu@gmail.com";
    const String telefono = "+51 999 999 999";

    return Scaffold(
      backgroundColor: AppColors.light,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: const Text("Mi Perfil"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 10),

            // Avatar + nombre
            const CircleAvatar(
              radius: 55,
              backgroundColor: AppColors.primary,
              child: Icon(Icons.person, color: Colors.white, size: 60),
            ),
            const SizedBox(height: 16),
            const Text(
              nombre,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              correo,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 6),
            const Text(
              "Cliente FiestaKids",
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: AppColors.primary, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 18),

            // Chips de estado
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Chip(
                  label: Text("Cliente activo"),
                  avatar: Icon(Icons.verified, size: 18, color: Colors.green),
                ),
                SizedBox(width: 8),
                Chip(
                  label: Text("Miembro desde 2025"),
                ),
              ],
            ),

            const SizedBox(height: 22),

            // DATOS PERSONALES
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Datos personales",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.person_outline),
                    title: Text("Nombre completo"),
                    subtitle: Text(nombre),
                  ),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.email_outlined),
                    title: Text("Correo electrónico"),
                    subtitle: Text(correo),
                  ),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.phone_outlined),
                    title: Text("Teléfono"),
                    subtitle: Text(telefono),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // PREFERENCIAS
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Preferencias",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.notifications_active_outlined),
                    title: Text("Notificaciones"),
                    subtitle: Text("Activadas para recordatorios de reserva"),
                  ),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.event_available_outlined),
                    title: Text("Recordatorios"),
                    subtitle:
                        Text("Aviso 3 días antes de la fiesta infantil"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // CUENTA
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Cuenta",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.lock_outline),
                    title: Text("Cambiar contraseña"),
                    subtitle: Text("Disponible en una próxima versión"),
                  ),
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.payment_outlined),
                    title: Text("Métodos de pago"),
                    subtitle: Text("Sin métodos guardados"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // BOTONES FINALES
            OutlinedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Edición de perfil próximamente 😉"),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primary),
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text(
                "Editar perfil",
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/login",
                  (route) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: const Text(
                "Cerrar sesión",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
