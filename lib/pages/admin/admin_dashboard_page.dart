import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.light,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: const Text("Panel Administrador 🎪",
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            adminCard(
              icon: Icons.lock_clock,
              label: "Bloquear franjas",
              onTap: () => Navigator.pushNamed(context, "/bloqueos"),
            ),
            adminCard(
              icon: Icons.calendar_month,
              label: "Calendario consolidado",
              onTap: () => Navigator.pushNamed(context, "/calendarAdmin"),
            ),
            adminCard(
              icon: Icons.attach_money,
              label: "Reembolsos",
              onTap: () => Navigator.pushNamed(context, "/reembolsos"),
            ),
          ],
        ),
      ),
    );
  }

  Widget adminCard(
      {required IconData icon,
      required String label,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
                blurRadius: 10, color: Colors.black26, offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: AppColors.primary),
            const SizedBox(width: 14),
            Text(label, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
