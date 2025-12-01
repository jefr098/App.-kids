import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class StaffDashboardPage extends StatelessWidget {
  const StaffDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.light,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: const Text("Panel Staff 👷"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, "/calendarAdmin"),
              child: card(Icons.event_note, "Ver reservas"),
            ),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, "/checklist"),
              child: card(Icons.check_circle, "Checklist"),
            ),
          ],
        ),
      ),
    );
  }

  Widget card(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
              blurRadius: 10, color: Colors.black26, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 40, color: AppColors.primary),
          const SizedBox(width: 14),
          Text(text, style: const TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}
