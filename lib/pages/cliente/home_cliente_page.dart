import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class HomeClientePage extends StatelessWidget {
  const HomeClientePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.light,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "FiestaKids 🎉",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            const SizedBox(height: 40),
            const Icon(Icons.celebration, size: 90, color: AppColors.primary),
            const SizedBox(height: 20),

            const Text(
              "Haz realidad la fiesta perfecta 🎈",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            _btn(
              context,
              text: "Reservar fecha",
              icon: Icons.event_available,
              onTap: () => Navigator.pushNamed(context, "/disponibilidad"),
            ),

            const SizedBox(height: 14),

            _btn(
              context,
              text: "Mis Reservas",
              icon: Icons.list_alt,
              onTap: () => Navigator.pushNamed(context, "/misReservas"),
            ),

            const SizedBox(height: 14),

            _btn(
              context,
              text: "Perfil",
              icon: Icons.person,
              onTap: () => Navigator.pushNamed(context, "/perfil"),
            ),

            const SizedBox(height: 14),

            _btn(
              context,
              text: "Soporte",
              icon: Icons.support_agent,
              onTap: () => Navigator.pushNamed(context, "/soporte"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _btn(BuildContext context,
      {required String text, required IconData icon, required Function() onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black26,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 26),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}
