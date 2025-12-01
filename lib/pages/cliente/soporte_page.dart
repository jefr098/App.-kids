import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../constants/colors.dart';

class SoportePage extends StatelessWidget {
  const SoportePage({super.key});

  Future<void> _openUrl(Uri url, BuildContext context) async {
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ No se pudo abrir el enlace")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: const Text("Soporte y Ayuda"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      backgroundColor: AppColors.light,
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [

            const SizedBox(height: 15),
            const Icon(Icons.support_agent, size: 100, color: AppColors.primary),

            const SizedBox(height: 20),
            const Text(
              "¿Necesitas ayuda con tu reserva?",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.dark,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              "Nuestro equipo está listo para ayudarte en cualquier momento.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 40),

            // BOTÓN WHATSAPP
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () async {
                final Uri url = Uri.parse(
                  "https://wa.me/51987654321?text=Hola,%20necesito%20ayuda%20con%20mi%20reserva%20🎉",
                );
                await _openUrl(url, context);
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(FontAwesomeIcons.whatsapp, color: Colors.white, size: 26),
                  SizedBox(width: 10),
                  Text(
                    "Contactar por WhatsApp",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // BOTÓN CORREO
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () async {
                final Uri email = Uri(
                  scheme: "mailto",
                  path: "soporte@fiestakids.com",
                  query: "subject=Ayuda con mi reserva&body=Hola, necesito apoyo con mi reserva:",
                );

                await _openUrl(email, context);
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.email_outlined, color: Colors.white, size: 26),
                  SizedBox(width: 10),
                  Text(
                    "Enviar correo",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
