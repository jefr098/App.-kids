import 'package:flutter/material.dart';
import '../services/firebase_reserva_service.dart';

class ReservaProvider extends ChangeNotifier {
  DateTime? fecha;
  String? franja;

  void setFecha(DateTime value) {
    fecha = value;
    notifyListeners();
  }

  void setFranja(String value) {
    franja = value;
    notifyListeners();
  }

  Future<void> crearReserva(BuildContext context) async {
    if (fecha == null || franja == null) return;
    await FirebaseReservaService.crearReserva(fecha!, franja!);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("✔ Reserva creada")),
    );
    Navigator.pop(context);
  }
}
