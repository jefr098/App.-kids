import 'package:flutter/material.dart';

// PAGES BASE
import 'pages/splash_page.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/register_page.dart';

// CLIENTE PAGES
import 'pages/cliente/home_cliente_page.dart';
import 'pages/cliente/disponibilidad_page.dart';
import 'pages/cliente/reserva_detalle_page.dart';
import 'pages/cliente/mis_reservas_page.dart';
import 'pages/cliente/soporte_page.dart';
import 'pages/cliente/perfil_page.dart';

// ADMIN
import 'pages/admin/admin_dashboard_page.dart';
import 'pages/admin/bloqueos_page.dart';
import 'pages/admin/calendario_admin_page.dart';
import 'pages/admin/reembolsos_page.dart';

// STAFF
import 'pages/staff/checklist_page.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {

      // ==================== BASE ====================
      case "/splash":
        return MaterialPageRoute(builder: (_) => const SplashPage());

      case "/login":
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case "/register":
        return MaterialPageRoute(builder: (_) => const RegisterPage());

      case "/homeCliente":
        return MaterialPageRoute(builder: (_) => const HomeClientePage());

      case "/disponibilidad":
        return MaterialPageRoute(builder: (_) => const DisponibilidadPage());


      // ==================== CLIENTE ====================
      case "/reservaDetalle":
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => ReservaDetallePage(
            fecha: args["fecha"],
            franja: args["franja"],
          ),
        );

      case "/misReservas":
        return MaterialPageRoute(builder: (_) => const MisReservasPage());

      case "/soporte":
        return MaterialPageRoute(builder: (_) => const SoportePage());

      case "/perfil":
        return MaterialPageRoute(builder: (_) => const PerfilPage());


      // ==================== ADMIN ====================
      case "/adminDashboard":
        return MaterialPageRoute(builder: (_) => const AdminDashboardPage());

      case "/bloqueos":
        return MaterialPageRoute(builder: (_) => const BloqueosPage());

      case "/calendarAdmin":
        return MaterialPageRoute(builder: (_) => const CalendarioAdminPage());

      case "/reembolsos":
        return MaterialPageRoute(builder: (_) => const ReembolsosPage());


      // ==================== STAFF ====================
      case "/checklist":
        return MaterialPageRoute(
          builder: (_) => ChecklistPage(
            reservaId: settings.arguments as String,
          ),
        );


      // ==================== DEFAULT ====================
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text(
                "❌ Ruta no encontrada",
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            ),
          ),
        );
    }
  }
}
